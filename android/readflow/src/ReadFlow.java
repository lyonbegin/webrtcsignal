package com.hitel.readflow;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.Toast;
import org.json.JSONObject;
import org.json.JSONTokener;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Records original application events and aggregate numbers visible on the list. */
public final class ReadFlow implements Application.ActivityLifecycleCallbacks {
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final String TAG = "hitel.readflow.panel";
    private static final String PREFIX = "com.eduzone.eduzoneviewer.ui.activities.";
    private static ReadFlow instance;
    private final SharedPreferences prefs;
    private final String probe;
    private WeakReference<Activity> active = new WeakReference<>(null);
    private WeakReference<WebView> displayed = new WeakReference<>(null);
    private String quota = "";
    private String lastDecision = "";
    private String pageMarker = "";
    private boolean listReported;
    private boolean samplePending;
    private int generation;

    private ReadFlow(Context app) {
        prefs = app.getSharedPreferences("hitel_readflow_diagnostic", Context.MODE_PRIVATE);
        String script = "";
        try (InputStream in = app.getAssets().open("hitel_readflow_probe.js");
             ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] buf = new byte[4096];
            int count;
            while ((count = in.read(buf)) != -1) out.write(buf, 0, count);
            script = out.toString("UTF-8");
        } catch (Exception ignored) { }
        probe = script;
    }

    public static void attach(Activity activity) {
        enableWebDebugging();
        try {
            if (instance == null) {
                instance = new ReadFlow(activity.getApplicationContext());
                activity.getApplication().registerActivityLifecycleCallbacks(instance);
            }
        } catch (RuntimeException ignored) { }
    }

    private static void enableWebDebugging() {
        try {
            WebView.setWebContentsDebuggingEnabled(true);
        } catch (RuntimeException e) {
            android.util.Log.e("ReadFlow", "WebView debugging could not be enabled", e);
        }
    }

    public static void bandwidth(int kbps) { note("네트워크 보고 속도 " + kbps + " Kbps · 기존 USB 연결 판정 수정 적용"); }

    public static void handoff() { note("목록 웹 화면 → 원본 뷰어 실행 요청"); }
    public static void request() { note("문항 요청 시작"); }
    public static void response(Object model) {
        if (model == null) return;
        String code = "";
        try {
            for (java.lang.reflect.Field f : model.getClass().getDeclaredFields()) {
                for (java.lang.annotation.Annotation a : f.getDeclaredAnnotations()) {
                    if (!a.annotationType().getName().equals("com.google.gson.annotations.SerializedName")) continue;
                    if (!"response_code".equals(a.annotationType().getMethod("value").invoke(a))) continue;
                    f.setAccessible(true);
                    Object v = f.get(model);
                    if (v instanceof String && ((String) v).matches("[0-9]{3,4}"))
                        code = " · 응답 코드 " + v;
                    break;
                }
            }
        } catch (Exception ignored) { }
        note("문항 응답 모델 수신" + code);
    }
    public static void failed(Object handler, Object argument) {
        if (!(argument instanceof Throwable) || handler == null) return;
        try {
            java.lang.reflect.Field field = handler.getClass().getDeclaredField("d");
            field.setAccessible(true);
            if (field.getInt(handler) == 26) note("문항 요청 오류");
        } catch (Exception ignored) { }
    }

    private static void note(String message) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            if (instance != null) instance.log(message);
        } else {
            main.post(() -> { if (instance != null) instance.log(message); });
        }
    }

    private void log(String message) {
        String time = new SimpleDateFormat("HH:mm:ss.SSS", Locale.ROOT).format(new Date());
        String data = prefs.getString("events", "");
        String[] lines = data.split("\n");
        StringBuilder bounded = new StringBuilder();
        for (int i = Math.max(0, lines.length - 79); i < lines.length; i++)
            if (!lines[i].isEmpty()) bounded.append(lines[i]).append('\n');
        bounded.append(time).append("  ").append(message);
        prefs.edit().putString("events", bounded.toString()).apply();
    }

    private void panel(Activity activity) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        View view = activity.findViewById(android.R.id.content);
        if (!(view instanceof FrameLayout)) return;
        FrameLayout root = (FrameLayout) view;
        if (root.findViewWithTag(TAG) != null) return;
        Button button = new Button(activity);
        button.setText("진단");
        button.setContentDescription("열람 진단 기록");
        button.setTag(TAG);
        button.setTextSize(12);
        int unit = Math.round(activity.getResources().getDisplayMetrics().density * 8);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-2, -2, Gravity.END | Gravity.TOP);
        lp.topMargin = unit;
        lp.rightMargin = unit;
        root.addView(button, lp);
        button.setOnClickListener(v -> {
            String events = prefs.getString("events", "");
            String report = "열람 진단 1\n" + (events.isEmpty() ? "기록 없음" : events);
            new AlertDialog.Builder(activity).setTitle("열람 진단")
                .setMessage(report).setPositiveButton("요약 복사", (dialog, which) -> {
                    ClipboardManager clipboard = (ClipboardManager) activity.getSystemService(Context.CLIPBOARD_SERVICE);
                    if (clipboard != null) {
                        clipboard.setPrimaryClip(ClipData.newPlainText("열람 진단", report));
                        Toast.makeText(activity, "진단 요약을 복사했습니다.", Toast.LENGTH_SHORT).show();
                    }
                }).setNeutralButton("새 기록", (dialog, which) -> {
                    prefs.edit().remove("events").apply();
                    quota = ""; listReported = false;
                    log("기록 시작");
                    if (isList(activity)) sample(activity);
                }).setNegativeButton("닫기", null).show();
        });
    }

    private static boolean isList(Activity a) {
        String name = a.getClass().getName();
        return name.equals(PREFIX + "MainActivity") || name.equals(PREFIX + "CommonWebviewActivity");
    }

    private static boolean reading(WebView w) {
        try {
            Uri uri = Uri.parse(w.getUrl());
            String host = uri.getHost(), path = uri.getPath();
            return w.isShown() && "https".equalsIgnoreCase(uri.getScheme()) && host != null
                && (host.equalsIgnoreCase("zocbo.com") || host.toLowerCase(Locale.ROOT).endsWith(".zocbo.com"))
                && path != null && path.toLowerCase(Locale.ROOT).endsWith("/previousexam.asp");
        } catch (RuntimeException e) { return false; }
    }

    private static WebView findList(View v) {
        if (v == null || !v.isShown()) return null;
        if (v instanceof WebView) return reading((WebView)v) ? (WebView)v : null;
        if (v instanceof ViewGroup) {
            ViewGroup group = (ViewGroup)v;
            for (int i = 0; i < group.getChildCount(); i++) {
                WebView found = findList(group.getChildAt(i));
                if (found != null) return found;
            }
        }
        return null;
    }

    private void sample(Activity a) {
        if (samplePending || probe.isEmpty()) return;
        WebView w = displayed.get();
        if (w == null || !reading(w)) {
            w = findList(a.findViewById(android.R.id.content));
            displayed = new WeakReference<>(w);
        }
        if (w == null) return;
        int current = generation;
        samplePending = true;
        try {
            w.evaluateJavascript(probe, value -> {
                if (generation != current) return;
                samplePending = false;
                try {
                    Object parsed = new JSONTokener(value).nextValue();
                    if (!(parsed instanceof String)) return;
                    JSONObject result = new JSONObject((String)parsed);
                    if (!result.optBoolean("list")) return;
                    String mark = result.optString("event");
                    if (!mark.isEmpty() && !mark.equals(pageMarker)) {
                        pageMarker = mark;
                        log("목록에서 시험지 열람 선택");
                    }
                    String decision = result.optString("status");
                    if (!decision.equals(lastDecision) && ("승인".equals(decision) || "거절".equals(decision)))
                        log("목록 대화상자 · 열람 " + decision);
                    lastDecision = decision;
                    String kind = result.optString("kind");
                    int number = result.optInt("count", -1);
                    String counter = (("사용".equals(kind) || "잔여".equals(kind)) && number >= 0 && number <= 9999)
                            ? kind + " 열람 횟수 " + number : "열람 횟수 미표시";
                    if (!listReported || !counter.equals(quota)) log("목록 표시 · " + counter);
                    listReported = true; quota = counter;
                } catch (Exception ignored) { }
            });
        } catch (RuntimeException ignored) { samplePending = false; }
    }

    private final Runnable poll = new Runnable() {
        @Override public void run() {
            Activity a = active.get();
            if (a == null || !isList(a) || a.isFinishing() || a.isDestroyed()) return;
            try { sample(a); } catch (RuntimeException ignored) { }
            main.postDelayed(this, 700);
        }
    };

    @Override public void onActivityResumed(Activity a) {
        boolean list = isList(a), viewer = a.getClass().getName().equals(PREFIX + "ViewerActivity");
        if (!list && !viewer) return;
        enableWebDebugging();
        if (list) Workers.resumed(a);
        active = new WeakReference<>(a);
        displayed = new WeakReference<>(null);
        generation++; samplePending = false;
        main.removeCallbacks(poll);
        panel(a);
        if (list) {
            listReported = false;
            log("목록 Activity 활성");
            main.post(poll);
        } else {
            log("원본 ViewerActivity 활성");
        }
    }
    @Override public void onActivityPaused(Activity a) {
        Workers.paused(a);
        if (active.get() == a) {
            active.clear();
            displayed.clear();
            main.removeCallbacks(poll);
        }
    }
    @Override public void onActivityCreated(Activity a, Bundle state) {}
    @Override public void onActivityStarted(Activity a) {}
    @Override public void onActivityStopped(Activity a) {}
    @Override public void onActivitySaveInstanceState(Activity a, Bundle out) {}
    @Override public void onActivityDestroyed(Activity a) {}
}

