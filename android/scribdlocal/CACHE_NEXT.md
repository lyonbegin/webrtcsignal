# Scribd 16.24 SDK32 cache completion / next document fix

The previous queue advanced its saved cursor on Reader loading and depended on
`reader.finish()` causing a non-reader `onResumed()` event. The cache completion
and queue were not connected. This build adds `LocalPdfs.onCacheCompleted(id)`
after `PdfDownloadWorker.y()` creates its normal success result. The original
worker completes `C()` / `D()` and closes the content stream before this point.
Coroutine suspension and failure returns are unchanged.

The queue validates the original file returned by `vd6.r(id, context)` (the same
lookup used by `PDFViewFragment.N0`). It checks content presence/length and the
original metadata's filesize when supplied. Reader readiness and cache validation
may arrive in either order. Both are required before committing the next cursor.
Already-cached documents use the same check after the original Reader loads.
The notification is independent of the PDF export's source map and SAVE_OK.

The next public `/read/{id}` request is launched directly from the foreground
activity before closing the completed Reader. This removes the old 15-second
non-reader lifecycle dependency. If the app is backgrounded, it waits for the
app to return. Pause, stop, duplicate callbacks, late asynchronous checks and
restart position are guarded. Existing list import and automatic run behavior
are retained.

Baseline: SDK32 USBTest APK SHA256
`d644e8b7cedbb42c2195e259d01dec5973e8f87635b73e0aa0c890f265e7f08a`.
Only classes5.dex (one additive worker hook) and classes9.dex (helper code) change.
The original login, reader, network, cache writing, PDF export function, manifest,
resources, and remaining DEX entries are preserved from that baseline.

Validation: 21 JVM cache/event assertions, Java compilation, DEX assembly,
preserved-entry comparison, APK signature and alignment checks, release download
byte comparison. No authenticated physical-device test was performed.

Signing: original Local PDF / USBTest development certificate, SHA256
`7d54a212c5690886c2986af521f777abb06e0f3b9ac6307e3bf70456bd3b6dd1`.
It differs from the preceding OfflineReader certificate `c95e20...`.
Changing the signing key was explicitly approved. Existing app data is not
automatically removed. A differently signed installation cannot be overwritten.
