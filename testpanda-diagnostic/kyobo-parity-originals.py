#!/usr/bin/env python3
"""Original APK UI startup verification using the proven Kyobo launcher and permissions workflow."""
import pathlib,subprocess,time,re,xml.etree.ElementTree as ET,sys
p=pathlib.Path('evidence');p.mkdir(exist_ok=True)
def adb(*a,timeout=20):
    try:
        r=subprocess.run(['adb',*a],capture_output=True,timeout=timeout)
        return r.returncode,r.stdout,r.stderr
    except subprocess.TimeoutExpired:
        return 124,b'',b'ADB_TIMEOUT'
def out(*a,timeout=20):
    return adb(*a,timeout=timeout)[1].decode(errors='replace')
def scrub(s):
    return re.sub(r'(token|password|authorization|api[_-]?key)([=: ]+)[^ ,;]+',r'\1\2[REDACTED]',s,flags=re.I)
def snap(d,i):
    state=out('shell','dumpsys','activity','activities')
    top=next((l.strip() for l in state.splitlines() if 'topResumedActivity=' in l or 'mResumedActivity:' in l),'')
    _,png,_=adb('exec-out','screencap','-p',timeout=8)
    if png.startswith(b'\x89PNG'): (d/f'{i:02}-screen.png').write_bytes(png)
    path=f'/data/local/tmp/testpanda-{i}.xml'
    adb('shell','rm','-f',path)
    adb('shell','uiautomator','dump',path,timeout=8)
    xml=out('shell','cat',path,timeout=5)
    try: nodes=list(ET.fromstring(xml).iter('node'))
    except ET.ParseError: nodes=[]
    (d/f'{i:02}-ui.xml').write_text(scrub(xml))
    entries=[(n.get('package'),n.get('resource-id'),n.get('text'),n.get('content-desc')) for n in nodes if n.get('text') or n.get('content-desc')]
    print('SCREEN',d.name,i,top,scrub(str(entries))[:4500],flush=True)
    return top,nodes
def click(n):
    b=list(map(int,re.findall(r'\d+',n.get('bounds',''))))
    if len(b)==4 and b[2]>b[0] and b[3]>b[1]:
        adb('shell','input','tap',str((b[0]+b[2])//2),str((b[1]+b[3])//2))
        return True
    return False
def original(label,pkg,folder,names):
    d=p/label;d.mkdir(exist_ok=True)
    adb('uninstall',pkg);adb('logcat','-b','all','-c')
    rc,stdout,stderr=adb('install-multiple','--no-incremental',*[f'private-inputs/{folder}/{n}' for n in names],timeout=180)
    print(label,'INSTALL',rc,stdout.decode(),stderr.decode(),flush=True)
    (d/'install.txt').write_bytes(stdout+stderr)
    if rc or b'Success' not in stdout: return
    paths=out('shell','pm','path',pkg);print(paths,flush=True)
    (d/'paths.txt').write_text(paths)
    q=out('shell','cmd','package','query-activities','--brief','-a','android.intent.action.MAIN','-c','android.intent.category.LAUNCHER','-p',pkg)
    print(label,'LAUNCHERS',q,flush=True)
    print(label,'MONKEY',out('shell','monkey','-p',pkg,'-c','android.intent.category.LAUNCHER','1',timeout=25),flush=True)
    time.sleep(4)
    last_good=0; good=0
    for i in range(16):
        top,nodes=snap(d,i)
        pid=out('shell','pidof',pkg).strip()
        print(label,'PID',pid,flush=True)
        # The same UI-based runtime permission handling as the Kyobo test.
        perm=next((n for n in nodes if n.get('package') in ('com.google.android.permissioncontroller','com.android.permissioncontroller') and n.get('resource-id','').endswith((':id/permission_allow_button',':id/permission_allow_foreground_only_button'))),None)
        if perm is not None:
            print(label,'SYSTEM_PERMISSION_PROMPT_HANDLED',flush=True);click(perm);time.sleep(3);continue
        visible=any(n.get('package')==pkg and (n.get('text') or n.get('content-desc')) for n in nodes)
        if pkg+'/' in top and pid:
            good+=1;last_good=i
            print(label,'APP_FOREGROUND',i,'UI_TEXT',visible,flush=True)
        crash=out('logcat','-d','-b','crash')
        if pkg in crash and ('Fatal signal' in crash or 'FATAL EXCEPTION' in crash or 'signal ' in crash):
            print(label,'APP_CRASH',scrub(crash)[:12000],flush=True);break
        time.sleep(4)
    (d/'crash.txt').write_text(scrub(out('logcat','-d','-b','crash')))
    events=out('logcat','-d','-b','events','-v','threadtime')
    events='\n'.join(l for l in events.splitlines() if pkg in l)
    (d/'events.txt').write_text(scrub(events));print(label,'EVENTS',scrub(events)[-14000:],flush=True)
    logs=out('logcat','-d','-b','all','-v','threadtime')
    selected='\n'.join(l for l in logs.splitlines() if pkg in l or any(x in l for x in ('SoLoader','ndk_translation','Fatal signal','AndroidRuntime','UnsatisfiedLinkError','FATAL EXCEPTION')))
    (d/'runtime.txt').write_text(scrub(selected))
    print(label,'RUNTIME',scrub(selected)[-18000:],flush=True)
    exitinfo=out('shell','dumpsys','activity','exit-info',pkg)
    (d/'exit-info.txt').write_text(scrub(exitinfo))
    print(label,'EXIT',scrub(exitinfo),flush=True)
    result='FOREGROUND_FINAL_SAMPLE' if last_good==15 and good>=2 else 'STARTUP_NOT_VERIFIED'
    print(label,result,flush=True);(d/'result.txt').write_text(result)
    adb('uninstall',pkg)
print('API',out('shell','getprop','ro.build.version.sdk'),'ABI',out('shell','getprop','ro.product.cpu.abilist'),'BRIDGE',out('shell','getprop','ro.dalvik.vm.native.bridge'),flush=True)
print('FINGERPRINT',out('shell','getprop','ro.build.fingerprint'),flush=True)
print('GMS',next((l for l in out('shell','dumpsys','package','com.google.android.gms').splitlines() if 'versionCode=' in l),''),flush=True)
adb('shell','input','keyevent','82')
original('QANDA','com.mathpresso.qanda','qanda',['base.apk','split_config.arm64_v8a.apk','split_config.xxhdpi.apk'])
original('PULDA','com.filledu.pulda2','pulda',['base.apk','split_config.arm64_v8a.apk','split_config.ko.apk','split_config.xxhdpi.apk'])
