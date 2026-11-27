package com.hitel.scribdlocal;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashSet;

/** Reader progress only. Never opens a cache file, exports a PDF, or changes access checks. */
final class OfflineReadQueue {
  private static final Handler MAIN = new Handler(Looper.getMainLooper());
  private static final String PREF = "hitel_offline_read_queue_v1";
  private static final long TIMEOUT_MS = 90000;
  private static final int EXPECTED = 7074;
  private static SharedPreferences prefs;
  private static String[] ids = new String[0];
  private static int cursor;
  private static volatile boolean enabled;
  private static boolean running, inFlight, awaitingHost, paused;
  private static String status = "목록을 선택해 주세요.";
  private static WeakReference<Activity> resumed = new WeakReference<>(null);
  private static final Runnable timeout = () -> {
    if (!inFlight) return;
    running = false; inFlight = false; awaitingHost = false; paused = true;
    status = "열람 완료 미확인 · 현재 순번 유지 · 로그인/네트워크/권한 상태 확인";
  };

  static void init(Context app) {
    prefs = app.getSharedPreferences(PREF, Context.MODE_PRIVATE);
    enabled = prefs.getBoolean("enabled", false);
    String raw = prefs.getString("ids", "");
    ids = raw.isEmpty() ? new String[0] : raw.split("\n");
    cursor = Math.max(0, Math.min(ids.length, prefs.getInt("cursor", 0)));
    status = ids.length == 0 ? "목록을 선택해 주세요." : "재개 대기";
  }

  static boolean isEnabled() { return enabled; }

  static void onResumed(Activity host) {
    if (!host.getClass().getName().startsWith("com.scribd.app.")) return;
    resumed = new WeakReference<>(host);
    if (running && awaitingHost && !isReader(host)) {
      awaitingHost = false;
      MAIN.post(() -> openCurrent(host));
    }
  }

  static void onPaused(Activity host) {
    if (resumed.get() == host) resumed.clear();
  }

  private static boolean isReader(Activity host) {
    return host != null && host.getClass().getSimpleName().equals("DocumentViewActivity");
  }

  static int importList(Context context, Uri uri) throws Exception {
    LinkedHashSet<String> unique = new LinkedHashSet<>();
    int rows = 0;
    try (InputStream in = context.getContentResolver().openInputStream(uri)) {
      if (in == null) throw new java.io.IOException("Cannot open list");
      try (BufferedReader br = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8))) {
        String line;
        while ((line = br.readLine()) != null) {
          if (line.trim().isEmpty()) continue;
          String[] cols = line.replace("\ufeff", "").split("\t", -1);
          if (cols.length < 4 || !cols[3].trim().matches("[1-9][0-9]{0,9}")) continue;
          long id = Long.parseLong(cols[3].trim());
          if (id > Integer.MAX_VALUE) throw new java.io.IOException("ID out of range");
          rows++;
          if (!unique.add(Long.toString(id))) throw new java.io.IOException("Duplicate ID");
        }
      }
    }
    if (rows != EXPECTED || unique.size() != EXPECTED)
      throw new java.io.IOException("Expected " + EXPECTED + " unique IDs, got " + unique.size());
    final String raw = android.text.TextUtils.join("\n", unique);
    if (!prefs.getString("ids", "").equals(raw))
      throw new java.io.IOException("New list must be imported through confirmed setup");
    return rows;
  }

  static void importConfirmed(Context context, Uri uri) throws Exception {
    LinkedHashSet<String> unique = new LinkedHashSet<>();
    try (InputStream in = context.getContentResolver().openInputStream(uri)) {
      if (in == null) throw new java.io.IOException("Cannot open list");
      try (BufferedReader br = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8))) {
        String line;
        while ((line = br.readLine()) != null) {
          if (line.trim().isEmpty()) continue;
          String[] cols = line.replace("\ufeff", "").split("\t", -1);
          if (cols.length < 4 || !cols[3].trim().matches("[1-9][0-9]{0,9}")) continue;
          long id = Long.parseLong(cols[3].trim());
          if (id > Integer.MAX_VALUE || !unique.add(Long.toString(id)))
            throw new java.io.IOException("Invalid or duplicate ID");
        }
      }
    }
    if (unique.size() != EXPECTED) throw new java.io.IOException("Expected " + EXPECTED + " unique IDs, got " + unique.size());
    String raw = android.text.TextUtils.join("\n", unique);
    if (raw.equals(prefs.getString("ids", ""))) return;
    if (!prefs.edit().putString("ids", raw).putInt("cursor", 0).commit())
      throw new java.io.IOException("Cannot persist list");
    ids = raw.split("\n"); cursor = 0; status = "목록 확인 완료";
  }

  private static void start(Activity host) {
    if (ids.length != EXPECTED || cursor >= ids.length || inFlight) return;
    if (!prefs.edit().putBoolean("enabled", true).commit()) {
      status = "오프라인 모드 저장 실패"; return;
    }
    enabled = true; running = true; paused = false; awaitingHost = false;
    openCurrent(host);
  }

  private static void openCurrent(Activity host) {
    if (!running || inFlight) return;
    if (cursor >= ids.length) { running = false; status = "열람 목록 완료"; return; }
    if (host == null || host.isFinishing() || host.isDestroyed()) {
      running = false; paused = true; status = "화면 재개 필요"; return;
    }
    // Public reader navigation only. The original app decides whether content is available.
    Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse("https://www.scribd.com/read/" + ids[cursor]));
    intent.setPackage(host.getPackageName());
    inFlight = true;
    status = "원본 Reader 열람 대기";
    MAIN.removeCallbacks(timeout);
    MAIN.postDelayed(timeout, TIMEOUT_MS);
    try { host.startActivity(intent); }
    catch (RuntimeException error) {
      MAIN.removeCallbacks(timeout); running = false; inFlight = false; paused = true;
      status = "원본 Reader 실행 실패 · 현재 순번 유지";
    }
  }

  static void onLoaded(int docId, Activity reader) {
    MAIN.post(() -> {
      if (!enabled || !inFlight || cursor >= ids.length ||
          !ids[cursor].equals(Integer.toString(docId))) return;
      MAIN.removeCallbacks(timeout);
      if (!prefs.edit().putInt("cursor", cursor + 1).commit()) {
        running = false; inFlight = false; paused = true; status = "진행 기록 저장 실패"; return;
      }
      cursor++; inFlight = false;
      status = "Reader 열람 완료 (캐시 저장 여부 미검증)";
      if (!running || cursor == ids.length) { running = false; return; }
      // Let the original Activity lifecycle finish normally; never force a cache write.
      if (isReader(reader) && !reader.isFinishing() && !reader.isDestroyed()) {
        awaitingHost = true;
        reader.finish();
      } else {
        running = false; paused = true; status = "Reader 화면 전환 미확인 · 계속 버튼으로 재개";
      }
    });
  }

  private static void pause() {
    running = false; awaitingHost = false; paused = true;
    status = inFlight ? "현재 열람 완료 후 일시정지" : "일시정지";
  }

  private static void stop() {
    running = false; awaitingHost = false; inFlight = false; paused = true;
    MAIN.removeCallbacks(timeout); status = "중지 · 현재 순번 유지";
  }

  static void show(Activity host) {
    if (host.isFinishing() || host.isDestroyed() || prefs == null) return;
    LinearLayout layout = new LinearLayout(host); layout.setOrientation(LinearLayout.VERTICAL);
    int p = Math.round(20 * host.getResources().getDisplayMetrics().density);
    layout.setPadding(p,p,p,p);
    TextView count = new TextView(host); count.setTextSize(22);
    ProgressBar progress = new ProgressBar(host, null, android.R.attr.progressBarStyleHorizontal);
    TextView current = new TextView(host), detail = new TextView(host), note = new TextView(host);
    note.setText("원본 Reader 열람 완료만 집계합니다. 캐시 저장·유효기간 및 로그인 권한은 원본 앱이 관리합니다.");
    layout.addView(count); layout.addView(progress); layout.addView(current);
    layout.addView(detail); layout.addView(note);
    AlertDialog dialog = new AlertDialog.Builder(host).setTitle("오프라인 열람 진행 상황")
        .setView(layout).setPositiveButton("숨기기", null).create();
    Button select = new Button(host); select.setText("목록 가져오기");
    select.setOnClickListener(v -> {
      if (running || inFlight) return;
      dialog.dismiss();
      host.startActivity(new Intent(host, LocalPdfActivity.class).putExtra("offline_list", true));
    });
    Button go = new Button(host); go.setText("시작 / 계속");
    go.setOnClickListener(v -> { if (!running && !inFlight && ids.length == EXPECTED) { dialog.dismiss(); start(host); } });
    Button hold = new Button(host); hold.setText("일시정지"); hold.setOnClickListener(v -> pause());
    Button end = new Button(host); end.setText("중지"); end.setOnClickListener(v -> stop());
    layout.addView(select); layout.addView(go); layout.addView(hold); layout.addView(end);
    Runnable refresh = new Runnable() {
      public void run() {
        if (!dialog.isShowing() || host.isFinishing() || host.isDestroyed()) return;
        count.setText(cursor + " / " + EXPECTED + " (" + String.format(java.util.Locale.ROOT,"%.2f", cursor * 100.0 / EXPECTED) + "%)");
        progress.setMax(EXPECTED); progress.setProgress(cursor);
        current.setText(cursor < ids.length ? "현재 순번: " + (cursor + 1) + " · ID: " + ids[cursor] : "현재 순번: -");
        detail.setText(status + "\n남은 자료: " + (EXPECTED-cursor));
        select.setEnabled(!running && !inFlight); go.setEnabled(!running && !inFlight && ids.length==EXPECTED && cursor<ids.length);
        MAIN.postDelayed(this, 1000);
      }
    };
    dialog.setOnDismissListener(d -> MAIN.removeCallbacks(refresh));
    dialog.show(); refresh.run();
  }
}
