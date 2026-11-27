# Scribd 16.24 local PDF test

Input: user-supplied `Scribd_+300M++documents_16.24_APKPure.xapk`.
SHA-256: `44069da1f308bdaa00edee7b031a1a8408dac02c281b36fe9d17e05ef4874909`.
Package: `com.scribd.app.reader0.docs`; version: `16.24` / `6351801`; min SDK 32; target SDK 36; arm64-v8a.

The patch preserves the original viewer, login and network flows. Three existing classes in classes5.dex receive additive hooks:

- `ScribdApp.onCreate`: register the local-open / copy-log controls.
- `PDFViewFragment.N0`: record the already selected file or original DataProvider.
- `bzc.onDocumentLoaded`: start a separate copy after the viewer reports successful loading.

The encrypted branch creates an independent instance of the original DataProvider to avoid sharing its mutable read buffer and file pointer with rendering. Provider credentials remain in memory only and are never included in logs or files. The original provider implementation and authentication decisions are unchanged. A complete PDF is published through MediaStore to `Download/Scribd-Local`. Incomplete writes are removed. Local open uses Android's ACTION_OPEN_DOCUMENT and PdfRenderer; the original online viewer stays unchanged.

Logs: floating `로그` button -> `복사`; includes source staging, save completion/failure, local opening and rendering, and uncaught Java exceptions. No network headers, cookies or credentials are logged.

Build: Android SDK 35 platform/build tools, OpenJDK 17, baksmali/smali 3.0.10, APKEditor 1.4.9, ManifestEditor source commit `24ad7ef3bc13ceed6a51bf7402efc4d723044fa1`. Decode only classes5.dex, run `patch.py`, assemble it, compile the two helper classes to classes9.dex with d8 min-api32, run `build/LocalManifest.java` on the merged manifest, and run `package.py WORK_DIRECTORY`. Zipalign with `-P 16`, then sign. Other seven original DEX files are byte-identical to the input.

Signing: independent persistent test certificate, alias `scribd-local`, PKCS12. The signing file is kept separately in the user's private files, not committed. The store/key password for this development-only key is `android`. This cannot update an official Scribd-signed installation. Do not uninstall existing installations or discard app data automatically.

Validation: Java compilation, DEX assembly, manifest/package metadata, signature and ZIP alignment only. No emulator or authenticated physical-device test was run, as requested. Device behavior requires the user's test logs.

## Android 10 installation test variant (build 2)

Device installation returned INSTALL_FAILED_OLDER_SDK (device API 29, original minimum API 32). The Android10 variant changes only minSdkVersion to 29, recompiles the added helper DEX with d8 --min-api 29, and includes device SDK in the startup log. Invoke LocalManifest with a third argument of 29; its default remains 32. Target SDK, package/version and original code remain unchanged. Sign with the same persistent test key.

The 129 direct Android member references in the compiled helper were compared against the SDK API history; none require API >29. This is not a full compatibility certification for the original Scribd code or native libraries. APK minimum SDK 29, ZIP alignment and signature were checked. Original app startup and viewing on Android 10 remain untested; obtain device logcat if it crashes.

## Android 10 startup fix (revision 3)

The provided crash log at 06:26 reports ClassNotFoundException for com.scribd.app.ScribdApp while instantiating the application. APK inspection found classes5.dex assembled as DEX 040; the original is DEX 037 and Android 10 accepts at most DEX 039. ScribdApp is defined in classes5.dex. The previous API29 variant incorrectly reused that DEX 040 file.

Reassemble the existing patched smali with an explicit API level:

```sh
java -jar smali.jar assemble --api 29 --jobs 4 -o WORK/classes5.dex PATCHED_SMALI_DIRECTORY
```

Reuse the API29 variant's manifest and helper DEX. Repackage, align and sign with the same test key. package.py now rejects any DEX version outside 035/037/038/039 so this packaging failure cannot silently recur. This change does not modify original login/viewer behavior. No physical-device execution was performed. The older vxb RecyclerView exception at 23:29 is a separate earlier log entry and is not the current startup failure.

## Diagnostic 4: PDF HTTP 400

Device log confirms documents/access_token returned 200, then documents/download returned 400 three times (06:31:04.398, 06:31:06.005, 06:31:54.990), followed by PdfDownloadWorker FAILURE. The response body is missing from that log; the cause of rejection remains unconfirmed.

After patch.py, apply patch_diagnostics.py to the patched smali. The added RealCall response hook observes only api.scribd.com/api/v2/documents/download. It records status and selected JSON error fields from peekBody(8192), leaving the original response readable. Headers, request bodies, successful response bodies and authentication tokens are not logged. Message text is bounded and redacted. A short failure toast directs the user to the existing copy-log button. This is a diagnostic build, not a claimed HTTP 400 fix. Assemble API29, compile helpers with d8 min-api29 and sign with the persistent key.
