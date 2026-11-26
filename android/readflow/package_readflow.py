from pathlib import Path
from zipfile import ZipFile, ZIP_STORED
import re
with ZipFile('work/universal.apk') as original, ZipFile('work/unsigned.apk','w') as out:
    dex = [i for n in original.namelist() if (m:=re.fullmatch(r'classes(\d*)\.dex',n)) and (i:=int(m[1] or 1))]
    assert dex and any(n.startswith('lib/arm64-v8a/') for n in original.namelist())
    observed = Path('work/observed.dex').read_bytes()
    assert b'Lcom/hitel/readflow/ReadFlow;' in observed
    for item in original.infolist():
        name=item.filename
        if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',name,re.I):continue
        out.writestr(item, observed if name=='classes.dex' else original.read(item))
    helper=Path('work/helper-dex/classes.dex').read_bytes()
    assert b'Lcom/hitel/readflow/ReadFlow;' in helper
    out.writestr(f'classes{max(dex)+1}.dex',helper,compress_type=ZIP_STORED)
    out.write('android/readflow/src/hitel_readflow_probe.js','assets/hitel_readflow_probe.js')


    out.write('android/readflow/src/hitel_worker_queue.js','assets/hitel_worker_queue.js')
