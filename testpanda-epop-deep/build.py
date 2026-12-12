"""Standalone Epop trace only; original bytes used solely as static input.
No license/integrity code, native libraries, assets or resource IDs are modified.
"""
import hashlib,json,os,re,shutil,subprocess,zipfile
from pathlib import Path
W=Path('epop-work');E=Path('epop-evidence');W.mkdir(exist_ok=True);E.mkdir(exist_ok=True)
T=Path('extra-tools');BT=Path(os.environ['ANDROID_HOME'])/'build-tools/35.0.0';J=Path(os.environ['ANDROID_HOME'])/'platforms/android-35/android.jar'
def run(name,*args):
    r=subprocess.run([str(a) for a in args],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (E/(name+'.log')).write_bytes(r.stdout)
    if r.returncode:raise RuntimeError(name+': '+r.stdout.decode(errors='replace')[-3000:])
    return r.stdout.decode(errors='replace')
def sha(b):return hashlib.sha256(b).hexdigest()
orig=W/'original';orig.mkdir()
with zipfile.ZipFile('extra-inputs/Epop.zip') as z:
    for i in z.infolist():
        if i.filename.endswith('.apk'):
            p=orig/Path(i.filename).name
            assert not p.exists()
            p.write_bytes(z.read(i))
files=sorted(orig.glob('*.apk'));assert len(files)==4
base=next(p for p in files if p.name=='base.apk')
# Record only Cocos library metadata, not unrelated manifest values.
xml=subprocess.run([str(BT/'aapt2'),'dump','xmltree',str(base),'--file','AndroidManifest.xml'],capture_output=True,text=True)
parts=xml.stdout.splitlines()
selected=[line.strip() for line in parts if 'android.app.lib_name' in line or '"cocos2djs"' in line]
(E/'cocos-metadata.json').write_text(json.dumps({'exit':xml.returncode,'matched':selected},indent=2))
inventory=[]
for p in files:
    run('original-cert-'+p.stem,BT/'apksigner','verify','--print-certs',p)
    run('original-badging-'+p.stem,BT/'aapt2','dump','badging',p)
    with zipfile.ZipFile(p) as z:
        for n in z.namelist():
            if n.startswith('lib/') and n.endswith('.so'):
                b=z.read(n);f=W/Path(n).name;f.write_bytes(b)
                inventory.append({'split':p.name,'name':n,'bytes':len(b),'sha256':sha(b),'zip_compression':z.getinfo(n).compress_type})
                run('elf-'+f.name,'readelf','-h','-d',f)
(E/'native-inventory.json').write_text(json.dumps(inventory,indent=2))
run('keygen','keytool','-genkeypair','-keystore',W/'debug.jks','-storepass','android','-keypass','android','-alias','diagnostic','-dname','CN=Standalone diagnostic','-keyalg','RSA','-keysize','2048','-validity','30')
def sign(src,dst,name):
    aligned=W/(name+'-aligned.apk')
    run(name+'-align',BT/'zipalign','-P','16','-f','4',src,aligned)
    run(name+'-sign',BT/'apksigner','sign','--ks',W/'debug.jks','--ks-pass','pass:android','--key-pass','pass:android','--out',dst,aligned)
    run(name+'-verify',BT/'apksigner','verify','--print-certs',dst)
trace=W/'traced';trace.mkdir()
for f in files:
    if f!=base:sign(f,trace/f.name,'trace-'+f.stem)
work=W/'dex';work.mkdir()
records=[];helpers=[];changed={}
def marker(label):
    i=len(helpers);helpers.append('public static void m'+str(i)+'(){mark('+json.dumps(label)+');}')
    records.append({'method':'m'+str(i),'event':label})
    return '    invoke-static {}, Lepop/diagnostic/Trace;->m'+str(i)+'()V\n'
method=re.compile(r'(?ms)^(\.method [^\n]+)\n(.*?)^\.end method')
with zipfile.ZipFile(base) as z:
    dexnames=[n for n in z.namelist() if re.fullmatch(r'classes\d*\.dex',n)]
    for n in dexnames:
        raw=work/n;raw.write_bytes(z.read(n));d=work/n[:-4]
        run('disassemble-'+n,'java','-Xmx3g','-jar',T/'baksmali.jar','disassemble','--api','29','-j','4','-o',d,raw)
        count=0
        for f in d.rglob('*.smali'):
            s=f.read_text()
            c=re.search(r'(?m)^\.class .*?(L[^;]+;)$',s)
            if not c:continue
            cls=c[1]
            # Only ordinary app/engine/AndroidX lifecycle boundaries. Do not instrument protection code.
            if not cls.startswith(('Lorg/cocos2dx/','Landroidx/core/app/CoreComponentFactory;')):continue
            def inject(m):
                head,body=m.groups()
                if re.search(r'\b(native|abstract)\b',head):return m.group()
                sig=head.split()[-1];label=cls+' '+sig
                life=bool(re.match(r'(?:attachBaseContext|onCreate|onStart|onResume|onPause|onDestroy|init|instantiateApplication|instantiateActivity|instantiateClassLoader|onAttach|onNewIntent)\(',sig))
                if cls in ('Landroidx/core/app/CoreComponentFactory;','Lorg/cocos2dx/javascript/AppActivity;'):
                    life=life or sig.startswith('<clinit>(') or sig.startswith('<init>(')
                # Keep caller-sensitive native loader invocation in its original method.
                pat=re.compile(r'(?m)^(    invoke-static(?:/range)? \{([vp]\d+)(?: \.\. \2)?\}, Ljava/lang/System;->(loadLibrary|load)\(Ljava/lang/String;\)V)\s*$')
                def native(x):
                    reg=x[2]
                    return marker(label+' '+x[3]+' BEGIN')+'    invoke-static/range {'+reg+' .. '+reg+'}, Lepop/diagnostic/Trace;->library(Ljava/lang/String;)V\n'+x[1]+'\n'+marker(label+' '+x[3]+' RETURN').rstrip('\n')
                body=pat.sub(native,body)
                if life:
                    q=re.search(r'(?m)^    (?![.#:\s])\S+.*$',body)
                    if q:
                        body=body[:q.start()]+marker(label+' ENTER')+body[q.start():]
                        def ret(x):
                            line=x[0];extra=''
                            if sig.startswith('instantiateApplication(') and 'return-object' in line:
                                reg=line.split()[-1];extra='    invoke-static/range {'+reg+' .. '+reg+'}, Lepop/diagnostic/Trace;->app(Ljava/lang/Object;)V\n'
                            return extra+marker(label+' RETURN')+line
                        body=re.sub(r'(?m)^    return(?:-void|-object|-wide)?(?: [vp]\d+)?$',ret,body)
                return head+'\n'+body+'.end method'
            if cls in ('Lorg/cocos2dx/lib/Cocos2dxActivity;','Lorg/cocos2dx/javascript/AppActivity;'):
                summary={'class':cls,'dex':n,'methods':{}}
                for match in method.finditer(s):
                    signature=match[1].split()[-1]
                    if not signature.startswith(('onCreate(','onLoadNativeLibraries(')): continue
                    lines=[]
                    for line in match[2].splitlines():
                        item=line.strip()
                        if signature.startswith('onLoadNativeLibraries('):
                            if item.startswith(('invoke-','move-result','iget-object','.param ','.local ','.registers','return','move-object','const/','const-','sget-object')):
                                lines.append(item)
                        elif re.search(r'->(onCreate|onLoadNativeLibraries|init|loadLibrary)\(',item) or item.startswith(('.param ','.local ')):
                            lines.append(item)
                    summary['methods'][signature]=lines
                (E/(f.stem+'-loader-summary.json')).write_text(json.dumps(summary,indent=2))
            result=method.sub(inject,s)
            if result!=s:f.write_text(result);count+=1
        if count:
            target=work/('patched-'+n)
            run('assemble-'+n,'java','-Xmx3g','-jar',T/'smali.jar','assemble','--api','29','-j','4','-o',target,d)
            changed[n]=target
assert records and changed
(E/'trace-sites.json').write_text(json.dumps(records,indent=2))
src=work/'Trace.java';src.write_text('''package epop.diagnostic;
import android.app.Application;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.util.Log;
public final class Trace {
  public static void mark(String event){Log.i("EPOP_TRACE",event+" pid="+android.os.Process.myPid()+" tid="+android.os.Process.myTid()+" elapsedNs="+android.os.SystemClock.elapsedRealtimeNanos()+" sdk="+Build.VERSION.SDK_INT+" abi="+java.util.Arrays.toString(Build.SUPPORTED_ABIS));}
  public static void library(String name){Log.i("EPOP_TRACE","SO requested="+name);}
  public static void app(Object a){if(a instanceof Application){Application x=(Application)a;Log.i("EPOP_TRACE","factory result class="+x.getClass().getName()+" loader="+x.getClass().getClassLoader());}}
'''+''.join(helpers)+'}')
classes=work/'java';classes.mkdir();d8=work/'d8';d8.mkdir()
run('javac','javac','-source','8','-target','8','-classpath',J,'-d',classes,src)
run('d8',BT/'d8','--lib',J,'--min-api','24','--output',d8,*classes.rglob('*.class'))
nextdex='classes'+str(max(int(re.fullmatch(r'classes(\d*)\.dex',n)[1] or '1') for n in dexnames)+1)+'.dex'
unsigned=W/'trace-base.apk'
sig=re.compile(r'^META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$',re.I)
with zipfile.ZipFile(base) as z,zipfile.ZipFile(unsigned,'w') as out:
    for i in z.infolist():
        if not sig.match(i.filename):out.writestr(i,changed[i.filename].read_bytes() if i.filename in changed else z.read(i))
    out.write(d8/'classes.dex',nextdex,compress_type=zipfile.ZIP_DEFLATED)
sign(unsigned,trace/base.name,'trace-base')
for group in (trace,):
    for item in inventory:
        with zipfile.ZipFile(group/item['split']) as z:
            assert sha(z.read(item['name']))==item['sha256']
manifest_diff=[]
for f in files:
    with zipfile.ZipFile(f) as before,zipfile.ZipFile(trace/f.name) as after:
        x={i.filename:sha(before.read(i)) for i in before.infolist() if not i.is_dir() and not i.filename.startswith('META-INF/')}
        y={i.filename:sha(after.read(i)) for i in after.infolist() if not i.is_dir() and not i.filename.startswith('META-INF/')}
        delta=[{'entry':n,'original':x.get(n),'traced':y.get(n)} for n in sorted(x.keys()|y.keys()) if x.get(n)!=y.get(n)]
        assert all(re.fullmatch(r'classes\d*\.dex',z['entry']) or z['entry']=='stamp-cert-sha256' for z in delta),delta
        manifest_diff.append({'split':f.name,'changed':delta,'unchanged':sum(x.get(k)==v for k,v in y.items())})
(E/'entry-byte-diff.json').write_text(json.dumps(manifest_diff,indent=2))
print('STANDALONE_TRACE_READY',len(records),'sites; native original bytes verified',flush=True)
