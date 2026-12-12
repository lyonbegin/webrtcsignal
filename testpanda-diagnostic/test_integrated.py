"""Install only the newly built APK in the restored ephemeral test AVD."""
import subprocess,pathlib,time,xml.etree.ElementTree as ET,re,hashlib,json
E=pathlib.Path('evidence');E.mkdir(exist_ok=True)
APK=pathlib.Path('integrated-work/TestPulda_Quanda_Integrated.apk')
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
        if 'com.filledu.pulda2.MainActivity' in top:return top,n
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
snapshots=out('emu','avd','snapshot','list')
(E/'restored-snapshot.txt').write_text(snapshots)
assert 'testpanda_reuse' in snapshots,'Expected saved AVD not present'
old=out('shell','pm','path',PACKAGE)
(E/'before-install.txt').write_text(old)
assert 'package:' in old,'Expected Qanda in restored environment'
# The existing test APK is differently signed. Only this disposable runner is changed.
run('uninstall',PACKAGE,timeout=90,check=True)
r=run('install','--no-incremental','--no-streaming','--abi','arm64-v8a',APK,timeout=180)
install=(r.stdout+r.stderr).decode(errors='replace');(E/'integrated-install.txt').write_text(install)
print('INTEGRATED_INSTALL',r.returncode,install,flush=True)
if r.returncode or 'Success' not in install:raise RuntimeError('Integrated APK installation failed')
installed=out('shell','pm','path',PACKAGE)
(E/'integrated-installed-path.txt').write_text(installed)
print('INSTALLED',installed,flush=True)
run('logcat','-b','all','-c')
try:
    launch=out('shell','am','start','-W','-n',PACKAGE+'/com.mathpresso.splash.presentation.SplashActivity',timeout=90)
    (E/'launch.txt').write_text(launch);print('LAUNCH',launch,flush=True)
    _,_=get_gate('host')
    initial=out('shell','pidof',PACKAGE).strip();assert initial
    switch('학습 계획','host-to-guest')
    for i in range(12):
        top,nodes=capture(f'guest-{i:02}')
        if 'com.filledu.pulda2.MainActivity' in top and node(nodes,'학습 도구') is not None:break
        time.sleep(4)
    else:raise RuntimeError('Guest not verified')
    assert out('shell','pidof',PACKAGE).strip()==initial,'Host process changed'
    switch('문제 풀이','guest-to-host')
    for i in range(12):
        top,nodes=capture(f'return-{i:02}')
        if 'com.mathpresso.' in top and 'com.filledu.pulda2' not in top and node(nodes,'학습 도구') is not None:break
        time.sleep(4)
    else:raise RuntimeError('Host return not verified')
    assert out('shell','pidof',PACKAGE).strip()==initial
    (E/'integration-result.txt').write_text('INSTALL_START_SWITCH_RETURN_PASS same_pid='+initial+'\n')
    print('INSTALL_START_SWITCH_RETURN_PASS same_pid='+initial,flush=True)
finally:report_logs()
