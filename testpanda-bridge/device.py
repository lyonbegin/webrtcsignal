#!/usr/bin/env python3
import pathlib,re,subprocess,time,xml.etree.ElementTree as ET
e=pathlib.Path('evidence');e.mkdir(exist_ok=True);pkg='kr.testpanda.bridge'
def adb(*args,timeout=30):
 r=subprocess.run(['adb',*args],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=timeout);return r.stdout.decode(errors='replace')
def top():return next((l for l in adb('shell','dumpsys','activity','activities').splitlines() if 'topResumedActivity=' in l),'')
def pid():return adb('shell','pidof',pkg).strip()
def getnodes():
 adb('shell','uiautomator','dump','/data/local/tmp/tpbridge.xml')
 try:return list(ET.fromstring(adb('shell','cat','/data/local/tmp/tpbridge.xml')).iter('node'))
 except ET.ParseError:return []
def wait(name,activity,index):
 for _ in range(15):
  t=top();nodes=getnodes()
  if activity in t and any(n.get('text')==name for n in nodes):
   print('SCREEN',index,t.strip(),'PID',pid(),flush=True)
   (e/(str(index)+'-activity.txt')).write_text(t)
   with (e/(str(index)+'-screen.png')).open('wb') as f:subprocess.run(['adb','exec-out','screencap','-p'],stdout=f,timeout=10)
   return
  time.sleep(1)
 raise RuntimeError('screen not verified: '+name+' '+top())
def tap(text):
 for n in getnodes():
  if n.get('text')==text:
   a=list(map(int,re.findall(r'\d+',n.get('bounds',''))));adb('shell','input','tap',str((a[0]+a[2])//2),str((a[1]+a[3])//2));return
 raise RuntimeError('button missing: '+text)
try:
 adb('logcat','-c')
 out=adb('install','--no-incremental','output/TestPanda_Bridge.apk',timeout=100);print(out);assert 'Success' in out
 print(adb('shell','am','start','-n',pkg+'/.HostActivity'))
 wait('수학 작업실','HostActivity',0);p=pid();assert p
 for i,(label,screen,activity) in enumerate([('연습 노트 전환','연습 노트','PracticeActivity'),('작업실 전환','수학 작업실','HostActivity'),('연습 노트 전환','연습 노트','PracticeActivity'),('작업실 전환','수학 작업실','HostActivity')],1):
  tap(label);wait(screen,activity,i);assert pid()==p
 logs=adb('logcat','-d','-s','TP_BRIDGE:I')
 print(logs)
 order=['GUEST_ATTACH_RETURN','HOST_ATTACH_RETURN','GUEST_PROVIDER_RETURN','GUEST_ONCREATE_RETURN','HOST_ONCREATE_RETURN','BOTH_APPLICATIONS_READY','HOST_ACTIVITY_CREATE','SWITCH_ACTIVITY']
 cursor=0
 for k in order:
  pos=logs.find(k,cursor);assert pos>=0,k;cursor=pos+len(k)
 for k in ['GUEST_ATTACH_RETURN','GUEST_ONCREATE_RETURN','HOST_ONCREATE_RETURN','BOTH_APPLICATIONS_READY']:assert logs.count(k)==1,k
 assert logs.count('SWITCH_ACTIVITY')==4
 crash=adb('logcat','-d','-b','crash');assert pkg not in crash
 print('SINGLE_APK_DUAL_INITIALIZATION_ROUNDTRIP_PASS PID='+p)
 (e/'result.txt').write_text('SINGLE_APK_DUAL_INITIALIZATION_ROUNDTRIP_PASS PID='+p)
finally:
 (e/'trace.txt').write_text(adb('logcat','-d','-s','TP_BRIDGE:I'))
 (e/'crash.txt').write_text(adb('logcat','-d','-b','crash'))
