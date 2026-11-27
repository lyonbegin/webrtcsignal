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

## SDK32 handled download errors

Apply `patch_download_errors.py SMALI_DIRECTORY` after the existing patch or to classes5.dex from the exact SDK32 release. Recompile helpers as classes9.dex. Assemble classes5.dex with `--api 32` and compile helpers with `d8 --min-api 32`. Retain the existing manifest and signing key.

The hook enters go6.b before exception translation. It records document ID, exception type, HTTP status, failure category, parsed server code and available message getters. Messages are bounded and redacted. Diagnostic failures are caught before continuing the original handler.

This fixes missing handled-error diagnostics. The SDK32 document-opening failure still requires an observed server error code to establish its cause. The workflow checks APK identity, hook insertion, DEX reassembly, helper compilation, API-compatible DEX versions and message redaction. Authenticated document opening remains unverified.
