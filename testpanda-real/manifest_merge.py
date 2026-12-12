"""Merge actual module component registrations, retaining original protection checks."""
import collections,struct,json,sys,re
from pathlib import Path
from manifest_tools import parse,make_pool,NIL,U32
COMP={'activity','activity-alias','service','receiver','provider'}
ANDROID='http://schemas.android.com/apk/res/android'
HOST='com.mathpresso.qanda'
def node_tree(data):
    c,ss,dd,rm,nodes=parse(data);stack=[];roots=[]
    for pos,t,tag,a in nodes:
        if t==0x102:
            n={'pos':pos,'tag':tag,'attrs':a,'children':[]}
            (stack[-1]['children'] if stack else roots).append(n);stack.append(n)
        else:
            n=stack.pop();assert n['tag']==tag;n['end']=pos
    assert len(roots)==1
    return c,ss,dd,rm,roots[0]
def fullname(n,pkg):
    if not n:return n
    return pkg+n if n.startswith('.') else pkg+'.'+n if '.' not in n else n
def manifest_merge(base,modules):
    hc,hs,hd,hm,root=node_tree(base)
    app=next(x for x in root['children'] if x['tag']=='application')
    used={x['attrs'].get('name') for x in app['children'] if x['tag'] in COMP}
    authorities=set()
    for x in app['children']:
        if x['tag']=='provider':authorities.update(x['attrs'].get('authorities','').split(';'))
    existing_top={(x['tag'],x['attrs'].get('name')) for x in root['children']}
    existing_meta={(x['tag'],x['attrs'].get('name')) for x in app['children']}
    existing_query=next((x for x in root['children'] if x['tag']=='queries'),None)
    def add(val,rid=0):
        for j,x in enumerate(hs):
            if x==val and (hm[j] if j<len(hm) else 0)==rid:return j
        i=len(hs);hs.append(val);raw=val.encode('utf-16le');assert len(raw)//2<32768
        hd.append(struct.pack('<H',len(raw)//2)+raw+b'\0\0')
        if rid:hm.extend([0]*(i+1-len(hm)));hm[i]=rid
        return i
    ns=add(ANDROID);pidx=add('process',0x01010011)
    top=[];extra=[];queries=[];specs=[]
    for owner,pkg,prefix,data in modules:
        mc,ms,md,mm,mroot=node_tree(data)
        ma=next(x for x in mroot['children'] if x['tag']=='application')
        registered=[x for x in ma['children'] if x['tag'] in COMP]
        ren={};literal={};entries={}
        metadata=[x['attrs'] for x in ma['children'] if x['tag']=='meta-data']
        for x in registered:
            orig=fullname(x['attrs']['name'],pkg);new=orig
            if new in used:
                new='kr.reader.extra.'+owner+'.'+orig
            assert new not in used,(owner,new)
            if new!=orig:ren[orig]=new
            used.add(new);entries[orig]=new
            if x['tag']=='provider':
                auth=x['attrs'].get('authorities','')
                if isinstance(auth,str):
                    new_auth=[]
                    for a in auth.split(';'):
                        b=a
                        if a.startswith(pkg+'.'):b=HOST+a[len(pkg):]
                        if b in authorities:b=HOST+'.'+prefix+a
                        if b!=a:literal[a]=b
                        authorities.add(b);new_auth.append(b)
                    if ';'.join(new_auth)!=auth:literal[auth]=';'.join(new_auth)
        def idx(i,value=False):
            if i==NIL:return i
            name=ms[i];rid=mm[i] if i<len(mm) else 0
            if value:name=literal.get(name,ren.get(name,name))
            return add(name,0 if value else rid)
        def clone(n,component=False):
            drop=set()
            if component:
                for f in n['children']:
                    if f['tag']=='intent-filter' and any(y['tag']=='category' and y['attrs'].get('name')=='android.intent.category.LAUNCHER' for y in f['children']):
                        drop.update(range(f['pos'],f['end']+1))
            out=[]
            for pos in range(n['pos'],n['end']+1):
                if pos in drop:continue
                typ,x=mc[pos]
                if typ not in (0x102,0x103):out.append(x);continue
                y=bytearray(x)
                for off in (12,16,20):struct.pack_into('<I',y,off,idx(U32(y,off)))
                if typ==0x102:
                    st,stride,count=struct.unpack_from('<HHH',y,24);assert stride==20
                    attrs=[];is_root=component and pos==n['pos']
                    for i in range(count):
                        p=16+st+i*stride
                        nsi,nmi,raw,sz,z,t,v=struct.unpack_from('<IIIHBBI',y,p)
                        key=ms[nmi]
                        if is_root and key=='process':continue
                        nv=idx(v,True) if t==3 else v;nr=idx(raw,True)
                        if is_root and key in ('name','targetActivity','parentActivityName') and t==3:
                            val=fullname(ms[v],pkg);val=entries.get(val,val);nv=nr=add(val)
                        if is_root and key=='authorities' and t==3:nv=nr=add(literal.get(ms[v],ms[v]))
                        attrs.append((idx(nmi),struct.pack('<IIIHBBI',idx(nsi),idx(nmi),nr,sz,z,t,nv)))
                    if is_root:attrs.append((pidx,struct.pack('<IIIHBBI',ns,pidx,add(':tp_'+owner),8,0,3,add(':tp_'+owner))))
                    attrs.sort(key=lambda a:hm[a[0]] if a[0]<len(hm) else 0)
                    b=b''.join(v for _,v in attrs)
                    tag=U32(y,20)
                    y=struct.pack('<HHI',0x102,16,36+len(b))+struct.pack('<IIIIHHHHHH',U32(y,8),U32(y,12),U32(y,16),tag,20,20,len(attrs),0,0,0)+b
                out.append(bytes(y))
            return out
        for x in registered:extra.extend(clone(x,True))
        for x in ma['children']:
            if x['tag'] not in ('meta-data','uses-library','uses-native-library','property'):continue
            k=(x['tag'],x['attrs'].get('name'))
            if k not in existing_meta:
                extra.extend(clone(x));existing_meta.add(k)
        for x in mroot['children']:
            k=(x['tag'],x['attrs'].get('name'))
            if x['tag'] in ('uses-permission','uses-permission-sdk-23','permission','uses-feature'):
                if k not in existing_top:top.extend(clone(x));existing_top.add(k)
            elif x['tag']=='queries':
                if existing_query:
                    for item in x['children']:queries.extend(clone(item))
                else:top.extend(clone(x));existing_top.add(k)
        # Application and original AppComponentFactory identity are retained in module loader.
        spec={'owner':owner,'pkg':pkg,'prefix':prefix,'app':fullname(ma['attrs'].get('name','android.app.Application'),pkg),'factory':fullname(ma['attrs'].get('appComponentFactory',''),pkg),'rename':ren,'literals':literal,'entries':entries,'metadata':metadata}
        specs.append(spec)
    # Private prewarm service creates the original Application before menu launch.
    service=add('service');nameidx=add('name',0x01010003);expidx=add('exported',0x01010010)
    for owner in ('math','geometry','vocab'):
        name=add('kr.reader.unified.ExtraWarmService
    begin=bytearray(hc[app['pos']][1]);st,stride,cnt=struct.unpack_from('<HHH',begin,24)
    found=0
    for i in range(cnt):
        p=16+st+i*stride
        if hs[U32(begin,p+4)]=='appComponentFactory':
            struct.pack_into('<I',begin,p+8,factory);struct.pack_into('<I',begin,p+16,factory);found+=1
    assert found==1
    parts=[]
    for pos,(t,x) in enumerate(hc):
        if pos==app['pos']:parts.extend(top);x=bytes(begin)
        if pos==app['end']:parts.extend(extra)
        if existing_query and pos==existing_query['end']:parts.extend(queries)
        if t==1:x=make_pool(hd)
        if t==0x180:x=struct.pack('<HHI',0x180,8,8+4*len(hm))+struct.pack('<'+'I'*len(hm),*hm)
        parts.append(x)
    b=b''.join(parts);out=struct.pack('<HHI',3,8,len(b)+8)+b
    _,_,_,_,after=node_tree(out)
    a=next(x for x in after['children'] if x['tag']=='application')
    for spec in specs:
        for old,new in spec['entries'].items():
            matches=[x for x in a['children'] if x['tag'] in COMP and x['attrs'].get('name')==new]
            assert len(matches)==1 and matches[0]['attrs']['process']==':tp_'+spec['owner'],(spec['owner'],old)
    return out,specs
+owner.capitalize());proc=add(':tp_'+owner)
        attrs=struct.pack('<IIIHBBI',ns,nameidx,name,8,0,3,name)+struct.pack('<IIIHBBI',ns,expidx,NIL,8,0,18,0)+struct.pack('<IIIHBBI',ns,pidx,proc,8,0,3,proc)
        extra.extend([struct.pack('<HHI',0x102,16,36+len(attrs))+struct.pack('<IIIIHHHHHH',0,NIL,NIL,service,20,20,3,0,0,0)+attrs,struct.pack('<HHIIIII',0x103,16,24,0,NIL,NIL,service)])
    factory=add('kr.reader.unified.ExtraFactory')
    begin=bytearray(hc[app['pos']][1]);st,stride,cnt=struct.unpack_from('<HHH',begin,24)
    found=0
    for i in range(cnt):
        p=16+st+i*stride
        if hs[U32(begin,p+4)]=='appComponentFactory':
            struct.pack_into('<I',begin,p+8,factory);struct.pack_into('<I',begin,p+16,factory);found+=1
    assert found==1
    parts=[]
    for pos,(t,x) in enumerate(hc):
        if pos==app['pos']:parts.extend(top);x=bytes(begin)
        if pos==app['end']:parts.extend(extra)
        if existing_query and pos==existing_query['end']:parts.extend(queries)
        if t==1:x=make_pool(hd)
        if t==0x180:x=struct.pack('<HHI',0x180,8,8+4*len(hm))+struct.pack('<'+'I'*len(hm),*hm)
        parts.append(x)
    b=b''.join(parts);out=struct.pack('<HHI',3,8,len(b)+8)+b
    _,_,_,_,after=node_tree(out)
    a=next(x for x in after['children'] if x['tag']=='application')
    for spec in specs:
        for old,new in spec['entries'].items():
            matches=[x for x in a['children'] if x['tag'] in COMP and x['attrs'].get('name')==new]
            assert len(matches)==1 and matches[0]['attrs']['process']==':tp_'+spec['owner'],(spec['owner'],old)
    return out,specs
