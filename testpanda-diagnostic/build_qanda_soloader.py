#!/usr/bin/env python3
"""Diagnostic re-signing only; retain all APK payloads except one DEX."""
import pathlib,zipfile,sys,shutil,hashlib,re
sys.path.insert(0,'testpanda-diagnostic')
import prepare_originals as orig
orig.EXPECTED={'qanda':orig.EXPECTED['qanda']}
root=pathlib.Path('private-inputs')
work=pathlib.Path('work')
work.mkdir(exist_ok=True)
if sys.argv[1]=='prepare':
    orig.prepare(root)
    with zipfile.ZipFile(root/'qanda/base.apk') as z:
        (work/'classes2.dex').write_bytes(z.read('classes2.dex'))
elif sys.argv[1]=='repack':
    unsigned=work/'unsigned'
    unsigned.mkdir(exist_ok=True)
    for name in orig.EXPECTED['qanda']:
        src=root/'qanda'/name
        dst=unsigned/name
        changes=[]
        with zipfile.ZipFile(src) as z,zipfile.ZipFile(dst,'w',allowZip64=True) as out:
            for info in z.infolist():
                n=info.filename
                if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC)|SIG-[^/]+)$',n,re.I): continue
                data=z.read(info)
                if name=='base.apk' and n=='classes2.dex':
                    data=(work/'classes2-patched.dex').read_bytes()
                    changes.append(n)
                out.writestr(info,data)
        with zipfile.ZipFile(src) as a,zipfile.ZipFile(dst) as b:
            actual=[n for n in b.namelist() if hashlib.sha256(a.read(n)).digest()!=hashlib.sha256(b.read(n)).digest()]
            assert actual==changes,actual
            assert set(b.namelist())=={n for n in a.namelist() if not re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC)|SIG-[^/]+)$',n,re.I)}
        print('PAYLOAD_DIFF',name,changes,flush=True)
