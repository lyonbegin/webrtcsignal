#!/usr/bin/env bash
set -euo pipefail
umask 077
mkdir -p work/decoded work/classes work/helper-dex
scripts=android/readflow
sdk="$(find "$ANDROID_HOME/build-tools" -mindepth 1 -maxdepth 1 -type d | sort -V | tail -1)"
android_jar="$(find "$ANDROID_HOME/platforms" -maxdepth 2 -name android.jar | sort -V | tail -1)"
test -f "$android_jar"
APP_ID=jokbo APP_PACKAGE=com.eduzone.eduzoneviewer APP_VERSION='4.3.11(2)' \
APP_SHA256=d45ba34990d4f4eaaad126371023bba74be0ca120b4b26e78af2c4a8fa2ba3a5 \
GITHUB_REPOSITORY=lyonbegin/hitel-room python3 upstream/scripts/zocbo_original_dex/download_verified_xapk.py work/source
echo 'd45ba34990d4f4eaaad126371023bba74be0ca120b4b26e78af2c4a8fa2ba3a5  work/source/jokbo.xapk' | sha256sum -c -
curl -fLsS --retry 2 --max-time 100 -o work/APKEditor.jar https://github.com/REAndroid/APKEditor/releases/download/V1.4.9/APKEditor-1.4.9.jar
java -jar work/APKEditor.jar m -i work/source/jokbo.xapk -o work/universal.apk
unzip -p work/universal.apk classes.dex > work/original.dex
java -cp '/usr/share/java/*' org.jf.baksmali.Main disassemble --api 23 -o work/decoded/smali work/original.dex
python3 "$scripts/patch_observers.py" work/decoded
python3 "$scripts/patch_workers.py" work/decoded
for dex_number in 2 3; do
    unzip -p work/universal.apk "classes${dex_number}.dex" > "work/original${dex_number}.dex"
    java -cp '/usr/share/java/*' org.jf.baksmali.Main disassemble --api 23 -o "work/reflection/smali${dex_number}" "work/original${dex_number}.dex"
done
python3 "$scripts/qa/verify_dex_contract.py"
java -cp '/usr/share/java/*' org.jf.smali.Main assemble --api 23 -o work/observed.dex work/decoded/smali
javac -source 8 -target 8 -Xlint:-options -cp "$android_jar" -d work/classes "$scripts"/src/*.java
"$sdk/d8" --min-api 23 --lib "$android_jar" --output work/helper-dex $(find work/classes -name '*.class')
python3 "$scripts/package_readflow.py"
"$sdk/zipalign" -P 16 -f 4 work/unsigned.apk work/aligned.apk

