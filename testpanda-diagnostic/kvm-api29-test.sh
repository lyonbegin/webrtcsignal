#!/usr/bin/env bash
set -euo pipefail
mkdir -p evidence
adb devices -l | tee evidence/devices.txt
adb shell getprop ro.build.version.sdk | tee evidence/api.txt
adb shell getprop ro.product.cpu.abilist | tee evidence/abi.txt
adb shell getprop ro.dalvik.vm.native.bridge | tee evidence/native-bridge.txt
grep -qx 30 evidence/api.txt
grep -q arm64-v8a evidence/abi.txt
grep -q libndk_translation.so evidence/native-bridge.txt
adb logcat -c
adb install --abi arm64-v8a --no-incremental probe.apk | tee evidence/probe-install.txt
grep -q Success evidence/probe-install.txt
adb shell am start -W -n kr.testpanda.envprobe/.Main | tee evidence/probe-launch.txt
for i in $(seq 1 20); do
 adb logcat -d -s TP_ARM64_PROBE:I > evidence/probe-log.txt
 if grep -q 'ARM64_JNI_PASS value=29' evidence/probe-log.txt; then break; fi
 sleep 2
done
grep -q 'ARM64_JNI_PASS value=29' evidence/probe-log.txt
adb shell dumpsys package kr.testpanda.envprobe | grep primaryCpuAbi | tee evidence/probe-package.txt
grep -q 'primaryCpuAbi=arm64-v8a' evidence/probe-package.txt
adb exec-out screencap -p > evidence/probe.png
adb uninstall kr.testpanda.envprobe
echo KVM_ARM64_JNI_ENVIRONMENT_PASS | tee evidence/environment-result.txt
if [[ ! -f private-inputs/SHA256SUMS.txt ]]; then
 echo ORIGINAL_APKS_NOT_AVAILABLE_ON_RUNNER | tee evidence/originals-result.txt
 exit 0
fi
(cd private-inputs && sha256sum -c SHA256SUMS.txt)
run_original() {
 local label="$1" pkg="$2" activity="$3"; shift 3
 mkdir -p "evidence/$label"
 adb uninstall "$pkg" >/dev/null 2>&1 || true
 adb logcat -c
 set +e
 timeout 600 adb install-multiple --abi arm64-v8a "$@" 2>&1 | tee "evidence/$label/install.txt"
 local rc=${PIPESTATUS[0]}
 set -e
 echo "$rc" > "evidence/$label/install-exit.txt"
 if [[ $rc == 124 ]]; then
  timeout 30 adb shell pm path "$pkg" > "evidence/$label/late-path.txt" || true
 fi
 if ! adb shell pm path "$pkg" | grep -q '^package:'; then
  echo "$label INSTALL_NOT_VERIFIED" | tee "evidence/$label/result.txt"; return 0
 fi
 adb shell pm path "$pkg" | tee "evidence/$label/installed-paths.txt"
 adb shell dumpsys package "$pkg" | grep -E 'primaryCpuAbi|versionName|versionCode' > "evidence/$label/package.txt" || true
 local resolved
 resolved=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$pkg" | tr -d '\r' | tail -n 1)
 echo "$label RESOLVED_LAUNCHER=$resolved" | tee "evidence/$label/launcher.txt"
 if [[ "$resolved" == "$pkg/"* ]]; then activity="$resolved"; fi
 adb shell dumpsys activity activities | grep -E "mResumedActivity|topResumedActivity|mFocusedActivity|$pkg" > "evidence/$label/before-launch.txt" || true
 adb logcat -b all -c || true
 (timeout 120 adb shell am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n "$activity"; echo "AM_START_EXIT=$?") > "evidence/$label/start.txt" 2>&1 &
 local launch_pid=$!
 local n=0
 for delay in 1 2 3 5 10 15 24; do
  sleep "$delay"; n=$((n+1))
  adb shell dumpsys activity activities | grep -E "mResumedActivity|topResumedActivity|mFocusedActivity|$pkg" > "evidence/$label/activity-$n.txt" || true
  adb shell pidof "$pkg" > "evidence/$label/pid-$n.txt" || true
  echo "$label SAMPLE $n"; grep -E "mResumedActivity|topResumedActivity|mFocusedActivity" "evidence/$label/activity-$n.txt" || true; cat "evidence/$label/pid-$n.txt"
  adb exec-out screencap -p > "evidence/$label/screen-$n.png" || true
 done
 wait "$launch_pid" || true
 cat "evidence/$label/start.txt"
 adb logcat -b crash -d -v threadtime | sed -E 's/((token|password|authorization|api[_-]?key)[=: ]+)[^ ,;]+/\1[REDACTED]/Ig' > "evidence/$label/crash-buffer.txt" || true
 adb logcat -b events -d -v threadtime | grep -F "$pkg" > "evidence/$label/activity-events.txt" || true
 adb logcat -b all -d -v threadtime | grep -E "$pkg|FATAL EXCEPTION|AndroidRuntime|ANR in|Timeout executing service|Fatal signal|SIGILL|SIGSEGV|backtrace:|#[0-9][0-9] pc|ndk_translation|avc: denied" | sed -E 's/((token|password|authorization|api[_-]?key)[=: ]+)[^ ,;]+/\1[REDACTED]/Ig' > "evidence/$label/logcat.txt" || true
 echo "$label CRASH_BUFFER"; cat "evidence/$label/crash-buffer.txt"
 echo "$label ACTIVITY_EVENTS"; cat "evidence/$label/activity-events.txt"
 adb shell dumpsys activity lastanr | grep -E "ANR|Reason:|Subject:|$pkg" > "evidence/$label/lastanr.txt" || true
 adb shell dumpsys activity exit-info "$pkg" > "evidence/$label/exit-info.txt" || true
 echo "$label RUNTIME DIAGNOSTICS"; cat "evidence/$label/package.txt" "evidence/$label/lastanr.txt" "evidence/$label/exit-info.txt"; tail -n 100 "evidence/$label/logcat.txt"
 if grep -E "mResumedActivity|topResumedActivity" "evidence/$label/activity-$n.txt" | grep -Fq "$pkg"; then
  echo "$label INSTALLED_AND_FOREGROUND_AT_FINAL_SAMPLE" | tee "evidence/$label/result.txt"
 else
  echo "$label INSTALLED_BUT_NOT_FOREGROUND_AT_FINAL_SAMPLE" | tee "evidence/$label/result.txt"
 fi
 adb uninstall "$pkg" || true
}
Q=private-inputs/qanda; P=private-inputs/pulda
run_original QANDA com.mathpresso.qanda com.mathpresso.qanda/com.mathpresso.splash.presentation.SplashActivity "$Q/base.apk" "$Q/split_config.arm64_v8a.apk" "$Q/split_config.xxhdpi.apk"
run_original PULDA com.filledu.pulda2 com.filledu.pulda2/.MainActivity "$P/base.apk" "$P/split_config.arm64_v8a.apk" "$P/split_config.ko.apk" "$P/split_config.xxhdpi.apk"
