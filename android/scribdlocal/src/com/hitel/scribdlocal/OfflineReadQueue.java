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
import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Advances after original cache validation and reader readiness, without a host-return dependency. */
final class OfflineReadQueue {
  private static final Handler MAIN = new Handler(Looper.getMainLooper());
  private static final String PREF = "hitel_offline_read_queue_v1";
  private static final long TIMEOUT_MS = 30000;
  private static SharedPreferences prefs;
  private static Context app;
  private static final ExecutorService CHECKER=Executors.newSingleThreadExecutor();
  private static final CompletionGate gate=new CompletionGate();
  private static String[] ids = new String[0];
  private static int cursor;
  private static volatile boolean enabled;
  private static boolean running, inFlight, awaitingHost;
  private static String status = "목록을 선택해 주세요.";
  private static WeakReference<Activity> resumed = new WeakReference<>(null);
  private static WeakReference<Activity> completedReader = new WeakReference<>(null);
  private static final Runnable timeout = () -> {
    LocalPdfs.log("DIAG_TIMEOUT "+diagnosticState());
    if (!inFlight) return;
    skipCurrent("timeout");
  };

  static void init(Context app) {
    OfflineReadQueue.app=app.getApplicationContext();
    prefs = app.getSharedPreferences(PREF, Context.MODE_PRIVATE);
    enabled = prefs.getBoolean("enabled", false);
    String raw = prefs.getString("ids", "");
    ids = raw.isEmpty() ? new String[0] : raw.split("\n");
    cursor = Math.max(0, Math.min(ids.length, prefs.getInt("cursor", 0)));
    status = ids.length == 0 ? "목록을 선택해 주세요." : "재개 대기";
    LocalPdfs.log("DIAG_QUEUE_INIT "+diagnosticState());
  }

  static boolean isEnabled() { return enabled; }
  private static String diagnosticState(){return "cursor="+cursor+"/"+ids.length+" expected="+(cursor<ids.length?ids[cursor]:"none")+" enabled="+enabled+" running="+running+" inFlight="+inFlight+" "+gate.diagnosticState();}

  static void onResumed(Activity host) {
    if (!host.getClass().getName().startsWith("com.scribd.app.") || host.getClass().getName().contains("Splash")) return;
    resumed = new WeakReference<>(host);
    if (running && awaitingHost) MAIN.post(OfflineReadQueue::next);
  }

  static void onPaused(Activity host) {
    if (resumed.get() == host) resumed.clear();
  }

  private static boolean isReader(Activity host) {
    return host != null && host.getClass().getSimpleName().equals("DocumentViewActivity");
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
    if (unique.isEmpty()) throw new java.io.IOException("No valid document IDs in list");
    String raw = android.text.TextUtils.join("\n", unique);
    if (raw.equals(prefs.getString("ids", ""))) {LocalPdfs.log("DIAG_IMPORT_SAME total="+unique.size()+" cursor="+cursor);return;}
    if (!prefs.edit().putString("ids", raw).putInt("cursor", 0).commit())
      throw new java.io.IOException("Cannot persist list");
    ids = raw.split("\n"); cursor = 0; status = "목록 확인 완료";
  }

  private static void start(Activity host) {
    LocalPdfs.log("DIAG_QUEUE_START host="+(host==null?"none":host.getClass().getSimpleName())+" "+diagnosticState());
    if (ids.length == 0 || cursor >= ids.length || inFlight) {LocalPdfs.log("DIAG_QUEUE_START_RETURN "+diagnosticState());return;}
    if (!prefs.edit().putBoolean("enabled", true).commit()) {
      status = "오프라인 모드 저장 실패"; return;
    }
    enabled = true; running = true; awaitingHost = false;
    openCurrent(host);
  }

  private static void openCurrent(Activity host) {
    LocalPdfs.log("DIAG_OPEN_ENTER host="+(host==null?"none":host.getClass().getSimpleName())+" "+diagnosticState());
    if (!running || inFlight) {LocalPdfs.log("DIAG_OPEN_RETURN "+diagnosticState());return;}
    if (cursor >= ids.length) { running = false; status = "열람 목록 완료"; return; }
    if (host == null || host.isFinishing() || host.isDestroyed()) {
      running = false; status = "화면 재개 필요"; return;
    }
    // Public reader navigation only. The original app decides whether content is available.
    Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse("https://www.scribd.com/read/" + ids[cursor]));
    intent.setPackage(host.getPackageName());
    inFlight = true;
    status = "원본 Reader 열람 대기";
    MAIN.removeCallbacks(timeout);
    MAIN.postDelayed(timeout, TIMEOUT_MS);
    gate.begin(Integer.parseInt(ids[cursor]));
    completedReader.clear();
    LocalPdfs.log("QUEUE_OPEN cursor="+cursor+" doc="+ids[cursor]+" host="+host.getClass().getSimpleName());
    try { host.startActivity(intent); LocalPdfs.log("DIAG_OPEN_DISPATCHED "+diagnosticState()); }
    catch (RuntimeException error) {
      LocalPdfs.error("QUEUE_OPEN_FAIL",error);
      skipCurrent("reader-open-failed");
    }
  }

  static void onLoaded(int docId, Activity reader) {
    MAIN.post(() -> {
      LocalPdfs.log("DIAG_QUEUE_LOADED doc="+docId+" "+diagnosticState());
      if(!current(docId)){LocalPdfs.log("DIAG_QUEUE_LOADED_RETURN doc="+docId+" reason=not-current");return;}
      completedReader=new WeakReference<>(reader);
      boolean accepted=gate.reader(docId,gate.generation());
      LocalPdfs.log("DIAG_GATE_READER accepted="+accepted+" "+gate.diagnosticState());
      LocalPdfs.log("QUEUE_READER_READY doc="+docId);
      // Existing-cache reads do not run PdfDownloadWorker. Validate the same file
      // returned by the original reader, then use the common completion function.
      checkCache(docId,"reader-cache");
      completeIfReady(docId);
    });
  }

  static void onCacheCompleted(int docId) {
    MAIN.post(() -> {
      LocalPdfs.log("DIAG_QUEUE_WORKER doc="+docId+" "+diagnosticState());
      if(!current(docId)){LocalPdfs.log("DIAG_QUEUE_WORKER_RETURN doc="+docId+" reason=not-current");return;}
      LocalPdfs.log("QUEUE_WORKER_COMPLETE doc="+docId);
      checkCache(docId,"worker-success");
    });
  }

  private static boolean current(int id) {
    return enabled && inFlight && cursor<ids.length && ids[cursor].equals(Integer.toString(id));
  }

  private static void checkCache(int docId,String origin) {
    final long token=gate.generation();
    LocalPdfs.log("DIAG_CACHE_SUBMIT doc="+docId+" origin="+origin+" generation="+token);
    CHECKER.execute(() -> {
      LocalPdfs.log("DIAG_CACHE_ENTER doc="+docId+" generation="+token);
      try {
        // Verified in classes4.dex: this is the same lookup PDFViewFragment.N0 uses.
        Class<?> lookup=Class.forName("vd6",false,app.getClassLoader());
        File content=(File)lookup.getMethod("r",int.class,Context.class).invoke(null,docId,app);
        long bytes=CacheFiles.checkedLength(content);
        MAIN.post(() -> {
          boolean accepted=current(docId)&&gate.cache(docId,token);
          LocalPdfs.log("DIAG_GATE_CACHE doc="+docId+" accepted="+accepted+" "+diagnosticState());
          if(!accepted)return;
          LocalPdfs.log("QUEUE_CACHE_CONFIRMED doc="+docId+" bytes="+bytes+" source="+origin);
          completeIfReady(docId);
        });
      }catch(Exception error){
        MAIN.post(() -> {
          LocalPdfs.error("DIAG_CACHE_ERROR doc="+docId,error);
          if(!current(docId)||!gate.matches(docId,token)){LocalPdfs.log("DIAG_CACHE_ERROR_RETURN "+diagnosticState());return;}
          LocalPdfs.error("QUEUE_CACHE_CHECK doc="+docId,error);
          skipCurrent("cache-check-failed");
        });
      }
    });
  }

  private static void completeIfReady(int docId) {
    LocalPdfs.log("DIAG_GATE_READY doc="+docId+" "+diagnosticState());
    if(!current(docId)||!gate.ready())return;
    if(!prefs.edit().putInt("cursor",cursor+1).commit()) {
      MAIN.removeCallbacks(timeout); gate.cancel();
      running=false; inFlight=false; status="진행 기록 저장 실패"; return;
    }
    gate.finish(); MAIN.removeCallbacks(timeout);
    cursor++; inFlight=false;
    LocalPdfs.log("QUEUE_COMPLETE doc="+docId+" nextCursor="+cursor);
    status="원본 캐시 확인 완료";
    if(!running||cursor==ids.length){running=false;return;}
    awaitingHost=true;
    MAIN.post(OfflineReadQueue::next);
  }

  static void onUnavailable() {
    final long token=gate.generation();
    MAIN.post(() -> {if(gate.generation()==token)skipCurrent("title-unavailable");});
  }

  static void onDocumentError(int docId) {
    final long token=gate.generation();
    MAIN.post(() -> {
      if(gate.generation()==token&&current(docId))skipCurrent("document-error");
    });
  }

  private static void skipCurrent(String reason) {
    if(!enabled||!running||!inFlight||cursor>=ids.length)return;
    String id=ids[cursor];
    LocalPdfs.log("DIAG_SKIP reason="+reason+" "+diagnosticState());
    // Skipped documents are recorded separately; they are not marked as saved.
    boolean persisted=prefs.edit().putInt("cursor",cursor+1)
      .putString("skipped_"+id,reason).commit();
    MAIN.removeCallbacks(timeout);gate.cancel();inFlight=false;cursor++;
    LocalPdfs.log("QUEUE_SKIP doc="+id+" reason="+reason+" nextCursor="+cursor+" persisted="+persisted);
    status="오류 항목 건너뜀 · 다음 문서 진행";
    Activity host=resumed.get();
    if(isReader(host))completedReader=new WeakReference<>(host);
    if(cursor>=ids.length){running=false;awaitingHost=false;return;}
    awaitingHost=true;MAIN.post(OfflineReadQueue::next);
  }

  /** Start the next public reader request first; no finish -> onResumed event chain. */
  private static void next() {
    if(!running||!awaitingHost||inFlight)return;
    Activity host=resumed.get();
    if(host==null||host.isFinishing()||host.isDestroyed()) {
      status="앱 화면으로 돌아오시면 다음 문서를 엽니다.";return;
    }
    Activity previous=completedReader.get();
    awaitingHost=false;
    openCurrent(host);
    if(inFlight && isReader(previous) && !previous.isFinishing() && !previous.isDestroyed()) {
      try { previous.finish(); }
      catch(RuntimeException error){LocalPdfs.error("QUEUE_READER_FINISH",error);}
    }
  }

  private static void pause() {
    running = false; awaitingHost = false;
    status = inFlight ? "현재 열람 완료 후 일시정지" : "일시정지";
  }

  private static void stop() {
    gate.cancel();
    running = false; awaitingHost = false; inFlight = false;
    MAIN.removeCallbacks(timeout); status = "중지 · 현재 순번 유지";
  }

  private static void resetCursor(){
    if(running||inFlight||prefs==null)return;
    int previous=cursor;
    if(!prefs.edit().putInt("cursor",0).commit()){
      status="진행 순번 초기화 실패";LocalPdfs.log("DIAG_RESET_FAIL old="+previous);return;
    }
    stop(); completedReader.clear(); cursor=0;
    status="진행 순번 초기화 완료 · 시작 대기";
    LocalPdfs.log("DIAG_RESET_CURSOR old="+previous+" new=0 total="+ids.length);
  }

  static void show(Activity host) {
    if (host.isFinishing() || host.isDestroyed() || prefs == null) return;
    LinearLayout layout = new LinearLayout(host); layout.setOrientation(LinearLayout.VERTICAL);
    int p = Math.round(20 * host.getResources().getDisplayMetrics().density);
    layout.setPadding(p,p,p,p);
    TextView count = new TextView(host); count.setTextSize(22);
    ProgressBar progress = new ProgressBar(host, null, android.R.attr.progressBarStyleHorizontal);
    TextView current = new TextView(host), detail = new TextView(host), note = new TextView(host);
    note.setText("원본 캐시 파일과 Reader 완료를 확인한 뒤 다음 문서를 엽니다. 완료 순번은 재시작 후에도 유지됩니다.");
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
    go.setOnClickListener(v -> { if (!running && !inFlight && ids.length > 0) { dialog.dismiss(); start(host); } });
    Button hold = new Button(host); hold.setText("일시정지"); hold.setOnClickListener(v -> pause());
    Button end = new Button(host); end.setText("중지"); end.setOnClickListener(v -> stop());
    Button reset = new Button(host); reset.setText("진행 순번 초기화");
    reset.setOnClickListener(v -> {
      if(running||inFlight)return;
      new AlertDialog.Builder(host).setTitle("진행 순번 초기화")
        .setMessage("목록 순번만 0으로 되돌립니다. 기존 PDF, 저장 기록, 실패 기록 및 PC 전송 기록은 유지합니다.")
        .setNegativeButton("취소",null).setPositiveButton("초기화",(d,w)->resetCursor()).show();
    });
    layout.addView(select); layout.addView(go); layout.addView(hold); layout.addView(end); layout.addView(reset);
    Runnable refresh = new Runnable() {
      public void run() {
        if (!dialog.isShowing() || host.isFinishing() || host.isDestroyed()) return;
        count.setText(cursor + " / " + ids.length + " (" + String.format(java.util.Locale.ROOT,"%.2f", (ids.length == 0 ? 0.0 : cursor * 100.0 / ids.length)) + "%)");
        progress.setMax(ids.length); progress.setProgress(cursor);
        current.setText(cursor < ids.length ? "현재 순번: " + (cursor + 1) + " · ID: " + ids[cursor] : "현재 순번: -");
        detail.setText(status + "\n남은 자료: " + (ids.length-cursor));
        reset.setEnabled(!running && !inFlight && ids.length>0 && cursor>0);
        select.setEnabled(!running && !inFlight); go.setEnabled(!running && !inFlight && ids.length>0 && cursor<ids.length);
        MAIN.postDelayed(this, 1000);
      }
    };
    dialog.setOnDismissListener(d -> MAIN.removeCallbacks(refresh));
    dialog.show(); refresh.run();
  }
}

