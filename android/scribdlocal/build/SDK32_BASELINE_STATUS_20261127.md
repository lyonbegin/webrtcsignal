# Scribd SDK32 baseline — verified handoff (2026-11-27)

## Fixed baseline
- Original development source: `81d6a17599ddfad2629f4f7eddc294e7552586be`
- Do not use the SDK29 variants.
- User-supplied existing test APK (not original XAPK; not a newly rebuilt full app): `Scribd_16.24_Local_PDF_Test.apk`
- Bytes: 68378175
- SHA-256: `1a9e0893ac5cc8af7cb91bf9c2e3852157421c9a8f4207e7d41ca2b14a889d43`
- Private release: https://github.com/lyonbegin/webrtcsignal/releases/tag/scribd-sdk32-user-test-input-20261127
- All 34 temporary Git blob transfers matched their local Git object hashes; the complete binary was reassembled, independently SHA-256 verified by the Runner, and uploaded to the private release. Subsequent input validation from that release succeeded. Do not retransfer or search for XAPK again.

## Actual source compilation and local viewer test
- Workflow: `.github/workflows/scribd-sdk32-source-compile.yml`
- Commit: `3ba7348a283b92e38a196c214db9413507c8610b`
- Run: https://github.com/lyonbegin/webrtcsignal/actions/runs/45933383574 — completed success
- Observed: COMPONENT_COMPILE_SUCCESS; API 35; libndk_translation.so; adb install Success; PICKER_OPEN; LOCAL_RENDER_OK page=1 total=2; LOCAL_RENDER_OK page=2 total=2; COMPONENT_TWO_PAGE_RENDER_SUCCESS.
- This is an isolated local viewer diagnostic using a generated test PDF, not the full Scribd app or online login test.

## Active full APK tests
- https://github.com/lyonbegin/webrtcsignal/actions/runs/45934492107 — exact APK verified, private release preserved, emulator step in progress at last check.
- https://github.com/lyonbegin/webrtcsignal/actions/runs/45934668482 — input from private release verified, prelogin UI probe added in `85bbf2d9ab47979c3159f5d3e627e40b71931e7a`, emulator step in progress at last check.
- Do not claim install, login, or online PDF success before actual logs and UI evidence.
- Artifact storage quota remains exhausted. Job summaries, logs, and private release evidence are used instead.
- Existing milestone emitter works, but ChatGPT webhook receiver is not configured. Scheduled automation is enabled and updated, not instant webhook delivery.

## Next gate
Inspect actual run/job logs after completion. If APK installation or app startup fails, fix the concrete environment or ordinary app issue and rerun. If normal login form is confirmed, use an approved private credential entry route; never put credentials in logs or source. Test official authorized document display only. Do not bypass authentication, access controls or DRM, or extract protected documents.
