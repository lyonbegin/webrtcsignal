#!/usr/bin/env python3
import subprocess, time, pathlib, re, xml.etree.ElementTree as ET
e=pathlib.Path('evidence'); e.mkdir(exist_ok=True)
Q='com.mathpresso.qanda'; P='com.filledu.pulda2'; S='kr.testpanda.switcher'
def adb(*args,timeout=40):
 r=subprocess.run(['adb',*args],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=timeout)
 return r.stdout.decode(errors='replace')
def install(folder):
 files=sorted(str(x) for x in pathlib.Path(folder).glob('*.apk'))
 assert files
 s=adb('install-multiple','--no-incremental',*files,timeout=180);print('INSTALL',folder,s,flush=True);assert 'Success' in s
def state():
 return adb('shell','dumpsys','activity','activities')
def pid(pkg):return adb('shell','pidof',pkg).strip()
def top():
 return next((x.strip() for x in state().splitlines() if 'topResumedActivity=' in x),'')
def nodes():
 adb('shell','uiautomator','dump','/data/local/tmp/tp-switch.xml',timeout=15)
 xml=adb('shell','cat','/data/local/tmp/tp-switch.xml')
 try:return list(ET.fromstring(xml).iter('node'))
 except ET.ParseError:return []
def click(n):
 a=list(map(int,re.findall(r'\d+',n.get('bounds',''))));assert len(a)==4
 adb('shell','input','tap',str((a[0]+a[2])//2),str((a[1]+a[3])//2))
def named(name):
 for n in nodes():
  if n.get('text')==name or n.get('content-desc')==name:
   click(n);return True
 return False
def snap(name):
 (e/(name+'.txt')).write_text(state())
 with (e/(name+'.png')).open('wb') as f:subprocess.run(['adb','exec-out','screencap','-p'],stdout=f,timeout=10)
def wait_ui(pkg, label):
 for _ in range(24):
  t=top();print(label,t,'PID',pid(pkg),flush=True)
  ns=nodes()
  if 'permissioncontroller/' in t:
   for n in ns:
    if (n.get('resource-id') or '').endswith((':id/permission_allow_button',':id/permission_allow_foreground_only_button')):
     click(n);break
  elif pkg+'/' in t and pid(pkg) and any(n.get('package')==pkg and (n.get('text') or n.get('content-desc')) for n in ns):
   snap(label);return pid(pkg)
  time.sleep(2)
 raise RuntimeError('UI readiness not verified '+label)
def overlay(name,index,count):
 if named(name):return
 # Non-focusable overlays may be absent from the active-window accessibility dump.
 size=adb('shell','wm','size'); w,h=map(int,re.findall(r'(\d+)x(\d+)',size)[-1])
 density=float(re.findall(r'\d+',adb('shell','wm','density'))[-1])/160
 y=int(h/2+(index-(count-1)/2)*48*density)
 adb('shell','input','tap',str(w-int(60*density)),str(y))
 print('OVERLAY_TAP',name,w-int(60*density),y,flush=True)
def main():
 install('patched-inputs/qanda');install('private-inputs/pulda')
 s=adb('install','--no-incremental','output/TestPanda_Switcher.apk',timeout=180);print(s,flush=True);assert 'Success' in s
 adb('shell','appops','set',S,'SYSTEM_ALERT_WINDOW','allow')
 adb('logcat','-c')
 adb('shell','am','start','-n',S+'/.MainActivity');time.sleep(2)
 assert named('두 앱 준비 시작'),'Start button missing'
 q=wait_ui(Q,'01-qanda-prepared')
 overlay('콴다 준비 확인',0,2)
 p=wait_ui(P,'02-pulda-prepared')
 overlay('풀다 준비 확인',0,2);time.sleep(1)
 logs=adb('logcat','-d','-s','TP_DUAL_INIT:I')
 print(logs,flush=True);assert 'BOTH_READY_SWITCH_ENABLED' in logs
 assert pid(Q)==q and pid(P)==p,'Both app processes must be alive before switching'
 for name,pkg,index in [('콴다 전환',Q,0),('풀다 전환',P,1),('콴다 전환',Q,0)]:
  overlay(name,index,3);wait_ui(pkg,'03-switch-'+str(time.time_ns()))
  assert pid(Q)==q and pid(P)==p,'Application process changed during switching'
 print('DUAL_READY_AND_SWITCH_PASS',q,p,flush=True)
 (e/'result.txt').write_text('DUAL_READY_AND_SWITCH_PASS')
try:main()
finally:
 (e/'controller-log.txt').write_text(adb('logcat','-d','-s','TP_DUAL_INIT:I'))
 (e/'crash.txt').write_text(adb('logcat','-d','-b','crash'))
