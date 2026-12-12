#!/usr/bin/env python3
"""Inventory every original resource and verify transformations without publishing original UI assets."""
import collections,csv,hashlib,io,json,pathlib,re,subprocess,sys,zipfile
from PIL import Image,ImageOps,ImageSequence
root=pathlib.Path('private-inputs')
e=pathlib.Path('evidence');e.mkdir(exist_ok=True)
aapt=sys.argv[1]
image_ext={'.png','.jpg','.jpeg','.webp','.gif','.bmp','.ico','.avif','.heic','.heif','.tif','.tiff','.svg'}
font_ext={'.ttf','.otf','.woff','.woff2','.ttc'}
summary={}
resources={}
assets=[]
def sha(b):return hashlib.sha256(b).hexdigest()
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
     counts['vector_manual_reauthor']+=1;row['filter_status']='VECTOR_REVIEW_REQUIRED'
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
summary['scope']='Bitmap staging verification only; no proprietary UI packaged. Android name mapping is a plan, no DEX or native references rewritten.'
csv_out('image-filter-inventory.csv',assets,list(assets[0]))
csv_out('resource-name-map.csv',rows,list(rows[0]))
(e/'summary.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False))
print(json.dumps(summary,indent=2),flush=True)
