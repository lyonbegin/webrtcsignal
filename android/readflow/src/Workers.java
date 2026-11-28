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
    private int succeeded, failed;
    private String queueInfo = "목록 시작을 눌러 주십시오.", lastError = "";
    private long handshakeAt;
    private Workers(Context context) throws IOException {
        app = context.getApplicationContext();
        File base = app.getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS);
        folder = new File(base == null ? app.getFilesDir() : base, "ReadFlow");
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("CREATE_DIRECTORY_FAILED");
        pc = new PcTransfer(new File(app.getFilesDir(), "workers.success.jsonl"));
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
            try { pc.load(); } catch (Exception e) { failure = OriginalApi.reason(e); }
            final String problem = failure;
            main.post(() -> {
                if (serial != countSerial) return;
                countingFolders = false;
                if (!problem.isEmpty()) { lastError = problem; queueInfo = "성공 기록 읽기 실패"; render(); return; }
                resumeCount = LEGACY_ARCHIVED_PREFIX;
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
            w.evaluateJavascript(script + ";" + recovery + "window.hitelWorkerQueue.start("+resumeCount+");JSON.stringify(window.hitelWorkerQueue.take("+count+"))", raw -> {
                if (serial != handshakeSerial) return;
                handshake = false;
                try {
                    Object value = new JSONTokener(raw).nextValue();
                    if (!(value instanceof String)) throw new IOException("QUEUE_RESPONSE_INVALID");
                    JSONObject batch = new JSONObject((String)value), status = batch.getJSONObject("status");
                    queueInfo = "목록 " + status.optInt("seen") + " · 대기 " + status.optInt("buffered")
                        + " · 읽은 페이지 " + status.optInt("scanned") + " · 재개 기준 " + status.optInt("skipCount");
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
            result[0] = PaperJob.run(folder, id, title, new OriginalApi(), stage -> {
                main.post(() -> { states[slot] = id + " · " + stage; render(); });
                log("STAGE_WORKER_"+(slot+1), id, stage);
            });
            main.post(() -> { states[slot] = id + " · PC 전송"; render(); });
            try {
                pc.push(folder, id);
                pc.record(id);
            } catch (Exception e) {
                log("PC_TRANSFER_FAILED", id, OriginalApi.reason(e));
                throw new IOException("PC_TRANSFER_FAILED", e);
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
                    if (detail.contains("PC_TRANSFER_FAILED")) {
                        enabled = false; lastError += " · PC 수신기/USB 연결 확인 후 계속해 주십시오.";
                    }
                    if (detail.contains("API_HTTP_401") || detail.contains("API_HTTP_403") || detail.contains("API_HTTP_429")) {
                        enabled = false; lastError += " · 로그인 또는 서버 상태 확인 후 계속해 주십시오.";
                    }
                }
                WebView w = target.get();
                if (w != null) {
                    if (!ok && detail.contains("PC_TRANSFER_FAILED"))
                        js(w, "window.hitelWorkerQueue&&window.hitelWorkerQueue.release("+JSONObject.quote(token)+")");
                    else js(w, "window.hitelWorkerQueue&&window.hitelWorkerQueue.ack("+JSONObject.quote(token)+","+ok+")");
                }
                Activity a = activity.get(); if (a != null) screen(a, enabled);
                render();
            });
        });
        if (!accepted) js(web, "window.hitelWorkerQueue&&window.hitelWorkerQueue.release("+JSONObject.quote(token)+")");
    }
    private synchronized void log(String event, String id, String detail) {
        try {
            File file = new File(folder, "workers.jsonl");
            if (file.length() > 4L*1024*1024) {
                File previous = new File(folder, "workers.previous.jsonl");
                if (previous.exists()) previous.delete(); file.renameTo(previous);
            }
            JSONObject line = new JSONObject().put("time", System.currentTimeMillis()).put("event", event)
                .put("examNo", id).put("detail", detail).put("thread", Thread.currentThread().getName());
            try (FileOutputStream out = new FileOutputStream(file, true)) { out.write((line+"\n").getBytes("UTF-8")); }
        } catch (Exception e) { android.util.Log.e("ReadFlowWorkers", "LOG_WRITE_FAILED", e); }
    }

    /** Synchronous stage owned by the same exam worker. No polling or extra worker. */
    private static final class PcTransfer {
        private final File ledger;
        private final java.util.HashSet<String> saved = new java.util.HashSet<>();
        private boolean loaded;
        PcTransfer(File ledger) { this.ledger = ledger; }

        synchronized void load() throws IOException {
            if (loaded) return;
            if (ledger.exists()) {
                try (BufferedReader r = new BufferedReader(new InputStreamReader(
                        new FileInputStream(ledger), java.nio.charset.StandardCharsets.UTF_8))) {
                    String line;
                    while ((line = r.readLine()) != null) {
                        try {
                            JSONObject j = new JSONObject(line);
                            String id = j.optString("examNo");
                            if ("PC_SAVED".equals(j.optString("status")) && validId(id))
                                saved.add(id);
                        } catch (JSONException ignored) {
                            // A torn final line cannot prove a completed PC save.
                        }
                    }
                }
            }
            loaded = true;
        }
        static boolean validId(String id) {
            return id != null && id.matches("[1-9][0-9]{0,9}") && Long.parseLong(id) <= Integer.MAX_VALUE;
        }
        synchronized boolean contains(String id) { return saved.contains(id); }
        synchronized int size() { return saved.size(); }

        synchronized void record(String id) throws Exception {
            if (!loaded || !validId(id)) throw new IOException("LEDGER_NOT_READY");
            if (saved.contains(id)) return;
            JSONObject j = new JSONObject().put("examNo", id).put("status", "PC_SAVED")
                .put("time", System.currentTimeMillis());
            try (FileOutputStream f = new FileOutputStream(ledger, true)) {
                // Leading newline isolates a possible torn previous record.
                f.write(("\n" + j.toString() + "\n").getBytes(java.nio.charset.StandardCharsets.UTF_8));
                f.getFD().sync();
            }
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
            if (!model.isFile() || !questions.isFile() || model.length() != j.getLong("jsonBytes")
                || questions.length() != j.getLong("questionBytes"))
                throw new IOException("MARKER_SIZE_MISMATCH");
            if (j.getBoolean("pdf")) {
                if (!pdf.isFile() || pdf.length() != j.getLong("pdfBytes") || !PaperJob.validPdf(pdf))
                    throw new IOException("PDF_INVALID");
                return new File[]{pdf, model, questions, marker};
            }
            return new File[]{model, questions, marker};
        }

        void push(File root, String id) throws Exception {
            File[] inputs = files(root, id);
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
