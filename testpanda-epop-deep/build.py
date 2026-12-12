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
        for f in sorted(d.rglob('*.smali')):
            s=f.read_text()
            c=re.search(r'(?m)^\.class .*?(L[^;]+;)$',s)
            if not c:continue
            cls=c[1]
            # Only ordinary app/engine/AndroidX lifecycle boundaries. Do not instrument protection code.
            factory=cls=='Landroidx/core/app/CoreComponentFactory;'
            if factory:original_factory=s
            major=factory or cls in (
                'Lorg/cocos2dx/javascript/AppActivity;','Lorg/cocos2dx/javascript/MyApplication;',
                'Lorg/cocos2dx/lib/Cocos2dxActivity;','Lorg/cocos2dx/lib/Cocos2dxHelper;',
                'Lorg/cocos2dx/lib/CanvasRenderingContext2DImpl;','Lorg/cocos2dx/lib/Cocos2dxRenderer;',
                'Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;','Landroidx/startup/InitializationProvider;',
                'Landroidx/startup/AppInitializer;','Lorg/cocos2dx/javascript/Helper;',
                'Lorg/cocos2dx/javascript/Widget;','Lorg/cocos2dx/javascript/GDPRConsentHelper;')
            if not (major or cls.startswith('Lorg/cocos2dx/')):continue
            def report(reg,kind):
                return '    invoke-static/range {'+reg+' .. '+reg+'}, Lepop/diagnostic/Trace;->'+kind+'(Ljava/lang/Object;)V\n'
            def inject(m):
                head,body=m.groups()
                if re.search(r'\b(native|abstract)\b',head):return m.group()
                sig=head.split()[-1];name=sig.split('(')[0];label=cls+' '+sig
                life=name in ('attachBaseContext','onCreate','onStart','onResume','onPause','onDestroy','init','instantiateApplication','instantiateActivity','instantiateClassLoader','onAttach','onNewIntent','onLoadNativeLibraries')
                if major:
                    life=life or factory or name in ('<clinit>','<init>','onSurfaceCreated','onSurfaceChanged','onCreateView','onWindowFocusChanged','onCreateView','onAttachedToWindow','onStop','discoverAndInitialize','doInitialize','initializeComponent','onConfigurationChanged','onActivityCreated','onActivityStarted','onActivityResumed','onCreateApplication','initView')
                lines=body.splitlines(True)
                pre={};post={}
                def add(d,i,label):d[i]=d.get(i,'')+marker(label)
                first=True;seq=0
                for i,line in enumerate(lines):
                    if not re.match(r'^    [a-z]',line):continue
                    op=line.strip()
                    if first and life:
                        add(pre,i,label+' ENTER');first=False
                        if sig=='onCreate(Landroid/os/Bundle;)V' and major and ' static ' not in head:
                            pre[i]+=report('p1','state')
                    if life and re.fullmatch(r'return(?:-void|-object|-wide)?(?: [vp]\d+)?',op):
                        if factory and op.startswith('return-object'):
                            pre[i]=pre.get(i,'')+report(op.split()[-1],'type')
                        add(pre,i,label+' RETURN')
                    if life and (op.startswith('move-exception ') or op.startswith('throw ')):
                        where=post if op.startswith('move-exception') else pre
                        add(where,i,label+' '+op.split()[0])
                        where[i]+=report(op.split()[-1],'type')
                    if name=='onLoadNativeLibraries' and op.startswith('iget-object ') and '->metaData:' in op:
                        add(pre,i,label+' metadata BEGIN')
                        add(post,i,label+' metadata RETURN')
                        post[i]+=report(op.split()[1].rstrip(','),'type')
                    call=re.match(r'invoke-\S+ \{([^}]*)\}, (L[^;]+;)->([^ (]+)\(',op)
                    if not call:continue
                    args,owner,methodname=call.groups()
                    loader=owner=='Ljava/lang/System;' and methodname in ('load','loadLibrary')
                    if not (loader or major and life):continue
                    seq+=1
                    public=owner.startswith(('Landroid/','Landroidx/','Lorg/cocos2dx/','Ljava/','Ljavax/','Lkotlin/'))
                    desc=label+' call#'+str(seq)+' '+(owner+'->'+methodname if public else 'external')
                    j=i+1
                    while j<len(lines) and (not lines[j].strip() or lines[j].strip().startswith(('.',':','#'))):j+=1
                    result=j<len(lines) and lines[j].strip().startswith('move-result')
                    end=j if result else i
                    add(pre,i,desc+' BEGIN')
                    if loader:pre[i]+=report(args.split()[0],'libraryName')
                    if name=='onLoadNativeLibraries' and methodname=='getString':
                        pre[i]+=report(args.split(',')[-1].strip(),'key')
                    add(post,end,desc+' RETURN')
                    if result and lines[j].strip().startswith('move-result-object') and name=='onLoadNativeLibraries':
                        how={'getString':'libraryName','getPackageName':'packageName'}.get(methodname,'type')
                        post[end]+=report(lines[j].split()[1],how)
                result=''.join(pre.get(i,'')+v+post.get(i,'') for i,v in enumerate(lines))
                return head+'\n'+result+'.end method'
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
# Recover the interface at the observed factory frame from the original, unmodified DEX.
# Do not log literal values, authentication data or executable code.
def startup_metadata():
    roots=[work/n[:-4] for n in dexnames]
    def lookup(owner,sig):
        for root in roots:
            file=root/(owner[1:-1]+'.smali')
            if not file.is_file():continue
            data=original_factory if owner=='Landroidx/core/app/CoreComponentFactory;' else file.read_text()
            for m in method.finditer(data):
                if m[1].split()[-1]!=sig:continue
                rows=[x.strip() for x in m[2].splitlines() if x.strip()]
                info={'owner':owner,'dex':root.name+'.dex','signature':m[1],
                      'debug_names':[x.split(' #')[0][:130] for x in rows if x.startswith(('.local ','.param '))],
                      'register_count':next((x for x in rows if x.startswith(('.registers ','.locals '))),None),
                      'line_numbers':[x for x in rows if x.startswith('.line ')],
                      'returns':[x.split()[0] for x in rows if x.startswith('return')],
                      'call_count':sum(x.startswith('invoke-') for x in rows),
                      'types':sorted(set(re.findall(r'\)(L[^;\s]+;|\[+L[^;\s]+;|[ZBSCIDFJ])',m[2]))),
                      'has_exception_handler':any(x.startswith('.catch') for x in rows)}
                return info,rows
        return {'owner':owner,'signature':sig,'found':False},[]
    caller,rows=lookup('Landroidx/core/app/CoreComponentFactory;','<clinit>()V')
    out={'caller':caller}
    for row in rows:
        call=re.match(r'(invoke-[^ ]+) \{([^}]*)\}, (L[^;]+;)->(\S+)',row)
        if not call:continue
        op,args,owner,sig=call.groups()
        out['invocation']={'kind':op,'registers':args,'owner':owner,'signature':sig}
        target,inner=lookup(owner,sig)
        target['value_categories']=sorted(set(x.split()[0] for x in inner if x.startswith(('const','move-result','move-exception','new-instance','new-array','sget','iget'))))
        target['call_interfaces']=[x.split('->')[-1].split(' #')[0] for x in inner if x.startswith('invoke-') and '->' in x]
        out['direct_callee']=target
        break
    out['markers']=[x for x in records if x['event'].startswith('Landroidx/core/app/CoreComponentFactory; <clinit>')]
    if caller.get('dex'):
        out['original_dex_sha256']=sha((work/caller['dex']).read_bytes())
    (E/'factory-interface.json').write_text(json.dumps(out,indent=2))
    print('FACTORY_INTERFACE',json.dumps(out),flush=True)
startup_metadata()

assert records and changed
(E/'trace-sites.json').write_text(json.dumps(records,indent=2))
src=work/'Trace.java';src.write_text('''package epop.diagnostic;
import android.app.Application;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.util.Log;
public final class Trace {
  public static void mark(String event){Log.i("EPOP_TRACE",event+" pid="+android.os.Process.myPid()+" tid="+android.os.Process.myTid()+" elapsedNs="+android.os.SystemClock.elapsedRealtimeNanos()+" sdk="+Build.VERSION.SDK_INT+" abi="+java.util.Arrays.toString(Build.SUPPORTED_ABIS));}
  public static void type(Object v){mark("type="+(v==null?"null":v.getClass().getName()));}
  public static void state(Object v){mark("savedInstanceState="+(v==null?"null":"present"));}
  public static void libraryName(Object v){mark("library="+(v instanceof String?new java.io.File((String)v).getName():"null"));}
  public static void packageName(Object v){mark("package="+String.valueOf(v));}
  public static void key(Object v){mark("metadata key="+String.valueOf(v));}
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

