#!/usr/bin/env python3
"""Inventory every original resource and verify transformations without publishing original UI assets."""
import collections,csv,hashlib,io,json,pathlib,re,subprocess,sys,zipfile
from PIL import Image,ImageOps,ImageSequence,ImageColor
import xml.etree.ElementTree as ET
root=pathlib.Path('private-inputs')
e=pathlib.Path('evidence');e.mkdir(exist_ok=True)
aapt=sys.argv[1]
image_ext={'.png','.jpg','.jpeg','.webp','.gif','.bmp','.ico','.avif','.heic','.heif','.tif','.tiff','.svg'}
font_ext={'.ttf','.otf','.woff','.woff2','.ttc'}
summary={}
resources={}
assets=[]
def sha(b):return hashlib.sha256(b).hexdigest()
PAINT={'fill','stroke','color','stop-color','flood-color','lighting-color'}
def mono(value):
    v=value.strip()
    if v.lower() in ('none','currentcolor','inherit','transparent','context-fill','context-stroke','initial','unset','revert') or v.startswith(('url(', 'var(')):
        return value
    try:
        rgba=ImageColor.getcolor(v,'RGBA')
    except ValueError:
        return value
    l=round((299*rgba[0]+587*rgba[1]+114*rgba[2])/1000)
    return '#%02x%02x%02x'%(l,l,l) if rgba[3]==255 else 'rgba(%d,%d,%d,%.8g)'%(l,l,l,rgba[3]/255)
def css_mono(text):
    return re.sub(r'(?i)(?<![\w-])(fill|stroke|color|stop-color|flood-color|lighting-color)(\s*:\s*)([^;{}]+)',lambda m:m[1]+m[2]+mono(m[3].strip()),text)
def svg_filter(data):
    try:
        root=ET.fromstring(data)
    except ET.ParseError as ex:
        # Some files are labeled .svg despite different encodings/formats.
        print('SVG_PARSE_DIAGNOSTIC',str(ex),'head_hex='+data[:16].hex(),'size='+str(len(data)),flush=True)
        # Record a separately decoded mislabeled bitmap, if applicable.
        try:
            with Image.open(io.BytesIO(data)) as im:
                rgba=im.convert('RGBA')
                gray=ImageOps.grayscale(rgba)
                stage=Image.merge('RGBA',(gray,gray,gray,rgba.getchannel('A')))
                out=io.BytesIO();stage.save(out,format='PNG')
                with Image.open(io.BytesIO(out.getvalue())) as check:
                    assert check.size==im.size and check.convert('RGBA').tobytes()==stage.tobytes()
                print('SVG_MISLABELED_BITMAP',im.format,im.size,flush=True)
                return out.getvalue(),1
        except Exception:
            pass
        # Salvage a known harmless SVG text encoding only, preserving geometry.
        for enc in ('utf-8-sig','utf-16','cp949'):
            try:
                raw=data.decode(enc)
                raw=re.sub(r'(?i)(<\?xml[^>]*encoding\s*=\s*["\'])[^"\']+(["\'])',r'\1UTF-8\2',raw,count=1)
                root=ET.fromstring(raw.encode('utf-8'))
                print('SVG_TEXT_ENCODING_RECOVERED',enc,flush=True)
                break
            except (UnicodeError,ET.ParseError):
                continue
        else:
            raise ex
    changes=0
    def walk(node):
        nonlocal changes
        for k,v in list(node.attrib.items()):
            if k in PAINT: revised=mono(v)
            elif k=='style': revised=css_mono(v)
            else: continue
            if revised!=v:
                node.set(k,revised);changes+=1
        if node.tag.rsplit('}',1)[-1]=='style' and node.text:
            revised=css_mono(node.text)
            if revised!=node.text:node.text=revised;changes+=1
        for c in node:walk(c)
    def geometry(node):
        return [(n.tag,tuple(sorted((k,v) for k,v in n.attrib.items() if k not in PAINT and k!='style'))) for n in node.iter()]
    orig_geometry=geometry(root)
    walk(root)
    out=ET.tostring(root,encoding='utf-8')
    assert geometry(ET.fromstring(out))==orig_geometry, 'geometry changed'
    return out,changes
def csv_out(name,rows,fields):
 with (e/name).open('w',encoding='utf-8',newline='') as f:
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows)
for owner in ['qanda','pulda']:
 counts=collections.Counter()
 ids={}
 files=sorted((root/owner).glob('*.apk'))
 assert files
 for apk in files:
  with zipfile.ZipFile(apk) as z:
   if 'resources.arsc' in z.namelist():
    dump=subprocess.check_output([aapt,'dump','resources',str(apk)],text=True,errors='replace')
    for line in dump.splitlines():
     m=re.search(r'\bresource\s+(0x[0-9a-fA-F]{8})\s+(?:[^\s:]+:)?([\w]+)/([^\s]+)',line)
     if m:
      rid,typ,name=m.groups()
      ids[(typ,name)] = rid
   for info in z.infolist():
    n=info.filename;ext=pathlib.PurePosixPath(n).suffix.lower()
    if info.is_dir():continue
    if ext in font_ext:
     counts['font_files']+=1
    if ext not in image_ext:continue
    counts['image_files']+=1
    data=z.read(info)
    row={'owner':owner,'split':apk.name,'original_path':n,'extension':ext,'original_sha256':sha(data),'staged_unique_name':owner+'_'+sha(n.encode())[:12]+'_'+pathlib.PurePosixPath(n).name,'width':'','height':'','frames':'','output_sha256':'','filter_status':'','runtime_path_policy':'preserve referenced path until coordinated rewrite'}
    if ext=='.svg':
     try:
      transformed,nchanges=svg_filter(data)
      row['output_sha256']=sha(transformed)
      row['filter_status']='SVG_PAINT_STAGE_VERIFIED_CHANGED' if nchanges else 'SVG_PAINT_STAGE_VERIFIED_NO_COLOR_CHANGE'
      counts['svg_filter_verified']+=1
      counts['svg_with_paint_change' if nchanges else 'svg_without_paint_change']+=1
     except Exception as ex:
      row['filter_status']='SVG_REVIEW:'+type(ex).__name__
      counts['svg_review']+=1
    else:
     try:
      with Image.open(io.BytesIO(data)) as im:
       frames=[];durations=[]
       row['width'],row['height']=im.size
       for fr in ImageSequence.Iterator(im):
        rgba=fr.convert('RGBA')
        g=ImageOps.autocontrast(ImageOps.grayscale(rgba),cutoff=0)
        gray=Image.merge('RGBA',(g,g,g,rgba.getchannel('A')))
        assert gray.size==rgba.size and gray.getchannel('A').tobytes()==rgba.getchannel('A').tobytes()
        frames.append(gray)
        durations.append(max(0,int(fr.info.get('duration',0))))
       row['frames']=len(frames)
       assert frames
       # Encode each animation frame independently; PNG/APNG encoders can
       # silently coalesce equal adjacent frames. Include original timing in
       # the audit digest instead of claiming a rewritten GIF.
       manifest=[]
       for idx,frame in enumerate(frames):
        out=io.BytesIO();frame.save(out,format='PNG',optimize=False)
        transformed=out.getvalue()
        with Image.open(io.BytesIO(transformed)) as check:
         assert check.size==im.size
         assert check.convert('RGBA').tobytes()==frame.tobytes()
        manifest.append({'index':idx,'duration_ms':durations[idx],'sha256':sha(transformed)})
       row['output_sha256']=sha(json.dumps({'loop':im.info.get('loop',0),'frames':manifest},sort_keys=True).encode())
       row['filter_status']='FRAME_STAGING_VERIFIED' if len(frames)>1 else 'STAGING_FILTER_VERIFIED'
       counts['raster_filter_verified']+=1
     except Exception as ex:
      row['filter_status']='DECODE_OR_ENCODING_REVIEW:'+type(ex).__name__
      counts['raster_review']+=1
    assets.append(row)
 resources[owner]=ids
 counts['unique_android_resource_names']=len(ids)
 summary[owner]=dict(counts)
 print(owner,dict(counts),flush=True)
rows=[]
for owner,ids in resources.items():
 for (typ,name),rid in sorted(ids.items()):
  proposed=name if owner=='qanda' else 'tp_pulda_'+name
  rows.append({'owner':owner,'type':typ,'original_id':rid,'original_name':name,'proposed_name':proposed,'status':'PLAN_ONLY','name_conflict':(typ,name) in resources['pulda' if owner=='qanda' else 'qanda']})
collisions=set(resources['qanda'])&set(resources['pulda'])
planned=[(r['type'],r['proposed_name']) for r in rows]
assert len(planned)==len(set(planned)),'Proposed name collision'
summary['cross_module_original_name_collisions']=len(collisions)
summary['proposed_namespace_collisions']=len(planned)-len(set(planned))
summary['scope']='Bitmap and SVG paint staging verification only; no proprietary UI packaged. Android name mapping is a plan, no DEX or native references rewritten.'
csv_out('image-filter-inventory.csv',assets,list(assets[0]))
csv_out('resource-name-map.csv',rows,list(rows[0]))
(e/'summary.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False))
print(json.dumps(summary,indent=2),flush=True)
