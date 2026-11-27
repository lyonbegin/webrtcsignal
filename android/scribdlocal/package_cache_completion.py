from pathlib import Path
import hashlib,json,re,struct,sys,zipfile

work=Path(sys.argv[1])
base=work/'Scribd_16.24_SDK32_CacheNext.apk'
expected='8e95b87cd2de14afbdc1d7d533cb583ace67a7884ed2ce92aa4a15cf5b9ebb43'
assert hashlib.sha256(base.read_bytes()).hexdigest()==expected
replacement={'classes.dex':(work/'new1.dex').read_bytes(),'classes5.dex':(work/'new5.dex').read_bytes(),
             'classes9.dex':(work/'dex/classes.dex').read_bytes()}
for name,data in replacement.items():
    assert data[:4]==b'dex\n'
    assert struct.unpack_from('<I',data,88)[0]<65536
with zipfile.ZipFile(base) as original,zipfile.ZipFile(work/'unsigned.apk','w') as output:
    assert replacement.keys()<=set(original.namelist())
    assert replacement['classes5.dex'][:8]==original.read('classes5.dex')[:8]
    assert replacement['classes.dex'][:8]==original.read('classes.dex')[:8]
    for entry in original.infolist():
        name=entry.filename
        if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',name,re.I):continue
        output.writestr(entry,replacement.get(name,original.read(name)))
with zipfile.ZipFile(base) as original,zipfile.ZipFile(work/'unsigned.apk') as output:
    assert output.testzip() is None
    preserved=[]
    for name in output.namelist():
        if name in replacement:continue
        assert original.read(name)==output.read(name),name
        preserved.append(name)
report={'baseline_sha256':expected,'changed_entries':list(replacement),
        'preserved_entry_count':len(preserved),'manifest_byte_identical':True,
        'checks':'cache callback ordering, duplicate/stale events, incomplete cache; 21 assertions',
        'device_test':'not performed; authenticated device is not connected'}
(work/'validation.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report))
