"""Install only the newly built APK in the restored ephemeral test AVD."""
import subprocess,pathlib,time,xml.etree.ElementTree as ET,re,hashlib,json
E=pathlib.Path('five-evidence');E.mkdir(exist_ok=True)
APK=pathlib.Path('five-work/TestPanda_Five_Study_Tools.apk')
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
snapshots=out('emu','avd','snapshot','list')
(E/'restored-snapshot.txt').write_text(snapshots);assert 'testpanda_reuse' in snapshots
old=out('shell','pm','path',PACKAGE)
assert 'package:' in old,'Expected saved Qanda installation'
run('uninstall',PACKAGE,timeout=90,check=True)
r=run('install','--no-incremental','--no-streaming','--abi','arm64-v8a',APK,timeout=180)
install=(r.stdout+r.stderr).decode(errors='replace');(E/'install.txt').write_text(install)
print('INSTALL',install,flush=True);assert r.returncode==0 and 'Success' in install
run('logcat','-b','all','-c')
results=[]
def wait_dest(label,fragment):
    for i in range(15):
        top,nodes=capture(f'{label}-{i:02}')
        if fragment in top and node(nodes,'학습 도구') is not None:return top,nodes
        time.sleep(3)
    raise RuntimeError('Destination not verified: '+label)
def action(label,expected):
    top,nodes=capture('before-'+label)
    n=node(nodes,label);assert n is not None,label
    click(n);time.sleep(1)
    _,nodes=capture('after-'+label)
    actual=' '.join(n.get('text','') for n in nodes)
    assert expected in actual,(label,expected,actual)
try:
    launch=out('shell','am','start','-W','-n',PACKAGE+'/com.mathpresso.splash.presentation.SplashActivity',timeout=90)
    print('LAUNCH',launch,flush=True)
    get_gate('host')
    initial=out('shell','pidof',PACKAGE).strip();assert initial
    for label,fragment,cmd,expect in [
        ('학습 계획','com.filledu.pulda2.MainActivity',None,None),
        ('수식 풀이','StudyToolsActivity$Math','방정식 계산','x₁ = 3'),
        ('기하 풀이','StudyToolsActivity$Geometry','삼각형 계산','빗변 = 5'),
        ('영어 어휘','StudyToolsActivity$Vocab','뜻 확인','도출하다'),
        ('문제 풀이','com.mathpresso.',None,None)]:
        switch(label,'to-'+label)
        top,nodes=wait_dest('destination-'+label,fragment)
        if cmd:action(cmd,expect)
        if label=='문제 풀이':assert 'StudyToolsActivity' not in top and 'com.filledu.pulda2' not in top
        assert out('shell','pidof',PACKAGE).strip()==initial
        results.append({'destination':label,'top':top,'functional_check':cmd,'pid':initial})
        (E/'navigation.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
    print('FIVE_DESTINATION_SWITCH_PASS',initial,flush=True)
finally:report_logs()
