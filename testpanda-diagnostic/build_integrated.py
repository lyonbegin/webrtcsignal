"""Build on the GitHub KVM runner from pinned release inputs and integration source.
The local workstation does not compile or supply any APK bytes.
"""
from pathlib import Path
import sys,os,subprocess,zipfile,json,collections,re,hashlib,shutil,importlib
ROOT=Path.cwd(); SRC=ROOT/'integration-source'; P=SRC/'pulda-qanda-kyobo'
W=ROOT/'integrated-work'; E=ROOT/'evidence'; W.mkdir(exist_ok=True);E.mkdir(exist_ok=True)
sys.path.insert(0,str(P))
import prepare,pool
rp=P/'runtime.py'
s=rp.read_text()
old="n.startswith(('res/','assets/'))"
assert s.count(old)==1
s=s.replace(old,"n.startswith(('res/','assets/','lib/'))")
old_check="assert canonical(hcomp[DISABLED])==canonical(mcomp[DISABLED])"
assert s.count(old_check)==1
s=s.replace(old_check, """def semantic(n):
  attrs=dict(n['attrs'])
  if n['tag']=='meta-data' and attrs.get('name')=='photopicker_activity:0:required' and attrs.get('value') in ('',(0,0),None):
   attrs['value']=''
  return (n['tag'],attrs,sorted((semantic(x) for x in n['children']),key=repr))
 hdisabled=semantic(hcomp[DISABLED]);mdisabled=semantic(mcomp[DISABLED])
 print('DISABLED_SERVICE_HOST',repr(hdisabled),flush=True)
 print('DISABLED_SERVICE_MODULE',repr(mdisabled),flush=True)
 assert hdisabled==mdisabled and hdisabled[1].get('enabled')==(18,0) and hdisabled[1].get('exported')==(18,0), (hdisabled,mdisabled)""")
rp.write_text(s)
import runtime
BT=Path(os.environ['ANDROID_HOME'])/'build-tools'/'35.0.0'
J=Path(os.environ['ANDROID_HOME'])/'platforms'/'android-35'/'android.jar'
T=ROOT/'integrated-tools'
def logrun(name,*cmd):
    print('STAGE',name,flush=True)
    with (E/(name+'.log')).open('wb') as f:
        r=subprocess.run([str(x) for x in cmd],stdout=f,stderr=subprocess.STDOUT)
    if r.returncode:
        print((E/(name+'.log')).read_text(errors='replace')[-10000:],flush=True)
        raise SystemExit(f'{name}: exit={r.returncode}')
def merge(name,archive):
    d=prepare.checked_zip(name,ROOT/'private-inputs'/archive,W)
    dst=W/name/'single.apk'
    logrun(name+'-split-merge','java','-jar',T/'apkeditor.jar','m','-i',d,'-o',dst)
    old={}
    for a in sorted(d.glob('*.apk')):
        with zipfile.ZipFile(a) as z:
            if 'resources.arsc' not in z.namelist():continue
        out=subprocess.check_output([str(BT/'aapt2'),'dump','resources',str(a)],text=True)
        old.update(prepare.resource_ids(out))
    new=prepare.resource_ids(subprocess.check_output([str(BT/'aapt2'),'dump','resources',str(dst)],text=True))
    missing={hex(k):v for k,v in old.items() if k not in new}
    added={hex(k):v for k,v in new.items() if k not in old}
    changed={hex(k):[v,new[k]] for k,v in old.items() if k in new and v!=new[k]}
    (E/(name+'-merged-resource-diff.json')).write_text(json.dumps({'missing':missing,'added':added,'changed':changed},indent=2))
    assert not added and not changed and all(v=='xml/splits0' for v in missing.values()),(name,missing,added,changed)
    print('SPLIT_METADATA_REMOVED',name,missing,flush=True)
    before=prepare.payloads(sorted(d.glob('*.apk')));after=prepare.payloads([dst])
    assert all(after.get(k)==v for k,v in before.items()),name
    print(name,'SPLITS_VERIFIED',len(old),len(before),flush=True)
    return dst
q=merge('Qanda','Qanda.zip');p=merge('Pulda','Pulda.zip')
pooldir=W/'pool';pool.plan(q,p,pooldir)
report=runtime.merge_manifest(runtime.read_apk(q,'AndroidManifest.xml'),(pooldir/'pulda-manifest.xml').read_bytes(),E)
mapping={int(k,16):int(v,16) for k,v in json.loads((pooldir/'id-map.json').read_text()).items()}
def dex(apk,n,out):
    with zipfile.ZipFile(apk) as z:out.write_bytes(z.read(n))
def disassemble(apk,n,out):
    out.mkdir(parents=True,exist_ok=True)
    f=out.parent/(out.name+'.dex')
    dex(apk,n,f)
    logrun('disassemble-'+out.parent.name+'-'+out.name,'java','-Xmx3g','-jar',T/'baksmali.jar','disassemble','--api','29','-j','4','-o',out,f)
def assemble(root,dest):
    logrun('assemble-'+root.parent.name+'-'+root.name,'java','-Xmx3g','-jar',T/'smali.jar','assemble','--api','29','-j','4','-o',dest,root)
hostroot=W/'host';hostroot.mkdir(exist_ok=True)
for n in ('classes2','classes4'):disassemble(q,n+'.dex',hostroot/n)
guestroot=W/'guest';guestroot.mkdir(exist_ok=True)
for n in ('classes','classes2'):disassemble(p,n+'.dex',guestroot/n)
runtime.patch_host(hostroot/'classes4')
app=next((hostroot/'classes4').rglob('com/mathpresso/qanda/app/App.smali'))
s=app.read_text()
pat=r'(    invoke-static/range \{p0 \.\. p1\}, Lkr/reader/unified/StartupTrialBridge;->beforeEbookAttach\(Landroid/app/Application;Landroid/content/Context;\)V\n)(    invoke-super/range \{p0 \.\. p1\}, [^\n]+\n)'
s,n=re.subn(pat,r'\2\1',s);assert n==1
app.write_text(s)
logrun('soloader-patch',sys.executable,ROOT/'testpanda-diagnostic/patch_qanda_soloader.py',hostroot/'classes2')
runtime.patch_module(guestroot,report,E)
# Resource IDs remap only numeric Android resource constants (never strings).
# Switch tables must preserve the label/key pairing after allocation.
counts=collections.Counter()
token=re.compile(r'(?<![\w\-])0x7f[0-9a-fA-F]{6}(?![0-9a-fA-F\w])')
for f in guestroot.rglob('*.smali'):
    s=f.read_text();out=[];lines=s.splitlines(keepends=True);i=0
    sparse_labels=set()
    while i<len(lines):
        line=lines[i]
        if re.match(r'^\s*\.packed-switch\s+0x[0-9a-fA-F]+',line):
            j=i+1
            while j<len(lines) and not lines[j].strip().startswith('.end packed-switch'):j+=1
            assert j<len(lines)
            first=int(line.strip().split()[1],16)
            entries=[x.strip() for x in lines[i+1:j] if x.strip().startswith(':')]
            oldkeys=[first+k for k in range(len(entries))]
            newkeys=[mapping.get(k,k) for k in oldkeys]
            if oldkeys!=newkeys:
                lastlabel=next((x.strip() for x in reversed(out) if x.strip().startswith(':')),None)
                assert lastlabel
                sparse_labels.add(lastlabel)
                out.append('    .sparse-switch\n')
                for key,label in sorted(zip(newkeys,entries)):out.append(f'        {key:#x} -> {label}\n')
                out.append('    .end sparse-switch\n')
                counts['packed_switch_converted']+=1
                i=j+1;continue
        if re.match(r'^\s*\.sparse-switch\s*$',line):
            j=i+1
            while j<len(lines) and not lines[j].strip().startswith('.end sparse-switch'):j+=1
            assert j<len(lines)
            entries=[]
            for x in lines[i+1:j]:
                if '->' not in x:continue
                key,label=x.strip().split('->');iv=int(key.strip(),0);entries.append((mapping.get(iv,iv),label.strip()))
            if any(mapping.get(int(x.split('->')[0].strip(),0),int(x.split('->')[0].strip(),0))!=int(x.split('->')[0].strip(),0) for x in lines[i+1:j] if '->' in x):
                out.append(line)
                assert len({k for k,_ in entries})==len(entries)
                for key,label in sorted(entries):out.append(f'        {key:#x} -> {label}\n')
                out.append(lines[j]);counts['sparse_switch_reordered']+=1;i=j+1;continue
        if '"' not in line:
            def convert(m):
                k=int(m.group(),16)
                if k not in mapping:return m.group()
                counts['numeric_ids']+=1
                return hex(mapping[k])
            new=token.sub(convert,line)
            if new!=line and re.match(r'^\s*const/high16\b',line):new=new.replace('const/high16','const',1)
            line=new
        out.append(line);i+=1
    t=''.join(out)
    for label in sparse_labels:
        t,n=re.subn(r'(?m)^(\s*)packed-switch(\s+[^\n]+,\s*'+re.escape(label)+r')$',r'\1sparse-switch\2',t);assert n==1
    if t!=s:f.write_text(t)
(E/'dex-resource-remap.json').write_text(json.dumps(counts,indent=2))
print('DEX_RESOURCE_REMAP',counts,flush=True)
m=pool.Table((pooldir/'resources.arsc').read_bytes())
g=pool.Table(runtime.read_apk(p,'resources.arsc'))
candidates=[(name,mapping[k]) for k,name in g.entries.items() if g.types.names[((k>>16)&255)-1]=='string' and name=='abc_action_bar_home_description']
if not candidates:
    candidates=[(name,mapping[k]) for k,name in g.entries.items() if g.types.names[((k>>16)&255)-1]=='string']
assert candidates
src=W/'bridge-src';runtime.java_sources(report,src,pooldir,candidates[0])
# Keep host attach/onCreate ahead of guest onCreate, as in the last startup correction.
bridge=src/'StartupTrialBridge.java';s=bridge.read_text()
s=s.replace('public static synchronized void beforeEbookOnCreate(Application ebook)','private static synchronized void initPuldaAfterHost(Application ebook)')
s=s.replace('        complete=true;','        initPuldaAfterHost(ebook);\n        complete=true;',1)
s=s.replace('    public static synchronized void afterEbookOnCreate','    public static void beforeEbookOnCreate(Application ebook) { Log.i("TP_STARTUP","HOST_ONCREATE_BEGIN"); }\n    public static synchronized void afterEbookOnCreate',1)
s=s.replace('Log.i(TAG,"EBOOK_ATTACH_RETURN");','Log.i("TP_STARTUP","HOST_ONCREATE_RETURN");').replace('Log.i(TAG,"STORE_ONCREATE_RETURN");','Log.i("TP_STARTUP","PULDA_ONCREATE_DONE");')
bridge.write_text(s)
menu=src/'FloatingSwitchMenu.java';s=menu.read_text()
s=s.replace('화면 전환','학습 도구').replace('"풀다"','"학습 계획"').replace('"콴다"','"문제 풀이"')
s=s.replace('0xff242424','0xff142f45').replace('0xff444444','0xff315b73').replace('setTextSize(14)','setTextSize(16)').replace('choices.setOrientation(LinearLayout.VERTICAL)','choices.setOrientation(LinearLayout.HORIZONTAL)')
s=s.replace('    private static int dp(','''    private static java.lang.ref.WeakReference<Activity> lastQanda=new java.lang.ref.WeakReference<>(null),lastPulda=new java.lang.ref.WeakReference<>(null);
    private static boolean qanda(Activity a){return a.getClass().getName().startsWith("com.mathpresso.");}
    private static boolean pulda(Activity a){return a.getClass().getName().startsWith("com.filledu.pulda2.");}
    private static boolean alive(Activity a){return a!=null&&!a.isFinishing()&&!a.isDestroyed();}
    private static int dp(''')
s=s.replace('if (!STORE.equals(activity.getClass().getName())&&!EBOOK.equals(activity.getClass().getName())) return;', 'if (!qanda(activity)&&!pulda(activity)) return; if(qanda(activity))lastQanda=new java.lang.ref.WeakReference<>(activity);else lastPulda=new java.lang.ref.WeakReference<>(activity);')
s=s.replace('if(cls.equals(a.getClass().getName()))return;', '''boolean host=EBOOK.equals(cls);
        if((host&&qanda(a))||(!host&&pulda(a)))return;
        Activity previous=(host?lastQanda:lastPulda).get();
        if(alive(previous)&&previous.getTaskId()==a.getTaskId())cls=previous.getClass().getName();
        else cls=host?"com.mathpresso.splash.presentation.SplashActivity":STORE;''')
menu.write_text(s)
# Native libraries are retained once in the installed outer APK; use the installed ABI path.
mf=src/'ModuleFiles.java'
shutil.copyfile(ROOT/'testpanda-diagnostic/ModuleFiles-current.java.txt',mf)
s=mf.read_text().replace('String nativePath=nativeDir.getAbsolutePath();if(abi!=null)nativePath+=','if(abi==null && (nativeDir.getName().equals("arm64") || nativeDir.getName().equals("arm64-v8a")))abi="arm64-v8a";\n    String nativePath=nativeDir.getAbsolutePath();if(abi!=null)nativePath+=')
mf.write_text(s)
classes=W/'java-classes';classes.mkdir();bdir=W/'bridge-dex';bdir.mkdir()
logrun('bridge-javac','javac','-source','8','-target','8','-bootclasspath',J,'-d',classes,*sorted(src.glob('*.java')))
logrun('bridge-d8',BT/'d8','--lib',J,'--min-api','29','--output',bdir,*sorted(classes.rglob('*.class')))
for n in ('classes2','classes4'):assemble(hostroot/n,W/(n+'-patched.dex'))
gd=W/'guest-dex';gd.mkdir()
for n in ('classes','classes2'):assemble(guestroot/n,gd/(n+'.dex'))
runtime.package(q,p,pooldir,W/'classes4-patched.dex','classes4.dex',gd,bdir/'classes.dex',W/'assembled.apk',E)
from design_integrated import apply
apply(W/'assembled.apk',W/'classes2-patched.dex',W/'unsigned.apk',E)
logrun('align',BT/'zipalign','-P','16','-f','4',W/'unsigned.apk',W/'aligned.apk')
logrun('keygen','keytool','-genkeypair','-keystore',W/'local-test.jks','-storepass','android','-keypass','android','-alias','diagnostic','-dname','CN=Disposable integration test','-keyalg','RSA','-keysize','2048','-validity','30')
out=W/'TestPulda_Quanda_Integrated.apk'
logrun('sign',BT/'apksigner','sign','--ks',W/'local-test.jks','--ks-pass','pass:android','--key-pass','pass:android','--out',out,W/'aligned.apk')
logrun('verify-signature',BT/'apksigner','verify','--verbose',out)
logrun('verify-alignment',BT/'zipalign','-c','-P','16','4',out)
logrun('badging',BT/'aapt2','dump','badging',out)
logrun('resources-final',BT/'aapt2','dump','resources',out)
(E/'final-sha256.txt').write_text(hashlib.sha256(out.read_bytes()).hexdigest()+'  '+out.name+'\n')
print('BUILD_PASSED',out.stat().st_size,flush=True)
