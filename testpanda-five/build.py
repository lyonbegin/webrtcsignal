"""Extend the verified two-app artifact with independent original study activities.
No third-party additional APK bytes, UI, or authentication code are copied.
"""
import collections, copy, hashlib, json, os, pathlib, re, struct, subprocess, sys, zipfile
from pathlib import Path
R=Path.cwd(); W=R/'five-work'; E=R/'five-evidence'; W.mkdir(exist_ok=True);E.mkdir(exist_ok=True)
sys.path.insert(0,str(R/'integration-source/activity-all-trial'))
from manifest_tools import parse,make_pool,NIL
BT=Path(os.environ['ANDROID_HOME'])/'build-tools/35.0.0'
J=Path(os.environ['ANDROID_HOME'])/'platforms/android-35/android.jar'
T=R/'five-tools'
BASE=next((R/'verified-baseline').glob('*.apk'))
NEW=('kr.reader.study.StudyToolsActivity$Math','kr.reader.study.StudyToolsActivity$Geometry','kr.reader.study.StudyToolsActivity$Vocab')
def run(name,*cmd):
    print('STAGE',name,flush=True)
    p=subprocess.run([str(x) for x in cmd],capture_output=True)
    (E/(name+'.log')).write_bytes(p.stdout+p.stderr)
    if p.returncode:print((p.stdout+p.stderr).decode(errors='replace')[-5000:],flush=True);raise SystemExit(name+': '+str(p.returncode))
def add_activities(b):
    c,ss,dd,rm,nodes=parse(b)
    def idx(value,rid=0):
        for i,v in enumerate(ss):
            if v==value and (rm[i] if i<len(rm) else 0)==rid:return i
        i=len(ss);ss.append(value);raw=value.encode('utf-16le')
        dd.append(struct.pack('<H',len(raw)//2)+raw+b'\0\0')
        if rid:rm.extend([0]*(i+1-len(rm)));rm[i]=rid
        return i
    ns=idx('http://schemas.android.com/apk/res/android')
    tag=idx('activity');name=idx('name',0x01010003);exp=idx('exported',0x01010010)
    records=[]
    for cls in NEW:
        n=idx(cls)
        attrs=struct.pack('<IIIHBBI',ns,name,n,8,0,3,n)+struct.pack('<IIIHBBI',ns,exp,NIL,8,0,18,0)
        records.append(struct.pack('<HHI',0x102,16,36+len(attrs))+struct.pack('<IIIIHHHHHH',0,NIL,NIL,tag,20,20,2,0,0,0)+attrs)
        records.append(struct.pack('<HHIIIII',0x103,16,24,0,NIL,NIL,tag))
    insert=next(i for i,t,tag,a in nodes if t==0x103 and tag=='application')
    body=[]
    for i,(t,x) in enumerate(c):
        if i==insert:body.extend(records)
        if t==1:x=make_pool(dd)
        elif t==0x180:x=struct.pack('<HHI',0x180,8,8+4*len(rm))+struct.pack('<'+'I'*len(rm),*rm)
        body.append(x)
    body=b''.join(body);out=struct.pack('<HHI',3,8,8+len(body))+body
    _,_,_,_,after=parse(out)
    original=[n[1:] for n in nodes]; filtered=[n[1:] for n in after if not (n[2]=='activity' and n[3].get('name') in NEW)]
    # Compare all pre-existing nodes, dropping only the three new start/end pairs by position.
    actual=[a for _,t,tag,a in after if t==0x102 and tag=='activity' and a.get('name') in NEW]
    assert len(actual)==3 and all(a['exported']==(18,0) for a in actual)
    stripped=[];skip=0
    for _,t,tag,a in after:
        if t==0x102 and tag=='activity' and a.get('name') in NEW:skip+=1;continue
        if skip:
            if t==0x103 and tag=='activity':skip-=1
            continue
        stripped.append((t,tag,a))
    assert stripped==original
    return out
with zipfile.ZipFile(BASE) as z:
    orig_names=z.namelist()
    assert 'classes7.dex' in orig_names
    manifest=add_activities(z.read('AndroidManifest.xml'))
    (W/'classes7.dex').write_bytes(z.read('classes7.dex'))
    next_dex='classes'+str(1+max([int(m.group(1) or '1') for n in orig_names if (m:=re.fullmatch(r'classes(\d*)\.dex',n))]))+'.dex'
    baseline_res=hashlib.sha256(z.read('resources.arsc')).hexdigest()
run('disassemble-bridge','java','-Xmx3g','-jar',T/'baksmali.jar','disassemble','--api','29','-o',W/'smali',W/'classes7.dex')
f=W/'smali/kr/reader/unified/FloatingSwitchMenu.smali'
s=f.read_text();pat=r'(?ms)^(\.method [^\n]*\battach\(Landroid/app/Activity;\)V)\n.*?^\.end method'
s,n=re.subn(pat,lambda m:m[1]+'\n    .locals 0\n    invoke-static {p0}, Lkr/reader/unified/FiveStudyMenu;->attach(Landroid/app/Activity;)V\n    return-void\n.end method',s)
assert n==1;f.write_text(s)
run('assemble-bridge','java','-Xmx3g','-jar',T/'smali.jar','assemble','--api','29','-o',W/'classes7-patched.dex',W/'smali')
classes=W/'java';dex=W/'dex';classes.mkdir();dex.mkdir()
run('compile-new','javac','-source','8','-target','8','-classpath',J,'-d',classes,*sorted((R/'testpanda-five').glob('*.java')))
run('dex-new',BT/'d8','--lib',J,'--min-api','29','--output',dex,*sorted(classes.rglob('*.class')))
assert (dex/'classes.dex').exists()
with zipfile.ZipFile(BASE) as old,zipfile.ZipFile(W/'unsigned.apk','w') as new:
    for i in old.infolist():
        if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',i.filename,re.I):continue
        data=manifest if i.filename=='AndroidManifest.xml' else (W/'classes7-patched.dex').read_bytes() if i.filename=='classes7.dex' else old.read(i)
        new.writestr(copy.copy(i),data)
    new.write(dex/'classes.dex',next_dex,compress_type=zipfile.ZIP_DEFLATED)
run('align',BT/'zipalign','-P','16','-f','4',W/'unsigned.apk',W/'aligned.apk')
run('keygen','keytool','-genkeypair','-keystore',W/'test.jks','-storepass','android','-keypass','android','-alias','test','-dname','CN=Study tool validation','-keyalg','RSA','-keysize','2048','-validity','30')
out=W/'TestPanda_Five_Study_Tools.apk'
run('sign',BT/'apksigner','sign','--ks',W/'test.jks','--ks-pass','pass:android','--key-pass','pass:android','--out',out,W/'aligned.apk')
run('verify',BT/'apksigner','verify','--verbose',out)
run('verify-alignment',BT/'zipalign','-c','-P','16','4',out)
run('badging',BT/'aapt2','dump','badging',out)
with zipfile.ZipFile(out) as z:assert hashlib.sha256(z.read('resources.arsc')).hexdigest()==baseline_res
(E/'build.json').write_text(json.dumps({'baseline_run':48987232714,'baseline_resources_unchanged':True,'new_private_activities':NEW,'third_party_added_apks_embedded':False,'added_dex':next_dex,'sha256':hashlib.sha256(out.read_bytes()).hexdigest()},indent=2))
print('BUILD_PASS',out.stat().st_size,flush=True)
