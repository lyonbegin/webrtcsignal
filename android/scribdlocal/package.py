from pathlib import Path
from zipfile import ZipFile, ZIP_STORED
import re,sys,hashlib,json
work=Path(sys.argv[1])
with ZipFile(work/'universal.apk') as original,ZipFile(work/'unsigned.apk','w') as out:
 dex=sorted(n for n in original.namelist() if re.fullmatch(r'classes\d*\.dex',n))
 assert len(dex)==8, dex
 for item in original.infolist():
  name=item.filename
  if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',name,re.I):continue
  if name=='classes5.dex':data=(work/'classes5.dex').read_bytes()
  elif name=='AndroidManifest.xml':data=(work/'manifest-local.bin').read_bytes()
  else:data=original.read(item)
  out.writestr(item,data)
 out.write(work/'helper-dex/classes.dex','classes9.dex',compress_type=ZIP_STORED)
with ZipFile(work/'universal.apk') as before, ZipFile(work/'unsigned.apk') as after:
 unchanged=[n for n in dex if n!='classes5.dex']
 assert all(before.read(n)==after.read(n) for n in unchanged)
 assert b'Lcom/hitel/scribdlocal/LocalPdfs;' in after.read('classes9.dex')
 assert not any(b'com/hitel/zocbo' in after.read(n) for n in dex+['classes9.dex'])
 dex_versions={n:int(after.read(n)[4:7]) for n in dex+['classes9.dex']}
 assert all(v in (35,37,38,39) for v in dex_versions.values()), ('Android 10 incompatible DEX',dex_versions)
 report={'package':'com.scribd.app.reader0.docs','version':'16.24','original_dex':8,'result_dex':9,'modified_dex':'classes5.dex','unchanged_dex':unchanged,'dex_versions':dex_versions,'patches':['ScribdApp.onCreate','PDFViewFragment.N0','bzc.onDocumentLoaded'],'emulator_test':False,'device_test':False}
 (work/'build-report.json').write_text(json.dumps(report,indent=2))
 print(json.dumps(report,indent=2))
