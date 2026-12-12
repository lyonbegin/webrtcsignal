"""Run original, re-signed control and DEX trace on the same cached AVD.
No account credentials or license bypass. Capture external runtime evidence.
"""
import json,pathlib,subprocess,time,threading,re
E=pathlib.Path('epop-evidence');W=pathlib.Path('epop-work');P='kr.epopsoft.word'
def adb(*a,timeout=60):
    r=subprocess.run(['adb',*map(str,a)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=timeout)
    return r.returncode,r.stdout.decode(errors='replace')
def save(name,*a,timeout=60):
    c,s=adb(*a,timeout=timeout);(E/(name+'.txt')).write_text(s);return c,s
for key in ['ro.build.version.sdk','ro.build.version.release','ro.product.cpu.abilist','ro.dalvik.vm.native.bridge','ro.build.fingerprint','ro.product.cpu.abi']:
    save(key,'shell','getprop',key)
_,sdk=save('verified-sdk','shell','getprop','ro.build.version.sdk')
_,abi=save('verified-abi','shell','getprop','ro.product.cpu.abilist')
_,bridge=save('verified-native-bridge','shell','getprop','ro.dalvik.vm.native.bridge')
print('VERIFIED_PLATFORM',sdk.strip(),abi.strip(),bridge.strip(),flush=True)
assert sdk.strip()=='30',sdk
assert 'arm64-v8a' in abi, 'System image does not offer ARM64 translation: '+abi
_,ss=save('snapshot','emu','avd','snapshot','list')
if 'epop_api30_clean' not in ss:
    adb('uninstall',P)
    save('save-clean-snapshot','emu','avd','snapshot','save','epop_api30_clean',timeout=120)
results=[]
for variant in ['traced']:
    adb('shell','am','force-stop',P)
    adb('uninstall',P)
    save('pagesize','shell','getconf','PAGE_SIZE')
    save('cpuinfo','shell','cat','/proc/cpuinfo')
    adb('logcat','-b','all','-c')
    with (E/(variant+'-live-logcat.txt')).open('wb') as log:
        live=subprocess.Popen(['adb','logcat','-b','all','-v','threadtime'],stdout=log,stderr=subprocess.STDOUT)
        row={'variant':variant}; stop=threading.Event(); watcher=None
        try:
            paths=sorted((W/variant).glob('*.apk'))
            if len(paths)!=4:row['error']='variant build incomplete';continue
            c,s=save(variant+'-install','install-multiple','--no-incremental','--abi','arm64-v8a',*paths,timeout=240)
            row['install']=s.strip();print(variant,'INSTALL',s.strip(),flush=True)
            if c or 'Success' not in s:continue
            save(variant+'-package','shell','dumpsys','package',P)
            _,resolved=save(variant+'-launcher','shell','cmd','package','resolve-activity','--brief',P)
            activity=next((line.strip() for line in reversed(resolved.splitlines()) if line.strip().startswith(P+'/')),None)
            if activity is None:row['launch']='no launcher';continue
            def watch():
                with (E/'process-timeline.jsonl').open('w') as f:
                    while not stop.is_set():
                        now=time.monotonic_ns()
                        try: _,p=adb('shell','pidof',P,timeout=5)
                        except Exception as ex:p=repr(ex)
                        f.write(json.dumps({'host_monotonic_ns':now,'pid':p.strip()})+'\n');f.flush()
                        stop.wait(.20)
            watcher=threading.Thread(target=watch,daemon=True);watcher.start()
            _,launch=save(variant+'-launch','shell','am','start','-W','-n',activity,timeout=90);row['launch']=launch.strip()
            for i in range(4):
                time.sleep(8)
                _,state=save(variant+'-activity-'+str(i),'shell','dumpsys','activity','activities')
                _,pid=save(variant+'-pid-'+str(i),'shell','pidof',P)
                row['top']=next((l.strip() for l in state.splitlines() if 'topResumedActivity=' in l or 'mResumedActivity:' in l),'')
                row['pid']=pid.strip();print(variant,'SAMPLE',i,row['top'],row['pid'],flush=True)
            with (E/(variant+'-screen.png')).open('wb') as f:subprocess.run(['adb','exec-out','screencap','-p'],stdout=f)
            save(variant+'-crash','logcat','-d','-b','crash')
            save(variant+'-exit-info','shell','dumpsys','activity','exit-info',P)
            save(variant+'-trace','logcat','-d','-s','EPOP_TRACE:I','nativeloader:V','*:S')
        except Exception as e:row['error']=repr(e)
        finally:
            stop.set()
            if watcher:watcher.join(timeout=8)
            live.terminate();live.wait(timeout=10)
            raw=(E/(variant+'-live-logcat.txt')).read_text(errors='replace')
            lines=[line for line in raw.splitlines() if re.search(r'EPOP_TRACE|ndk_translation|nativeloader|Fatal signal|F DEBUG|start proc|am_proc_start|am_proc_died|am_crash',line,re.I)]
            (E/'startup-diagnostic-timeline.txt').write_text('\n'.join(lines))
            row['java_trace_events']=sum('EPOP_TRACE' in l for l in lines)
            row['native_fatal_signal']=any('Fatal signal' in l for l in lines)
            results.append(row);(E/'standalone-results.json').write_text(json.dumps(results,indent=2))
            print('STANDALONE_RESULT',json.dumps(row),flush=True)
adb('uninstall',P)
print('STANDALONE_DIAGNOSTIC_COMPLETE',flush=True)
