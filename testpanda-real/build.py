"""Build an actual five-module APK from the successful baseline and exact original split archives."""
import json,os,sys,copy,zipfile,re,hashlib,subprocess,runpy,shutil
from pathlib import Path
ROOT=Path.cwd();W=ROOT/'extra-resource-work';E=ROOT/'extra-resource-evidence'
W.mkdir(exist_ok=True);E.mkdir(exist_ok=True)
sys.path.insert(0,str(ROOT/'integration-source/activity-all-trial'))
sys.path.insert(0,str(ROOT/'testpanda-real'))
from manifest_merge import manifest_merge
from patch_module import patch
BT=Path(os.environ['ANDROID_HOME'])/'build-tools/35.0.0';J=Path(os.environ['ANDROID_HOME'])/'platforms/android-35/android.jar'
T=ROOT/'extra-tools'
def run(name,*args):
    print('STAGE',name,flush=True)
    with (E/(name+'.log')).open('wb') as f:
        r=subprocess.run([str(x) for x in args],stdout=f,stderr=subprocess.STDOUT)
    if r.returncode:
        print((E/(name+'.log')).read_text(errors='replace')[-10000:],flush=True)
        raise SystemExit(name+' failed '+str(r.returncode))
# Reuse the validated resource pooling, image treatment and split normalization.
runpy.run_path(str(ROOT/'testpanda-diagnostic/plan_extra_resources.py'),run_name='__main__')
import pool
baseline=next((ROOT/'verified-baseline').rglob('*.apk'))
APPS=[('math','GeoGebra_Math_Solver','org.geogebra.math.solver','pq_math_','org.geogebra.math.solver.MainActivity'),
      ('geometry','Geometry_Solver_Trigonometry','net.cleanapps.geometry','pq_geometry_','net.cleanapps.geometry.MainActivity'),
      ('vocab','Epop','kr.epopsoft.word','pq_vocab_','org.cocos2dx.javascript.AppActivity')]
modules=[(owner,pkg,prefix,(W/('pool-'+name)/'pulda-manifest.xml').read_bytes()) for owner,name,pkg,prefix,entry in APPS]
with zipfile.ZipFile(baseline) as z:manifest,specs=manifest_merge(z.read('AndroidManifest.xml'),modules)
(E/'manifest-five.json').write_text(json.dumps(specs,ensure_ascii=False,indent=2))
def j(s):return json.dumps(s,ensure_ascii=True)
def metadata_code(meta):
    code=[]
    for a in meta:
        v=a.get('value',a.get('resource'))
        if v is None:continue
        if isinstance(v,str):code.append('b.putString('+j(a['name'])+','+j(v)+');')
        elif isinstance(v,(tuple,list)):
            t,n=v
            if t==18:code.append('b.putBoolean('+j(a['name'])+','+('true' if n else 'false')+');')
            elif t in (1,16,17):code.append('b.putInt('+j(a['name'])+','+str(n if n<2**31 else n-2**32)+');')
    return ''.join(code)
cfg=[]
nested={}
for spec,app in zip(specs,APPS):
    owner,name,pkg,prefix,entry=app
    spec['entry']=entry
    single=W/(name+'.apk');p=W/('pool-'+name)
    m={int(k,16):int(v,16) for k,v in json.loads((p/'id-map.json').read_text()).items()}
    smali=W/('dex-'+owner);smali.mkdir()
    dexfiles=[]
    with zipfile.ZipFile(single) as z:
        for n in z.namelist():
            if not re.fullmatch(r'classes\d*\.dex',n):continue
            src=smali/n;src.write_bytes(z.read(n));out=smali/n[:-4]
            run(owner+'-disassemble-'+n,'java','-Xmx3g','-jar',T/'baksmali.jar','disassemble','--api','29','-j','4','-o',out,src)
            dexfiles.append((n,out,src))
    patch(smali,spec,m,E)
    for n,src,dest in dexfiles:
        run(owner+'-assemble-'+n,'java','-Xmx3g','-jar',T/'smali.jar','assemble','--api','29','-j','4','-o',dest,src)
    module=W/(owner+'-module.apk')
    with zipfile.ZipFile(module,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=1) as z:
        z.writestr('AndroidManifest.xml',(p/'pulda-manifest.xml').read_bytes())
        for n,src,dest in dexfiles:z.write(dest,n)
        # Java ServiceLoader descriptors and classpath resources are not signatures.
        copied=set(z.namelist())
        signature=re.compile(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',re.I)
        for source in [single,*sorted((W/name).glob('*.apk'))]:
            with zipfile.ZipFile(source) as original:
                for n in original.namelist():
                    if n in copied or n.endswith('/') or signature.match(n) or n=='AndroidManifest.xml' or n=='resources.arsc' or n.startswith(('res/','assets/','lib/')) or re.fullmatch(r'classes\d*\.dex',n):continue
                    z.writestr(n,original.read(n));copied.add(n)
        services=sorted(n for n in copied if n.startswith('META-INF/services/'))
        (E/(owner+'-service-resources.json')).write_text(json.dumps(services,indent=2))
        print('ORIGINAL_SERVICE_RESOURCES',owner,services,flush=True)
        with zipfile.ZipFile(W/(name+'-treated-assets.zip')) as a:
            for n in a.namelist():z.writestr(n,a.read(n))
    native=W/name/'split_config.arm64_v8a.apk'
    assert native.exists()
    h=hashlib.sha256(module.read_bytes()).hexdigest()[:20]
    nested[owner]=(module,native)
    cfg.append('case '+j(owner)+':return new ModuleConfig('+','.join(j(spec[k]) for k in ('owner','pkg','prefix','app','factory'))+','+j(h)+'){android.os.Bundle metadata(){android.os.Bundle b=new android.os.Bundle();'+metadata_code(spec['metadata'])+'return b;}};')
    print('ACTUAL_MODULE',owner,'dex',len(dexfiles),'bytes',module.stat().st_size,'native',native.stat().st_size,flush=True)
# Rebrand only matching display strings appended by the modules; preserve baseline values.
with zipfile.ZipFile(W/'stage-3.zip') as z:table=pool.Table(z.read('resources.arsc'))
with zipfile.ZipFile(baseline) as z:old=pool.Table(z.read('resources.arsc'))
brands={'GeoGebra Math Solver':'테스트 수식 풀이','Math Solver':'테스트 수식 풀이','GeoGebra':'테스트 수식 풀이','Geometry Solver':'테스트 기하 풀이','Geometry Solver: Trigonometry':'테스트 기하 풀이','말해보카':'테스트 영어 어휘','Epop':'테스트 영어 어휘','epop':'테스트 영어 어휘'}
brandcount=0
for i in range(len(old.global_pool.names),len(table.global_pool.names)):
    n=table.global_pool.names[i]
    if n in brands:
        val=brands[n];table.global_pool.names[i]=val;table.global_pool.raw[i]=pool.encode(val,table.global_pool.utf8);brandcount+=1
resource=table.build();check=pool.Table(resource)
assert all(check.entries.get(k)==v for k,v in old.entries.items())
assert check.global_pool.names[:len(old.global_pool.names)]==old.global_pool.names
(E/'brand-string-changes.json').write_text(json.dumps({'android_exact_display_strings':brandcount,'native_code_modified':False,'compiled_native_strings_not_rewritten':True},indent=2))
# Compile new runtime in addition to the unchanged verified baseline.
src=W/'runtime-src';src.mkdir()
for f in (ROOT/'testpanda-real').glob('*.java'):shutil.copyfile(f,src/f.name)
(src/'ModuleConfig.java').write_text('package kr.reader.unified;abstract class ModuleConfig{final String owner,pkg,prefix,app,factory,hash;ModuleConfig(String o,String p,String x,String a,String f,String h){owner=o;pkg=p;prefix=x;app=a;factory=f;hash=h;}abstract android.os.Bundle metadata();static ModuleConfig forOwner(String o){switch(o){'+''.join(cfg)+'default:throw new IllegalArgumentException(o);}}}')
classes=W/'java';dex=W/'runtime-dex';classes.mkdir();dex.mkdir()
run('compile-runtime','javac','-source','8','-target','8','-classpath',J,'-d',classes,*sorted(src.glob('*.java')))
run('dex-runtime',BT/'d8','--lib',J,'--min-api','29','--output',dex,*sorted(classes.rglob('*.class')))
with zipfile.ZipFile(baseline) as z:
    orig=z.namelist();assert 'classes7.dex' in orig
    (W/'classes7.dex').write_bytes(z.read('classes7.dex'))
    next_dex='classes'+str(1+max([int(m.group(1) or '1') for n in orig if (m:=re.fullmatch(r'classes(\d*)\.dex',n))]))+'.dex'
run('disassemble-baseline-bridge','java','-Xmx3g','-jar',T/'baksmali.jar','disassemble','--api','29','-o',W/'baseline-smali',W/'classes7.dex')
f=W/'baseline-smali/kr/reader/unified/FloatingSwitchMenu.smali'
s=f.read_text()
s,n=re.subn(r'(?ms)^(\.method [^\n]*\battach\(Landroid/app/Activity;\)V)\n.*?^\.end method',lambda m:m[1]+'\n    .locals 0\n    invoke-static {p0}, Lkr/reader/unified/FiveStudyMenu;->attach(Landroid/app/Activity;)V\n    return-void\n.end method',s)
assert n==1;f.write_text(s)
run('assemble-baseline-bridge','java','-Xmx3g','-jar',T/'smali.jar','assemble','--api','29','-o',W/'classes7-patched.dex',W/'baseline-smali')
with zipfile.ZipFile(baseline) as base,zipfile.ZipFile(W/'stage-3.zip') as res,zipfile.ZipFile(W/'unsigned.apk','w') as out:
    names=set(base.namelist())
    for i in base.infolist():
        if re.match(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',i.filename,re.I):continue
        b=manifest if i.filename=='AndroidManifest.xml' else resource if i.filename=='resources.arsc' else (W/'classes7-patched.dex').read_bytes() if i.filename=='classes7.dex' else base.read(i)
        out.writestr(copy.copy(i),b)
    for n in res.namelist():
        if n.startswith('res/') and n not in names:out.writestr(n,res.read(n),compress_type=zipfile.ZIP_DEFLATED)
    out.write(dex/'classes.dex',next_dex,compress_type=zipfile.ZIP_DEFLATED)
    for owner,(module,native) in nested.items():
        out.write(module,'assets/extra/'+owner+'/module.apk',compress_type=zipfile.ZIP_STORED)
        out.write(native,'assets/extra/'+owner+'/native.apk',compress_type=zipfile.ZIP_STORED)
run('align',BT/'zipalign','-P','16','-f','4',W/'unsigned.apk',W/'aligned.apk')
run('keygen','keytool','-genkeypair','-keystore',W/'test.jks','-storepass','android','-keypass','android','-alias','test','-dname','CN=Integration validation','-keyalg','RSA','-keysize','2048','-validity','30')
apk=W/'TestPanda_Actual_Five.apk'
run('sign',BT/'apksigner','sign','--ks',W/'test.jks','--ks-pass','pass:android','--key-pass','pass:android','--out',apk,W/'aligned.apk')
run('verify',BT/'apksigner','verify','--verbose',apk)
run('badging',BT/'aapt2','dump','badging',apk)
run('resources',BT/'aapt2','dump','resources',apk)
(E/'build-result.json').write_text(json.dumps({'size':apk.stat().st_size,'sha256':hashlib.sha256(apk.read_bytes()).hexdigest(),'resources':len(check.entries),'modules':list(nested),'native_original_splits':True,'brand_count':brandcount},indent=2))
print('REAL_FIVE_BUILD_PASS',apk.stat().st_size,flush=True)
