"""Run only the diagnostic build on the cached API 30 AVD.
No account credentials or license bypass. Capture external runtime evidence.
"""
import json,pathlib,subprocess,time,threading,re
E=pathlib.Path('epop-evidence');W=pathlib.Path('epop-work');P='kr.epopsoft.word'
def adb(*a,timeout=60):
    r=subprocess.run(['adb',*map(str,a)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=timeout)
    return r.returncode,r.stdout.decode(errors='replace')
def save(name,*a,timeout=60):
    c,s=adb(*a,timeout=timeout);(E/(name+'.txt')).write_text(s);return c,s
def snapshot(stage,paths):
    import hashlib
    state={'stage':stage,'utc_ms':time.time_ns()//1000000}
    try:
        def digest(f):
            with f.open('rb') as src:
                h=hashlib.sha256()
                for block in iter(lambda:src.read(1048576),b''):h.update(block)
                return h.hexdigest()
        state['built']={f.name:digest(f) for f in paths}
        state['certificates']={f.name:re.search(r'^Signer #1 certificate SHA-256 digest: ([a-f0-9]{64})',(E/('trace-'+f.stem+'-verify.log')).read_text(),re.M)[1] for f in paths}
        state['same_signer']=len(set(state['certificates'].values()))==1
        if stage!='before-install':
            code,listing=adb('shell','pm','path',P)
            if code:raise ValueError('pm path failed')
            installed={}
            for line in listing.splitlines():
                if not line.startswith('package:'):continue
                file=line[8:].strip()
                if not re.fullmatch(r'/data/app/[a-zA-Z0-9_./=+~-]+\.apk',file):raise ValueError('unexpected path')
                c,out=adb('shell','sha256sum',file)
                if c or not re.match(r'^[a-f0-9]{64}\s',out):raise ValueError('cannot read installed APK')
                installed[file.split('/')[-1]]=out.split()[0]
            state['installed']=installed
            state['same_bytes']=len(installed)==4 and sorted(installed.values())==sorted(state['built'].values())
    except Exception as exc:state['error']=str(exc)
    (E/('identity-'+stage+'.json')).write_text(json.dumps(state,indent=2))

def crash_frames(crash, report):
    # Match the current crash, never persist raw DropBox contents.
    head=r'pid:\s*(\d+),\s*tid:\s*(\d+),[^\n]*>>> '+re.escape(P)+r' <<<'
    signal=r'signal (\d+) \([^)]*\), code (\d+) \([^)]*\), fault addr (0x[\da-fA-F]+)'
    stamp=r'Timestamp:\s*(\d{4}-\d+-\d+ \d+:\d+:\d+)'
    def identity(s):
        fields=[re.search(k,s) for k in (head,signal,stamp)]
        if all(fields):return [list(m.groups()) for m in fields]
    key=identity(crash)
    if not key:return {'status':'no crash identity'}
    for block in reversed(re.split(r'(?m)^\*\*\* \*\*\* \*\*\*|^={8,}\s*$',report)):
        if identity(block)!=key:continue
        frames=[]
        for line in block.splitlines():
            match=re.search(r'#(\d+) pc\s+([a-fA-F0-9]+)\s+(.+)',line)
            if match:
                frames.append({'index':match[1],'pc':match[2],'module':match[3].split('/')[-1][:240]})
        if frames:
            addr=int(key[1][2],16)
            regions=[]
            for m in re.finditer(r"(?m)^[ \t\-–>]*([0-9a-f']{8,20})-([0-9a-f']{8,20})\s+([r-][w-][x-])[ps]?\s+([^\n]*)",block):
                lo,hi=[int(t.replace("'",""),16) for t in m.groups()[:2]]
                if lo<=addr<=hi:
                    label=re.search(r'[\w.-]+\.(?:so|apk|dex|art|oat)\b',m[4])
                    regions.append({'permissions':m[3],'file':label[0] if label else 'unresolved'})
            return {'status':'matched','identity':key,'frames':frames,'fault_regions':regions,'map_present':'memory map' in block}
    return {'status':'no matching frames','identity':key}

def collect_crash(crash):
    result=crash_frames(crash,'')
    if 'identity' in result:
        try:
            code,raw=adb('shell','dumpsys','dropbox','--print','SYSTEM_TOMBSTONE',timeout=25)
            if not code:result=crash_frames(crash,raw)
            else:result['status']='dropbox unavailable'
        except Exception as exc:result['status']=type(exc).__name__
    if 'identity' in result and 'frames' not in result:
        result['logcat_fallback']=crash_frames(crash,crash).get('frames',[])
    (E/'crash-frames.json').write_text(json.dumps(result,indent=2))

def symbolize_prior_guest_frame():
    # Android 16 guest PC from run 49012688471. Never apply it to host PCs.
    import hashlib
    so=W/'libpairipcore.so'
    result={'source_run':49012688471,'guest_pc':'0x74bd4'}
    try:
        result['sha256']=hashlib.sha256(so.read_bytes()).hexdigest()
        if result['sha256']!='c16c560b391493fb2159af0d45760b9b63dac932a1d3463cf0fd9e79869ea118':
            raise ValueError('different binary')
        def tool(*args):
            return subprocess.check_output([*args,str(so)],text=True,timeout=15)
        hdr=tool('readelf','-SW')
        result['symbol_sections']=re.findall(r'\]\s+(\.(?:symtab|dynsym|debug\w*|zdebug\w*|gnu_debug\w*|gnu_debugdata))\s',hdr)
        result['build_id']=re.findall('Build ID: (\\w+)',tool('readelf','-n'))
        pc=int(result['guest_pc'],16)
        result['covering_functions']=[]
        for line in tool('readelf','-Ws').splitlines():
            f=line.split()
            if len(f)>=8 and f[3]=='FUNC' and f[6]!='UND' and int(f[1],16)<=pc<int(f[1],16)+int(f[2],0):
                result['covering_functions'].append(f[7])
        result['addr2line']=subprocess.run(['addr2line','-Cfie',str(so),hex(pc)],capture_output=True,text=True,timeout=15).stdout.strip()
    except Exception as exc:result['error']=str(exc)
    (E/'guest-symbols.json').write_text(json.dumps(result,indent=2))
    print('GUEST_SYMBOLS',result,flush=True)
symbolize_prior_guest_frame()

for key in ['ro.build.version.sdk','ro.build.version.release','ro.product.cpu.abilist','ro.dalvik.vm.native.bridge','ro.build.fingerprint','ro.product.cpu.abi']:
    save(key,'shell','getprop',key)
_,sdk=save('verified-sdk','shell','getprop','ro.build.version.sdk')
_,abi=save('verified-abi','shell','getprop','ro.product.cpu.abilist')
_,bridge=save('verified-native-bridge','shell','getprop','ro.dalvik.vm.native.bridge')
print('VERIFIED_PLATFORM',sdk.strip(),abi.strip(),bridge.strip(),flush=True)
assert sdk.strip()=='30',sdk
assert 'arm64-v8a' in abi, 'System image does not offer ARM64 translation: '+abi
_,ss=save('snapshot','emu','avd','snapshot','list')
print('SNAPSHOT_LIST',ss,flush=True)
save('guest-uptime','shell','cat','/proc/uptime')
save('guest-boot-id','shell','cat','/proc/sys/kernel/random/boot_id')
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
            snapshot('before-install',paths)
            c,s=save(variant+'-install','install-multiple','--no-incremental','--abi','arm64-v8a',*paths,timeout=240)
            row['install']=s.strip();print(variant,'INSTALL',s.strip(),flush=True)
            if c or 'Success' not in s:continue
            snapshot('before-launch',paths)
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
                        stop.wait(max(0, .20-(time.monotonic_ns()-now)/1e9))
            watcher=threading.Thread(target=watch,daemon=True);watcher.start()
            _,launch=save(variant+'-launch','shell','am','start','-W','-n',activity,timeout=90);row['launch']=launch.strip()
            for i in range(4):
                time.sleep(8)
                _,state=save(variant+'-activity-'+str(i),'shell','dumpsys','activity','activities')
                _,pid=save(variant+'-pid-'+str(i),'shell','pidof',P)
                row['top']=next((l.strip() for l in state.splitlines() if 'topResumedActivity=' in l or 'mResumedActivity:' in l),'')
                row['pid']=pid.strip();print(variant,'SAMPLE',i,row['top'],row['pid'],flush=True)
            with (E/(variant+'-screen.png')).open('wb') as f:subprocess.run(['adb','exec-out','screencap','-p'],stdout=f)
            _,crash=save(variant+'-crash','logcat','-d','-b','crash')
            collect_crash(crash)
            snapshot('after-launch',paths)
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
