"""Install only the newly built APK in the restored ephemeral test AVD."""
import subprocess,pathlib,time,xml.etree.ElementTree as ET,re,hashlib,json
E=pathlib.Path('extra-resource-evidence');E.mkdir(exist_ok=True)
APK=pathlib.Path('extra-resource-work/TestPanda_Actual_Five.apk')
PACKAGE='com.mathpresso.qanda'
def run(*args,timeout=30,check=False):
    r=subprocess.run(['adb',*map(str,args)],capture_output=True,timeout=timeout)
    if check and r.returncode:raise RuntimeError(f'{args}: {r.stdout.decode(errors="replace")} {r.stderr.decode(errors="replace")}')
    return r
def out(*args,timeout=30):
    r=run(*args,timeout=timeout);return r.stdout.decode(errors='replace')+r.stderr.decode(errors='replace')
def capture(name):
    state=out('shell','dumpsys','activity','activities')
    (E/(name+'-activity.txt')).write_text(state)
    shot=run('exec-out','screencap','-p',timeout=15).stdout
    if shot.startswith(b'\x89PNG'):(E/(name+'.png')).write_bytes(shot)
    path='/data/local/tmp/testpanda-current.xml'
    run('shell','rm','-f',path)
    run('shell','uiautomator','dump',path,timeout=20)
    xml=out('shell','cat',path)
    (E/(name+'.xml')).write_text(xml)
    try:nodes=list(ET.fromstring(xml).iter('node'))
    except ET.ParseError:nodes=[]
    top=next((l.strip() for l in state.splitlines() if 'topResumedActivity=' in l or 'mResumedActivity:' in l),'')
    print('SCREEN',name,top,[(n.get('text'),n.get('content-desc')) for n in nodes if n.get('text') or n.get('content-desc')][:30],flush=True)
    return top,nodes
def click(n):
    a=list(map(int,re.findall(r'\d+',n.get('bounds',''))))
    if len(a)!=4:return False
    run('shell','input','tap',(a[0]+a[2])//2,(a[1]+a[3])//2,check=True);return True
def node(nodes,label):
    return next((n for n in nodes if label in (n.get('text'),n.get('content-desc'))),None)
def get_gate(label,limit=12):
    for i in range(limit):
        top,nodes=capture(f'{label}-{i:02}')
        perm=next((n for n in nodes if n.get('resource-id','').endswith((':id/permission_allow_button',':id/permission_allow_foreground_only_button'))),None)
        if perm is not None:click(perm);time.sleep(2);continue
        n=node(nodes,'학습 도구')
        if n is not None:return top,n
        
        time.sleep(4)
    raise RuntimeError('No verified floating switch on '+label)
def switch(target,label):
    top,n=get_gate(label)
    if n is None:raise RuntimeError('No switch menu')
    click(n);time.sleep(1)
    _,nodes=capture(label+'-menu')
    n=node(nodes,target)
    if n is None:raise RuntimeError('Missing switch choice '+target)
    click(n);time.sleep(6)
def report_logs():
    for name,args in [('logcat',('logcat','-d','-v','threadtime')),('crash',('logcat','-d','-b','crash')),('lastanr',('shell','dumpsys','activity','lastanr')),('exit-info',('shell','dumpsys','activity','exit-info',PACKAGE))]:
        try:(E/(name+'.txt')).write_text(out(*args,timeout=45))
        except Exception as e:print(name,e,flush=True)

print('DEVICE',out('shell','getprop','ro.build.version.sdk'),out('shell','getprop','ro.product.cpu.abilist'),out('shell','getprop','ro.dalvik.vm.native.bridge'),flush=True)
snapshots=out('emu','avd','snapshot','list');(E/'restored-snapshot.txt').write_text(snapshots)
assert 'testpanda_reuse' in snapshots
old=out('shell','pm','path',PACKAGE);assert 'package:' in old
run('uninstall',PACKAGE,timeout=90,check=True)
r=run('install','--no-incremental','--no-streaming','--abi','arm64-v8a',APK,timeout=240)
install=(r.stdout+r.stderr).decode(errors='replace');(E/'install.txt').write_text(install)
print('INSTALL',install,flush=True);assert r.returncode==0 and 'Success' in install
run('logcat','-b','all','-c')
def start_host():
    print('HOST_RECOVERY',out('shell','am','start','-W','-n',PACKAGE+'/com.mathpresso.splash.presentation.SplashActivity',timeout=90),flush=True)
    top,_=get_gate('host')
    if 'com.mathpresso.' not in top:
        switch('문제 풀이','recover-host')
        top,_=get_gate('recovered-host')
    assert 'com.mathpresso.' in top,top
def get_dest(label,target,owner):
    for i in range(7):
        top,nodes=capture(f'{label}-{i:02}')
        if target in top and node(nodes,'학습 도구') is not None:
            return 'PASS',top
        if 'LicenseActivity' in top and owner in ('geometry','vocab'):
            return 'LICENSE_GATE',top
        if owner in ('math','geometry','vocab'):
            crash=out('logcat','-d','-b','crash')
            (E/(owner+'-crash.txt')).write_text(crash)
            if 'Process: '+PACKAGE+':tp_'+owner in crash or 'Cmdline: '+PACKAGE+':tp_'+owner in crash:
                print('MODULE_CRASH',owner,crash[-12000:],flush=True)
                return 'CRASH',top
        time.sleep(3)
    return 'FAIL',top
results=[]
try:
    start_host()
    initial=out('shell','pidof',PACKAGE).strip();assert initial
    # Wait for prewarm to be requested, and retain independent process logs.
    time.sleep(12)
    (E/'prewarm-log.txt').write_text(out('logcat','-d','-s','TP_REAL:I','*:S'))
    for label,target,owner in [
        ('학습 계획','com.filledu.pulda2.MainActivity','pulda'),
        ('수식 풀이','org.geogebra.math.solver.MainActivity','math'),
        ('기하 풀이','net.cleanapps.geometry.MainActivity','geometry'),
        ('영어 어휘','org.cocos2dx.javascript.AppActivity','vocab')]:
        row={'module':owner,'expected':target}
        try:
            run('logcat','-b','crash','-c')
            switch(label,'to-'+owner)
            state,top=get_dest('destination-'+owner,target,owner)
            row.update({'result':state,'top':top,'process':out('shell','pidof',PACKAGE+(':tp_'+owner if owner!='pulda' else '')).strip()})
            if state=='PASS':
                switch('문제 풀이','return-'+owner)
                ret,actual=get_dest('returned-'+owner,'com.mathpresso.','host')
                row['return']=ret
                if ret!='PASS':start_host()
            else:start_host()
        except Exception as exc:
            row.update({'result':'FAIL','error':repr(exc)})
            print('SWITCH_FAIL',owner,repr(exc),flush=True)
            try:start_host()
            except Exception as e:row['recovery_error']=repr(e)
        finally:
            results.append(row)
            (E/'real-navigation.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
            print('REAL_RESULT',json.dumps(row,ensure_ascii=False),flush=True)
    assert all(r['result']=='PASS' and r.get('return')=='PASS' for r in results),results
    print('ACTUAL_FIVE_SWITCH_PASS',flush=True)
finally:
    report_logs()
    (E/'real-runtime-log.txt').write_text(out('logcat','-d','-s','TP_REAL:I','FIVE_STUDY_MENU:I','*:S'))
