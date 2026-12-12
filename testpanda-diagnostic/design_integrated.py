"""Apply a distinct blue-grey design to the existing customized integration.
Preserve resource IDs, references, animation timing, font files and code except audited patches.
"""
import zipfile,struct,re,io,json,copy,zlib,collections,hashlib,base64
from pathlib import Path
from PIL import Image,ImageOps
D=Path(__file__).resolve().parent
stats=collections.Counter(); changed=[]; errors=[]
def length(b,i):
    n=b[i];return (((n&127)<<8)|b[i+1],i+2) if n&128 else (n,i+1)
def packlen(n):return bytes([n]) if n<128 else bytes([0x80|(n>>8),n&255])
def labels(b):
    p=struct.unpack_from('<H',b,2)[0]
    t,h,size,n,ns,flags,start,styles=struct.unpack_from('<HHIIIIII',b,p)
    assert t==1 and flags&256
    pool=bytearray(b[p:p+size]); end=styles or size
    data=bytearray(pool[start:end])
    replacements={'QANDA':'테스트 풀다 quanda','콴다':'테스트 풀다 quanda'}
    for i in range(n):
        q=struct.unpack_from('<I',pool,h+i*4)[0]
        _,j=length(data,q); l,j=length(data,j)
        s=data[j:j+l].decode('utf8')
        if s not in replacements:continue
        new=replacements[s]; v=new.encode('utf8')
        struct.pack_into('<I',pool,h+i*4,len(data))
        data+=packlen(len(new.encode('utf-16-le'))//2)+packlen(len(v))+v+b'\x00'
        stats['brand_string_slots']+=1
    data+=b'\x00'*((-len(data))%4)
    result=pool[:start]+data+(pool[styles:] if styles else b'')
    struct.pack_into('<I',result,4,len(result))
    if styles:struct.pack_into('<I',result,24,start+len(data))
    out=bytearray(b[:p]+result+b[p+size:])
    struct.pack_into('<I',out,4,len(out))
    return bytes(out)
def tone(r,g,b):
    l=(r*54+g*183+b*19+128)//256
    # Ink-and-paper blue-gray palette; retain pure black and white contrast.
    return tuple(round(l+(a-l)*(min(l,255-l)/128)*0.28) for a in (30,115,155))
def pngchunks(b):
    i=8
    while i+12<=len(b):
        n=struct.unpack_from('>I',b,i)[0];yield b[i+4:i+8],b[i+8:i+8+n],b[i:i+12+n];i+=12+n
def colorize(im):
    rgba=im.convert('RGBA'); alpha=rgba.getchannel('A')
    lum=ImageOps.grayscale(rgba)
    table=[tone(i,i,i) for i in range(256)]
    c=Image.merge('RGB',tuple(lum.point([v[j] for v in table]) for j in range(3)))
    if im.mode in ('RGBA','LA','P') or 'transparency' in im.info:c.putalpha(alpha)
    return c
def gif_filter(b):
    a=bytearray(b)
    def palette(p,n):
        for i in range(p,p+n*3,3):a[i:i+3]=bytes(tone(*a[i:i+3]))
        return p+n*3
    p=13
    if a[10]&128:p=palette(p,2<<(a[10]&7))
    while p<len(a):
        flag=a[p];p+=1
        if flag==0x3b:break
        if flag==0x21:p+=1
        elif flag==0x2c:
            f=a[p+8];p+=9
            if f&128:p=palette(p,2<<(f&7))
            p+=1
        else:raise ValueError('gif block')
        while a[p]:p+=1+a[p]
        p+=1
    return bytes(a)
def filter_asset(n,b):
    if b.startswith((b'GIF87a',b'GIF89a')):return gif_filter(b),'GIF'
    if b.startswith(b'\x89PNG\r\n\x1a\n') or b.startswith(b'\xff\xd8') or (b[:4]==b'RIFF' and b[8:12]==b'WEBP'):
        im=Image.open(io.BytesIO(b)); fmt=im.format
        if getattr(im,'n_frames',1)!=1:
            assert fmt=='WEBP',fmt
            count=im.n_frames; loop=im.info.get('loop',0)
            frames=[]; durations=[]
            for i in range(count):
                im.seek(i); im.load(); durations.append(im.info.get('duration',100)); frames.append(colorize(im))
            out=io.BytesIO()
            frames[0].save(out,format='WEBP',save_all=True,append_images=frames[1:],duration=durations,loop=loop,lossless=True)
            result=out.getvalue()
            with Image.open(io.BytesIO(result)) as check:
                assert check.n_frames==count,(check.n_frames,count)
                for i in range(count):
                    check.seek(i);check.load();assert check.info.get('duration')==durations[i]
                assert check.info.get('loop',0)==loop
            return result,'WEBP_ANIMATED'
        out=io.BytesIO()
        c=colorize(im)
        kw={'lossless':True} if fmt=='WEBP' else ({'quality':90} if fmt=='JPEG' else {})
        c.save(out,format=fmt,**kw)
        v=out.getvalue()
        # Android nine-patch stretch and padding metadata is not editable image content.
        if fmt=='PNG':
            extra=[raw for typ,_,raw in pngchunks(b) if typ in (b'npTc',b'npLb',b'npOl')]
            if extra:
                j=8+len(next(pngchunks(v))[2]); v=v[:j]+b''.join(extra)+v[j:]
        with Image.open(io.BytesIO(v)) as check:
            assert check.size==im.size
            check.load()
        return v,fmt
    if n.lower().endswith('.svg'):
        import xml.etree.ElementTree as ET
        s=b.decode('utf8')
        # Recolor only paint declarations, not URL IDs and path geometry.
        def repl(m):
            rgb=m.group(2); short=len(rgb)==3
            h=''.join(c*2 for c in rgb) if short else rgb
            r,g,b=bytes.fromhex(h)
            return m.group(1)+'#'+bytes(tone(r,g,b)).hex()
        t=re.sub(r'((?:fill|stroke|stop-color|flood-color|color)\s*(?:=\s*["\']|:\s*))#([0-9a-fA-F]{6}|[0-9a-fA-F]{3})(?![0-9a-fA-F])',repl,s)
        def raster(m):
            im=Image.open(io.BytesIO(base64.b64decode(m.group(2))))
            out=io.BytesIO();colorize(im).save(out,format='PNG')
            return m.group(1)+base64.b64encode(out.getvalue()).decode()
        def rgb(m):
            c=tone(*(int(m.group(i)) for i in (2,3,4)))
            return m.group(1)+','.join(map(str,c))
        t=re.sub(r'(data:image/png;base64,)([A-Za-z0-9+/=\r\n]+)',raster,t)
        t=re.sub(r'(rgba?\(\s*)(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?=\s*[,\)])',rgb,t)
        ET.fromstring(t)
        return t.encode(),'SVG' 
    return b,None

def apply(src,host_dex,out,ev):
    sig=re.compile(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',re.I)
    with zipfile.ZipFile(src) as z,zipfile.ZipFile(out,'w',allowZip64=True) as w:
        patches={'classes2.dex':host_dex.read_bytes(),'resources.arsc':labels(z.read('resources.arsc'))}
        for inf in z.infolist():
            n=inf.filename
            if sig.match(n):continue
            b=z.read(n);v=b
            if n in patches:v=patches[n]
            elif n.lower().endswith(('.png','.webp','.jpg','.jpeg','.gif','.svg')) and n.startswith(('assets/','res/','r/')):
                try:
                    v,kind=filter_asset(n,b)
                    if kind:stats['processed_'+kind]+=1;stats['changed_'+kind]+=int(v!=b)
                except Exception as e:errors.append({'name':n,'error':str(e)})
            if v!=b:changed.append(n)
            w.writestr(copy.copy(inf),v,compress_type=inf.compress_type)
    assert not errors,errors
    with zipfile.ZipFile(out) as w,zipfile.ZipFile(src) as z:
        assert w.testzip() is None
        assert all(w.read(n)==z.read(n) for n in z.namelist() if n.lower().endswith(('.ttf','.otf','.so')))
        assert w.read('assets/modules/pulda/base.apk')==z.read('assets/modules/pulda/base.apk')
        assert sum(n.endswith('.arsc') for n in w.namelist())==1
    (ev/'design.json').write_text(json.dumps({'metrics':stats,'changed_paths':changed,'errors':errors},ensure_ascii=False,indent=2))
    print('DESIGN',stats,flush=True)
