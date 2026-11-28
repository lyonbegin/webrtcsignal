package com.hitel.readflow;

import android.app.*;
import android.content.*;
import android.net.Uri;
import android.os.*;
import android.view.*;
import android.webkit.WebView;
import android.widget.*;
import org.json.*;
import java.io.*;
import java.lang.ref.WeakReference;
import java.util.Locale;

/** Main-thread queue handshakes; all network and file work runs on five native threads. */
public final class Workers {
    private static Workers instance;
    private final Context app;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final FiveWorkers pool = new FiveWorkers();
    private final File folder;
    // Legacy archived prefix only. New progress is keyed by exact exam ID.
    private static final int LEGACY_ARCHIVED_PREFIX = 133239;
    private final PcTransfer pc;
    private final String script;
    private final String[] states = {"대기", "대기", "대기", "대기", "대기"};
    private WeakReference<Activity> activity = new WeakReference<>(null);
    private WeakReference<TextView> panel = new WeakReference<>(null);
    private boolean enabled, handshake, recoverQueue;
    private long handshakeSerial;
    private long countSerial;
    private boolean countingFolders;
    private int resumeCount;
    private String seedEpoch = "";
    private int seedOffset;
    private boolean seedReady;
    private String[] seedIds = new String[0];
    private int succeeded, failed;
    private String queueInfo = "목록 시작을 눌러 주십시오.", lastError = "";
    private long handshakeAt;
    private Workers(Context context) throws IOException {
        app = context.getApplicationContext();
        File base = app.getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS);
        folder = new File(base == null ? app.getFilesDir() : base, "ReadFlow");
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("CREATE_DIRECTORY_FAILED");
        pc = new PcTransfer(new File(folder, "workers.jsonl"));
        try (InputStream in = app.getAssets().open("hitel_worker_queue.js"); ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] b = new byte[8192]; int n;
            while ((n = in.read(b)) != -1) out.write(b, 0, n);
            script = out.toString("UTF-8");
        }
        main.post(tick);
    }
    public static void resumed(Activity a) {
        try {
            if (instance == null) instance = new Workers(a);
            if (instance.handshake) { instance.handshake = false; instance.handshakeSerial++; instance.recoverQueue = true; }
            instance.activity = new WeakReference<>(a);
            instance.addButton(a);
            instance.screen(a, instance.enabled);
        } catch (Exception e) { android.util.Log.e("ReadFlowWorkers", OriginalApi.reason(e)); }
    }
    public static void paused(Activity a) {
        if (instance != null && instance.activity.get() == a) {
            instance.activity.clear(); instance.screen(a, false);
        }
    }
    private void screen(Activity a, boolean on) {
        if (on) a.getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        else a.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    }
    private void addButton(Activity a) {
        View content = a.findViewById(android.R.id.content);
        if (!(content instanceof FrameLayout) || content.findViewWithTag("hitel.workers") != null) return;
        Button b = new Button(a); b.setText("5 Worker"); b.setTextSize(12); b.setTag("hitel.workers");
        b.setContentDescription("시험지 5개 동시 처리");
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.START);
        lp.topMargin = Math.round(8 * a.getResources().getDisplayMetrics().density);
        ((FrameLayout) content).addView(b, lp);
        b.setOnClickListener(v -> show(a));
    }
    private void show(Activity a) {
        LinearLayout body = new LinearLayout(a); body.setOrientation(LinearLayout.VERTICAL);
        int p = Math.round(12 * a.getResources().getDisplayMetrics().density); body.setPadding(p,p,p,p);
        TextView status = new TextView(a); status.setTextSize(13); status.setTextIsSelectable(true);
        body.addView(status); panel = new WeakReference<>(status);
        Button start = new Button(a); start.setText("전체 목록 시작 / 계속"); body.addView(start);
        start.setOnClickListener(v -> {
            if (!OriginalApi.ready()) { queueInfo = OriginalApi.status(); render(); return; }
            if (find(a.findViewById(android.R.id.content)) == null) {
                queueInfo = "기출 목록 화면에서 시작해 주십시오."; render(); return;
            }
            if (enabled || countingFolders) return;
            countAndStart();
        });
        Button stop = new Button(a); stop.setText("일시정지 · 진행 중인 작업은 완료"); body.addView(stop);
        stop.setOnClickListener(v -> {
            enabled = false; countSerial++; countingFolders = false;
            screen(a, false); log("PAUSE", "", ""); render();
        });
        new AlertDialog.Builder(a).setTitle("시험지 동시 처리 · 최대 5개").setView(body)
            .setPositiveButton("닫기", null).setNeutralButton("상태 복사", (d,w) -> {
                ClipboardManager c = (ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE);
                if (c != null) c.setPrimaryClip(ClipData.newPlainText("ReadFlow Workers", report()));
            }).show();
        render();
    }
    // Read the permanent PC-acknowledged ledger once, off the UI thread.
    private void countAndStart() {
        final long serial = ++countSerial;
        countingFolders = true; lastError = ""; queueInfo = "PC 저장 성공 기록 읽는 중"; render();
        new Thread(() -> {
            String failure = "";
            String[] ids = new String[0];
            try { pc.load(folder); ids = pc.snapshot(); } catch (Exception e) { failure = OriginalApi.reason(e); }
            final String problem = failure;
            final String[] loadedIds = ids;
            main.post(() -> {
                if (serial != countSerial) return;
                countingFolders = false;
                if (!problem.isEmpty()) { lastError = problem; queueInfo = "성공 기록 읽기 실패"; render(); return; }
                resumeCount = pc.baseline();
                // A new JS queue receives the saved IDs before its first scan.
                // An existing paused queue keeps its original seed and cursor.
                if (seedEpoch.isEmpty()) seedIds = loadedIds;
                enabled = true;
                queueInfo = "기존 보관 " + resumeCount + " · PC 성공 기록 " + pc.size();
                Activity a = activity.get(); if (a != null) screen(a, true);
                log("START", "", "legacyPrefix=" + resumeCount + ",pcSaved=" + pc.size());
                render();
            });
        }, "readflow-load-success").start();
    }
    private String report() {
        StringBuilder b = new StringBuilder(enabled ? "실행 중" : "정지 / 대기");
        b.append(" · 처리 중 ").append(5-pool.available()).append("/5\n성공 ").append(succeeded)
            .append(" · 실패 ").append(failed).append('\n').append(queueInfo).append('\n');
        for (int i=0;i<5;i++) b.append("Worker ").append(i+1).append(": ").append(states[i]).append('\n');
        b.append("PC 저장 성공 기록 ").append(pc.size()).append('\n');
        return b.append(OriginalApi.status()).append('\n').append(lastError).append("\n저장: ").append(folder).toString();
    }
    private void render() { TextView t = panel.get(); if (t != null) t.setText(report()); }
    private static boolean list(WebView w) {
        try {
            Uri u = Uri.parse(w.getUrl()); String host = u.getHost(), path = u.getPath();
            return w.isShown() && "https".equalsIgnoreCase(u.getScheme()) && host != null
                && (host.equalsIgnoreCase("zocbo.com") || host.toLowerCase(Locale.ROOT).endsWith(".zocbo.com"))
                && path != null && path.toLowerCase(Locale.ROOT).endsWith("/previousexam.asp");
        } catch (RuntimeException e) { return false; }
    }
    private static WebView find(View v) {
        if (v == null || !v.isShown()) return null;
        if (v instanceof WebView) return list((WebView)v) ? (WebView)v : null;
        if (v instanceof ViewGroup) for(int i=0;i<((ViewGroup)v).getChildCount();i++) {
            WebView w = find(((ViewGroup)v).getChildAt(i)); if(w != null) return w;
        }
        return null;
    }
    private void js(WebView w, String source) {
        try { w.evaluateJavascript(source, null); } catch (RuntimeException ignored) { }
    }
    private final Runnable tick = new Runnable() {
        @Override public void run() {
            try {
                Activity a = activity.get();
                if (enabled && a != null && !a.isFinishing() && !a.isDestroyed()) {
                    WebView w = find(a.findViewById(android.R.id.content));
                    if (w == null) queueInfo = "기출 목록 화면 복귀 대기";
                    else if (!handshake) pull(w);
                    else if (SystemClock.elapsedRealtime() - handshakeAt > 15000) {
                        enabled = false; handshake = false; handshakeSerial++; recoverQueue = true;
                        screen(a, false);
                        lastError = "목록 응답 대기 중입니다. 화면 복귀 후 계속해 주십시오.";
                    }
                }
                render();
            } finally { main.postDelayed(this, 250); }
        }
    };
    private void pull(WebView w) {
        handshake = true; handshakeAt = SystemClock.elapsedRealtime();
        int count = pool.available();
        final long serial = ++handshakeSerial;
        String recovery = recoverQueue ? "window.hitelWorkerQueue.recover(" + new JSONArray(java.util.Arrays.asList(pool.activeIds())) + ");" : "";
        recoverQueue = false;
        try {
            int from = Math.min(seedOffset, seedIds.length);
            int to = seedReady ? from : Math.min(from + 4096, seedIds.length);
            JSONArray seed = new JSONArray(java.util.Arrays.asList(java.util.Arrays.copyOfRange(seedIds, from, to)));
            String boot = "window.hitelWorkerQueue.start(" + resumeCount + "," + JSONObject.quote(seedEpoch)
                + "," + from + "," + seed + "," + seedIds.length + ");";
            w.evaluateJavascript(script + ";" + recovery + boot + "JSON.stringify(window.hitelWorkerQueue.take("+count+"))", raw -> {
                if (serial != handshakeSerial) return;
                handshake = false;
                try {
                    Object value = new JSONTokener(raw).nextValue();
                    if (!(value instanceof String)) throw new IOException("QUEUE_RESPONSE_INVALID");
                    JSONObject batch = new JSONObject((String)value), status = batch.getJSONObject("status");
                    String epoch = status.getString("epoch");
                    boolean started = status.optBoolean("started");
                    if (!epoch.equals(seedEpoch) && !started) {
                        // WebView replaced: refresh the exact set once and seed the new epoch.
                        seedIds = pc.snapshot();
                    }
                    seedEpoch = epoch;
                    seedOffset = status.optInt("seededCount");
                    seedReady = started;
                    queueInfo = !started
                        ? "PC 저장 기록 적용 " + seedOffset + "/" + seedIds.length
                        : "목록 " + status.optInt("seen") + " · 대기 " + status.optInt("buffered")
                        + " · 읽은 페이지 " + status.optInt("scanned") + " · 재개 기준 " + status.optInt("skipCount")
                        + " · PC 저장분 건너뜀 " + status.optInt("skippedSaved");
                    String error = status.optString("error");
                    if (!error.isEmpty()) { enabled = false; lastError = error; }
                    JSONArray jobs = batch.getJSONArray("jobs");
                    for (int i=0;i<jobs.length();i++) {
                        JSONObject job = jobs.getJSONObject(i);
                        String token = job.getString("token");
                        if (!enabled || activity.get() == null || !list(w)) {
                            js(w, "window.hitelWorkerQueue&&window.hitelWorkerQueue.release("+JSONObject.quote(token)+")");
                            continue;
                        }
                        submit(w, job);
                    }
                    if (status.optBoolean("done") && pool.available() == 5) {
                        enabled = false; queueInfo = "전체 목록 처리 완료 · 확인 " + status.optInt("seen");
                        log("DRAINED", "", "");
                    }
                    Activity a = activity.get(); if (a != null) screen(a, enabled);
                } catch (Exception e) { enabled = false; recoverQueue = true; lastError = OriginalApi.reason(e); log("QUEUE_ERROR", "", lastError); }
                render();
            });
        } catch (RuntimeException e) { handshake = false; enabled = false; lastError = OriginalApi.reason(e); }
    }
    private void submit(WebView web, JSONObject job) throws Exception {
        final String id = job.getString("id"), title = job.optString("title", id), token = job.getString("token");
        if (pc.contains(id)) {
            js(web, "window.hitelWorkerQueue&&window.hitelWorkerQueue.ack("+JSONObject.quote(token)+",true)");
            return;
        }
        final WeakReference<WebView> target = new WeakReference<>(web);
        final String[] result = {""};
        boolean accepted = pool.submit(id, slot -> {
            main.post(() -> { states[slot] = id + " · 시작"; render(); });
            log("START_WORKER_"+(slot+1), id, "");
            // A source/download failure must never enter the PC transfer stage.
            try {
                result[0] = PaperJob.run(folder, id, title, new OriginalApi(), stage -> {
                    main.post(() -> { states[slot] = id + " · " + stage; render(); });
                    log("STAGE_WORKER_"+(slot+1), id, stage);
                });
            } catch (Exception e) {
                log("SOURCE_FAILED", id, OriginalApi.reason(e));
                throw e;
            }

            // Validate the completed local files before opening any PC socket.
            // A missing/incomplete source is an item failure, not a network retry.
            boolean acknowledged = false;
            for (int attempt = 1; attempt <= 2; attempt++) {
                final int n = attempt;
                File[] inputs;
                try {
                    inputs = pc.files(folder, id);
                } catch (Exception e) {
                    log("PC_SOURCE_INCOMPLETE", id, OriginalApi.reason(e));
                    throw new IOException("PC_SOURCE_INCOMPLETE", e);
                }
                main.post(() -> { states[slot] = id + " · PC 전송 " + n + "/2"; render(); });
                log("PC_TRANSFER_ATTEMPT", id, Integer.toString(n));
                try {
                    pc.push(inputs, id);
                    acknowledged = true;
                    break;
                } catch (Exception e) {
                    log(n == 1 ? "PC_TRANSFER_RETRY" : "PC_TRANSFER_FAILED", id, OriginalApi.reason(e));
                    if (n == 2) throw new IOException("PC_TRANSFER_FAILED", e);
                    main.post(() -> { states[slot] = id + " · PC 전송 재시도 대기"; render(); });
                    Thread.sleep(1000L);
                }
            }
            if (!acknowledged) throw new IOException("PC_TRANSFER_FAILED");
            // Do not discard source files if the durable ledger write fails.
            try {
                pc.record(id);
            } catch (Exception e) {
                log("PC_LEDGER_FAILED", id, OriginalApi.reason(e));
                throw new IOException("PC_LEDGER_FAILED", e);
            }
            // A durable local record exists only after the PC verified the bytes.
            // Leave the numeric directory for compatibility with the previous APK.
            String cleanup = pc.clean(folder, id);
            if (!cleanup.isEmpty()) log("PC_CLEANUP_PENDING", id, cleanup);
            result[0] = result[0] + " · PC_SAVED" + (cleanup.isEmpty() ? "" : " · CLEANUP_PENDING");
        }, (slot, error) -> {
            final boolean ok = error == null;
            final String detail = ok ? result[0] : OriginalApi.reason(error);
            log(ok ? "SUCCESS" : "FAILED", id, detail);
            main.post(() -> {
                if (ok) succeeded++; else failed++;
                states[slot] = id + " · " + detail;
                if (!ok) {
                    lastError = id + " · " + detail;
                    // An individual source/PC transfer failure is counted and skipped.
                    // Other workers and the producer continue; no source deletion on failure.
                    if (detail.contains("PC_TRANSFER_FAILED") || detail.contains("PC_SOURCE_INCOMPLETE")
                        || detail.contains("PC_LEDGER_FAILED")) {
                        lastError += " · 원본 유지 / 다음 시험지 계속";
                    }
                    if (detail.contains("API_HTTP_401") || detail.contains("API_HTTP_403") || detail.contains("API_HTTP_429")) {
                        enabled = false; lastError += " · 로그인 또는 서버 상태 확인 후 계속해 주십시오.";
                    }
                }
                WebView w = target.get();
                // A failed item is acknowledged as failed, never put back at the
                // head of the queue after the bounded in-worker retry.
                if (w != null) js(w, "window.hitelWorkerQueue&&window.hitelWorkerQueue.ack("+JSONObject.quote(token)+","+ok+")");
                Activity a = activity.get(); if (a != null) screen(a, enabled);
                render();
            });
        });
        if (!accepted) js(web, "window.hitelWorkerQueue&&window.hitelWorkerQueue.release("+JSONObject.quote(token)+")");
    }
    private synchronized void log(String event, String id, String detail) {
        try {
            pc.append(event, id, detail, false);
        } catch (Exception e) { android.util.Log.e("ReadFlowWorkers", "LOG_WRITE_FAILED", e); }
    }

    /** Synchronous stage owned by the same exam worker. No polling or extra worker. */
    private static final class PcTransfer {
        private final File ledger;
        private final java.util.HashSet<String> saved = new java.util.HashSet<>();
        private boolean loaded;
        private int resumeBaseline = -1;
        PcTransfer(File ledger) { this.ledger = ledger; }

        // Keep the existing log schema and existing log location. No rotation.
        // A single monitor serializes progress and durable PC acknowledgments.
        synchronized void append(String event, String id, String detail, boolean durable) throws Exception {
            JSONObject line = new JSONObject().put("time", System.currentTimeMillis())
                .put("event", event).put("examNo", id).put("detail", detail)
                .put("thread", Thread.currentThread().getName());
            try (RandomAccessFile f = new RandomAccessFile(ledger, "rw")) {
                long end = f.length();
                if (end > 0) {
                    f.seek(end - 1);
                    int last = f.read();
                    f.seek(end);
                    if (last != '\n') f.write('\n');
                }
                f.write((line.toString() + "\n").getBytes(java.nio.charset.StandardCharsets.UTF_8));
                if (durable) f.getFD().sync();
            }
        }

        private void readLog(File file) throws IOException {
            if (!file.exists()) return;
            try (BufferedReader r = new BufferedReader(new InputStreamReader(
                    new FileInputStream(file), java.nio.charset.StandardCharsets.UTF_8))) {
                String line;
                while ((line = r.readLine()) != null) {
                    try {
                        JSONObject j = new JSONObject(line);
                        String id = j.optString("examNo");
                        String event = j.optString("event"), detail = j.optString("detail");
                        if (validId(id) && ("PC_SAVED".equals(event)
                            || ("SUCCESS".equals(event) && detail.contains(" · PC_SAVED"))))
                            saved.add(id);
                        if ("RESUME_BASELINE".equals(event)) {
                            int value = Integer.parseInt(detail);
                            if (value < LEGACY_ARCHIVED_PREFIX)
                                throw new IOException("INVALID_RESUME_BASELINE");
                            if (resumeBaseline != -1 && resumeBaseline != value)
                                throw new IOException("CONFLICTING_RESUME_BASELINE");
                            resumeBaseline = value;
                        }
                    } catch (JSONException | NumberFormatException ignored) {
                        // A torn line is not evidence of successful PC storage.
                    }
                }
            }
        }

        synchronized void load(File root) throws Exception {
            if (loaded) return;
            saved.clear();
            resumeBaseline = -1;
            readLog(new File(root, "workers.previous.jsonl"));
            readLog(ledger);
            if (resumeBaseline == -1) {
                // First upgrade only: reproduce the old APK's resume calculation
                // exactly, including its original archived prefix.
                String[] names = root.list();
                if (names == null) throw new IOException("RESUME_DIRECTORY_LIST_FAILED");
                int count = 0;
                java.util.regex.Pattern exam = java.util.regex.Pattern.compile("[1-9][0-9]{0,9}");
                for (String name : names) if (exam.matcher(name).matches()) count++;
                int value = Math.addExact(LEGACY_ARCHIVED_PREFIX, count);
                append("RESUME_BASELINE", "", Integer.toString(value), true);
                resumeBaseline = value;
            }
            loaded = true;
        }
        static boolean validId(String id) {
            return id != null && id.matches("[1-9][0-9]{0,9}") && Long.parseLong(id) <= Integer.MAX_VALUE;
        }
        synchronized int baseline() { return resumeBaseline; }
        synchronized boolean contains(String id) { return saved.contains(id); }
        synchronized int size() { return saved.size(); }
        synchronized String[] snapshot() { return saved.toArray(new String[0]); }

        synchronized void record(String id) throws Exception {
            if (!loaded || !validId(id)) throw new IOException("LEDGER_NOT_READY");
            if (saved.contains(id)) return;
            append("PC_SAVED", id, "PC_ACK_SHA256_VERIFIED", true);
            saved.add(id);
        }

        private File[] files(File root, String id) throws Exception {
            if (!validId(id)) throw new IOException("INVALID_EXAM");
            File dir = new File(root, id);
            File marker = new File(dir, "complete.json");
            JSONObject j = new JSONObject(PaperJob.read(marker));
            if (!id.equals(j.getString("examNo"))) throw new IOException("MARKER_ID_MISMATCH");
            File model = new File(dir, id + ".json"), questions = new File(dir, id + ".questions.json");
            File pdf = new File(dir, id + ".pdf");
            if (!model.isFile() || !questions.isFile() || model.length() <= 0 || questions.length() <= 0
                || model.length() != j.getLong("jsonBytes") || questions.length() != j.getLong("questionBytes"))
                throw new IOException("MARKER_SIZE_MISMATCH");
            if (j.getBoolean("pdf")) {
                if (!pdf.isFile() || pdf.length() != j.getLong("pdfBytes") || !PaperJob.validPdf(pdf))
                    throw new IOException("PDF_INVALID");
                return new File[]{pdf, model, questions, marker};
            }
            return new File[]{model, questions, marker};
        }

        void push(File[] inputs, String id) throws Exception {
            try (java.net.Socket socket = new java.net.Socket()) {
                socket.connect(new java.net.InetSocketAddress("127.0.0.1", 8765), 5000);
                socket.setSoTimeout(120000);
                DataOutputStream out = new DataOutputStream(new BufferedOutputStream(socket.getOutputStream(), 256*1024));
                out.writeBytes("RF01");
                out.writeUTF(id);
                out.writeInt(inputs.length);
                byte[] buffer = new byte[256*1024];
                for (File f : inputs) {
                    long size = f.length();
                    if (size <= 0) throw new IOException("EMPTY_FILE");
                    out.writeUTF(f.getName());
                    out.writeLong(size);
                    java.security.MessageDigest hash = java.security.MessageDigest.getInstance("SHA-256");
                    long remaining = size;
                    try (InputStream in = new FileInputStream(f)) {
                        while (remaining > 0) {
                            int n = in.read(buffer, 0, (int)Math.min((long)buffer.length, remaining));
                            if (n < 0) throw new EOFException("SOURCE_TRUNCATED");
                            out.write(buffer, 0, n);
                            hash.update(buffer, 0, n);
                            remaining -= n;
                        }
                        if (in.read() != -1) throw new IOException("SOURCE_GREW");
                    }
                    out.write(hash.digest());
                }
                out.flush();
                if (socket.getInputStream().read() != 1) throw new IOException("PC_ACK_NOT_RECEIVED");
            }
        }

        String clean(File root, String id) {
            if (!contains(id)) return "NO_DURABLE_RECORD";
            try {
                File[] inputs = files(root, id);
                StringBuilder pending = new StringBuilder();
                for (File f : inputs) {
                    if (!f.delete() && f.exists()) pending.append(f.getName()).append(" ");
                }
                return pending.toString();
            } catch (Exception e) { return OriginalApi.reason(e); }
        }
    }
}
