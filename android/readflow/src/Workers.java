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
    private final String script;
    private final String[] states = {"대기", "대기", "대기", "대기", "대기"};
    private WeakReference<Activity> activity = new WeakReference<>(null);
    private WeakReference<TextView> panel = new WeakReference<>(null);
    private boolean enabled, handshake, recoverQueue;
    private long handshakeSerial;
    private int succeeded, failed;
    private String queueInfo = "목록 시작을 눌러 주십시오.", lastError = "";
    private long handshakeAt;
    private String resumeInfo = "", firstJob = "", latestSaved = "";
    private long latestSavedAt = -1;
    private Workers(Context context) throws IOException {
        app = context.getApplicationContext();
        File base = app.getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS);
        folder = new File(base == null ? app.getFilesDir() : base, "ReadFlow");
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("CREATE_DIRECTORY_FAILED");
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
            if (enabled) return;
            enabled = true; lastError = ""; firstJob = ""; resumeInfo = "목록 확인 중";
            handshake = false; handshakeSerial++; recoverQueue = true;
            screen(a, true); log("START", "", ""); render();
        });
        Button stop = new Button(a); stop.setText("일시정지 · 진행 중인 작업은 완료"); body.addView(stop);
        stop.setOnClickListener(v -> { enabled = false; screen(a, false); log("PAUSE", "", ""); render(); });
        new AlertDialog.Builder(a).setTitle("시험지 동시 처리 · 최대 5개").setView(body)
            .setPositiveButton("닫기", null).setNeutralButton("상태 복사", (d,w) -> {
                ClipboardManager c = (ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE);
                if (c != null) c.setPrimaryClip(ClipData.newPlainText("ReadFlow Workers", report()));
            }).show();
        render();
    }
    private String report() {
        StringBuilder b = new StringBuilder(enabled ? "실행 중" : "정지 / 대기");
        b.append(" · 처리 중 ").append(5-pool.available()).append("/5\n성공 ").append(succeeded)
            .append(" · 실패 ").append(failed).append('\n').append(queueInfo).append('\n');
        if (!resumeInfo.isEmpty()) b.append(resumeInfo).append('\n');
        if (!latestSaved.isEmpty()) b.append("확인한 최근 완료 ").append(latestSaved).append('\n');
        if (!firstJob.isEmpty()) b.append("재개 시작 시험번호 ").append(firstJob).append('\n');
        for (int i=0;i<5;i++) b.append("Worker ").append(i+1).append(": ").append(states[i]).append('\n');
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
                        lastError = "목록 또는 파일 검사 응답 시간 초과 · 계속 버튼으로 재시도";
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
        String recovery = recoverQueue ? new JSONArray(java.util.Arrays.asList(pool.activeIds())).toString() : "null";
        try {
            w.evaluateJavascript(script + ";JSON.stringify(window.hitelWorkerQueue.next(" + count + "," + recovery + "))", raw -> {
                if (serial != handshakeSerial) return;
                handshake = false;
                try {
                    Object value = new JSONTokener(raw).nextValue();
                    if (!(value instanceof String)) throw new IOException("QUEUE_RESPONSE_INVALID");
                    JSONObject batch = new JSONObject((String)value), status = batch.getJSONObject("status");
                    recoverQueue = false;
                    queueInfo = "목록 " + status.optInt("seen") + " · 대기 " + status.optInt("buffered")
                        + " · 읽은 페이지 " + status.optInt("scanned") + " · 기존 완료 건너뜀 " + status.optInt("skipped");
                    if (batch.has("inspect")) {
                        if (enabled) inspectBatch(w, batch.getJSONArray("inspect"), serial);
                        render();
                        return;
                    }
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
    // Inspect only a bounded batch of queue candidates, not the entire output directory.
    private void inspectBatch(WebView w, JSONArray batch, long serial) {
        handshake = true; handshakeAt = SystemClock.elapsedRealtime();
        int total = batch.length();
        resumeInfo = "다음 목록 파일 확인 0/" + total;
        new Thread(() -> {
            try {
                JSONArray tokens = new JSONArray(), completed = new JSONArray();
                long newestAt = -1; String newest = "";
                for (int i=0; i<total; i++) {
                    JSONObject item = batch.getJSONObject(i);
                    String id = item.getString("id"), token = item.getString("token");
                    tokens.put(token);
                    long at = PaperJob.completedAt(new File(folder,id), id);
                    if (at >= 0) {
                        completed.put(token);
                        if (at > newestAt) { newestAt = at; newest = id; }
                    }
                    final int checked = i + 1;
                    if (checked % 4 == 0 || checked == total) main.post(() -> {
                        if (serial != handshakeSerial) return;
                        handshakeAt = SystemClock.elapsedRealtime();
                        resumeInfo = "다음 목록 파일 확인 " + checked + "/" + total; render();
                    });
                }
                final long at = newestAt; final String id = newest;
                main.post(() -> {
                    if (serial != handshakeSerial) return;
                    if (!enabled) { handshake = false; return; }
                    if (at > latestSavedAt) { latestSavedAt = at; latestSaved = id; }
                    handshakeAt = SystemClock.elapsedRealtime();
                    try {
                        w.evaluateJavascript("window.hitelWorkerQueue&&window.hitelWorkerQueue.applyInspection(" + tokens + "," + completed + ")", result -> {
                            if (serial != handshakeSerial) return;
                            handshake = false;
                            if (!"true".equals(result)) { recoverQueue = true; resumeInfo = "목록 변경 · 다시 확인"; }
                            else resumeInfo = "다음 목록 확인 완료 " + total + " · 기존 저장 " + completed.length();
                            render();
                        });
                    } catch (RuntimeException e) {
                        handshake = false; enabled = false; recoverQueue = true; lastError = OriginalApi.reason(e); render();
                    }
                });
            } catch (Throwable e) {
                final String detail = OriginalApi.reason(e);
                android.util.Log.e("ReadFlowWorkers", "RESUME_INSPECT_FAILED", e);
                main.post(() -> {
                    if (serial != handshakeSerial) return;
                    handshake = false; enabled = false; recoverQueue = true; lastError = detail;
                    resumeInfo = "목록 파일 검사 실패";
                    Activity a = activity.get(); if (a != null) screen(a,false);
                    render();
                });
            }
        }, "readflow-resume-batch").start();
    }
    private void submit(WebView web, JSONObject job) throws Exception {
        final String id = job.getString("id"), title = job.optString("title", id), token = job.getString("token");
        final WeakReference<WebView> target = new WeakReference<>(web);
        final String[] result = {""};
        boolean accepted = pool.submit(id, slot -> {
            main.post(() -> { states[slot] = id + " · 시작"; render(); });
            log("START_WORKER_"+(slot+1), id, "");
            result[0] = PaperJob.run(folder, id, title, new OriginalApi(), stage -> {
                main.post(() -> { states[slot] = id + " · " + stage; render(); });
                log("STAGE_WORKER_"+(slot+1), id, stage);
            });
        }, (slot, error) -> {
            final boolean ok = error == null;
            final String detail = ok ? result[0] : OriginalApi.reason(error);
            log(ok ? "SUCCESS" : "FAILED", id, detail);
            main.post(() -> {
                if (ok) succeeded++; else failed++;
                states[slot] = id + " · " + detail;
                if (!ok) {
                    lastError = id + " · " + detail;
                    if (detail.contains("API_HTTP_401") || detail.contains("API_HTTP_403") || detail.contains("API_HTTP_429")) {
                        enabled = false; lastError += " · 로그인 또는 서버 상태 확인 후 계속해 주십시오.";
                    }
                }
                WebView w = target.get();
                if (w != null) js(w, "window.hitelWorkerQueue&&window.hitelWorkerQueue.ack("+JSONObject.quote(token)+","+ok+")");
                Activity a = activity.get(); if (a != null) screen(a, enabled);
                render();
            });
        });
        if (!accepted) js(web, "window.hitelWorkerQueue&&window.hitelWorkerQueue.release("+JSONObject.quote(token)+")");
        else if (firstJob.isEmpty()) { firstJob = id; log("RESUME_FIRST", id, ""); }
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
}
