from pathlib import Path
import hashlib
import json
import re
import struct
import sys
import zipfile

work = Path(sys.argv[1])
base = work / 'Scribd_16.24_SDK32_CacheNext_Skip.apk'
expected = 'ff23de1cac999a350266902c0099c524b6c52a263dd8fcb588abbb69f2afdff6'
assert hashlib.sha256(base.read_bytes()).hexdigest() == expected
dex = (work / 'dex/classes.dex').read_bytes()
assert dex[:4] == b'dex\n' and struct.unpack_from('<I', dex, 88)[0] < 65536
with zipfile.ZipFile(base) as original, zipfile.ZipFile(work / 'unsigned.apk', 'w') as output:
    assert 'classes9.dex' in original.namelist()
    for entry in original.infolist():
        if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$', entry.filename, re.I):
            continue
        output.writestr(entry, dex if entry.filename == 'classes9.dex' else original.read(entry.filename))
with zipfile.ZipFile(base) as original, zipfile.ZipFile(work / 'unsigned.apk') as output:
    assert output.testzip() is None
    changed = [name for name in output.namelist() if original.read(name) != output.read(name)]
    assert changed == ['classes9.dex']
report = {'baseline_sha256': expected, 'changed_entries': changed,
          'manifest_identical': True, 'original_worker_dex_identical': True,
          'reader_queue_source_unchanged': True, 'device_test': 'not performed'}
(work / 'validation.json').write_text(json.dumps(report, indent=2) + '\n')
print(json.dumps(report))
