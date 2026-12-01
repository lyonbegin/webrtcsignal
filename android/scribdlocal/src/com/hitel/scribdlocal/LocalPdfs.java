package com.hitel.scribdlocal;

import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.pdf.PdfRenderer;
import android.net.Uri;
import android.os.*;
import android.provider.MediaStore;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;

/** Additive hooks for Scribd 16.24; the original viewer owns authentication and loading. */
public final class LocalPdfs {
  static final String TAG="ScribdLocal";
  static final String PREFS="hitel_scribd_local_v1";
  static final String FOLDER="Download/Scribd-Local/";
  static final Handler MAIN=new Handler(Looper.getMainLooper());
  private static final ExecutorService WRITER=Executors.newSingleThreadExecutor();
  private static final Map<Object,Source> SOURCES=new WeakHashMap<>();
  private static final Set<Integer> ACTIVE=new HashSet<>();
  private static volatile Context app;
  private static final class Source {
    final int id; final String title; final File file; final Object provider;
    Source(int id,String title,File file,Object provider){this.id=id;this.title=title;this.file=file;this.provider=provider;}
  }
  public static synchronized void init(Application application) {
    if(app!=null)return;
    app=application.getApplicationContext();
    OfflineReadQueue.init(app);
    log("INIT Scribd 16.24 local PDF build 1");
    application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks(){
      public void onActivityCreated(Activity a,Bundle b){activityTrace("CREATED",a);}
      public void onActivityStarted(Activity a){activityTrace("STARTED",a);}
      public void onActivityResumed(Activity a){
        activityTrace("RESUMED",a);
        OfflineReadQueue.onResumed(a);
        if(a.getClass().getName().startsWith("com.scribd.app.") &&
            !a.getClass().getName().contains("Splash"))
          a.getWindow().getDecorView().post(()->install(a));
      }
      public void onActivityPaused(Activity a){activityTrace("PAUSED",a);OfflineReadQueue.onPaused(a);}
      public void onActivityStopped(Activity a){activityTrace("STOPPED",a);}
      public void onActivitySaveInstanceState(Activity a,Bundle b){activityTrace("SAVE_STATE",a);}
      public void onActivityDestroyed(Activity a){activityTrace("DESTROYED",a);}
    });
    final Thread.UncaughtExceptionHandler previous=Thread.getDefaultUncaughtExceptionHandler();
    Thread.setDefaultUncaughtExceptionHandler((thread,error)->{
      log("CRASH "+thread.getName()+" "+android.util.Log.getStackTraceString(error));
      if(previous!=null)previous.uncaughtException(thread,error);
      else {android.os.Process.killProcess(android.os.Process.myPid());System.exit(10);}
    });
    log("LOCAL_ONLY_INIT PC transfer disabled");
  }
  private static void activityTrace(String event,Activity a){
    try{String name=a.getClass().getSimpleName();Intent i=a.getIntent();
      log("DIAG_ACTIVITY "+event+" class="+name+" instance="+Integer.toHexString(System.identityHashCode(a))+" finishing="+a.isFinishing()+" action="+(i==null?"none":i.getAction())+" hasData="+(i!=null&&i.getData()!=null));
    }catch(Throwable t){error("DIAG_ACTIVITY_ERROR",t);}
  }
  private static void install(Activity a){
    try {
      if(a.isFinishing()||a.isDestroyed())return;
      FrameLayout content=a.findViewById(android.R.id.content);
      if(content==null||content.findViewWithTag(TAG)!=null)return;
      LinearLayout bar=new LinearLayout(a);bar.setTag(TAG);bar.setOrientation(LinearLayout.HORIZONTAL);
      bar.setBackgroundColor(Color.argb(225,22,44,50));
      Button local=new Button(a);local.setText("로컬 열람");local.setTextSize(12);
      local.setOnClickListener(v->a.startActivity(new Intent(a,LocalPdfActivity.class).putExtra("pick",true)));
      Button logs=new Button(a);logs.setText("로그");logs.setTextSize(12);logs.setOnClickListener(v->showLogs(a));
      Button progress=new Button(a);progress.setText("로컬");progress.setTextSize(12);
      progress.setOnClickListener(v->OfflineReadQueue.show(a));
      bar.addView(progress);bar.addView(local);bar.addView(logs);
      int margin=Math.round(78*a.getResources().getDisplayMetrics().density);
      FrameLayout.LayoutParams params=new FrameLayout.LayoutParams(-2,-2,Gravity.BOTTOM|Gravity.END);
      params.bottomMargin=margin;content.addView(bar,params);
      log("UI "+a.getClass().getSimpleName());
    } catch(Throwable t){error("UI",t);}
  }
  /** Read-only status of existing local records; no document opening or copying. */
  private static void showLocalProgress(Activity host){
    if(host.isFinishing()||host.isDestroyed()||app==null)return;
    LinearLayout layout=new LinearLayout(host);
    layout.setOrientation(LinearLayout.VERTICAL);
    int pad=Math.round(20*host.getResources().getDisplayMetrics().density);
    layout.setPadding(pad,pad,pad,pad);
    TextView count=new TextView(host);count.setTextSize(20);
    TextView state=new TextView(host);state.setTextSize(15);
    TextView note=new TextView(host);note.setTextSize(13);
    note.setText("선별 목록 7,074건과의 대조는 미구현입니다. 저장 기록 수는 실제 파일 수와 다를 수 있습니다.");
    layout.addView(count);layout.addView(state);layout.addView(note);
    AlertDialog dialog=new AlertDialog.Builder(host).setTitle("로컬 진행 상황")
      .setView(layout).setPositiveButton("닫기",null).create();
    SharedPreferences prefs=app.getSharedPreferences(PREFS,0);
    Runnable refresh=new Runnable(){
      public void run(){
        if(!dialog.isShowing()||host.isFinishing()||host.isDestroyed()){
          if(dialog.isShowing())dialog.dismiss();
          return;
        }
        int saved=0;
        for(Map.Entry<String,?> entry:prefs.getAll().entrySet())
          if(entry.getKey().startsWith("doc_") && entry.getValue() instanceof String) saved++;
        int active;
        synchronized(ACTIVE){active=ACTIVE.size();}
        count.setText("저장 완료 기록: "+saved+"건");
        state.setText("현재 기존 저장 작업: "+active+"건");
        MAIN.postDelayed(this,1000);
      }
    };
    dialog.setOnDismissListener(d->MAIN.removeCallbacks(refresh));
    dialog.show();refresh.run();
  }
  public static void stageFile(Object fragment,File file){stage(fragment,file,null);}
  public static void stageProvider(Object fragment,Object provider){stage(fragment,null,provider);}
  private static String fragmentTag(Object fragment){return fragment==null?"null":fragment.getClass().getSimpleName()+"@"+Integer.toHexString(System.identityHashCode(fragment));}
  private static void stage(Object fragment,File file,Object provider){
    log("DIAG_STAGE_ENTER fragment="+fragmentTag(fragment)+" filePresent="+(file!=null)+" providerPresent="+(provider!=null));
    try {
      int id=fragment.getClass().getField("H").getInt(fragment);
      Activity host=(Activity)fragment.getClass().getMethod("getActivity").invoke(fragment);
      String title=host==null?null:host.getIntent().getStringExtra("title");
      if(title==null||title.trim().isEmpty())title="Scribd_"+id;
      synchronized(SOURCES){SOURCES.put(fragment,new Source(id,title,file,provider));}
      log("STAGED doc="+id+" source="+(provider==null?"file":"original-provider"));
    }catch(Throwable t){error("STAGE",t);}
  }
  /** Called only after PSPDFKit reports the original PDF has loaded successfully. */
  public static void loaded(Object fragment){
    log("DIAG_LOADED_ENTER fragment="+fragmentTag(fragment));
    // Queue notification must not depend on the separate export's SOURCES/ACTIVE maps.
    readerLoaded(fragment);
    final Source source;
    synchronized(SOURCES){source=SOURCES.remove(fragment);}
    log("DIAG_LOADED_SOURCE fragment="+fragmentTag(fragment)+" doc="+(source==null?"none":source.id)+" appReady="+(app!=null));
    if(source==null||app==null){log("DIAG_LOADED_RETURN reason="+(source==null?"source-null":"app-null"));return;}
    synchronized(ACTIVE){if(!ACTIVE.add(source.id)){log("DIAG_LOADED_RETURN doc="+source.id+" reason=already-active");return;}}
    Object isolated=null;
    try {
      if(source.provider!=null){
        // An independent original provider prevents concurrent file-position and
        // byte-buffer access with the viewer. Its key is never logged or persisted.
        Class<?> type=source.provider.getClass();
        byte[] key=((byte[])type.getField("d").get(source.provider)).clone();
        int id=type.getField("c").getInt(source.provider);
        isolated=type.getConstructor(byte[].class,int.class).newInstance(key,id);
      }
      final Object reader=isolated;
      log("DIAG_WRITER_SUBMIT doc="+source.id);
      WRITER.execute(()->{
        log("DIAG_WRITER_ENTER doc="+source.id);
        File temp=null;
        try {
          temp=File.createTempFile("scribd-local-", ".part",app.getCacheDir());
          long expected;
          log("SAVE_BEGIN doc="+source.id);
          try(FileOutputStream out=new FileOutputStream(temp)){
            if(reader==null){
              if(source.file==null)throw new IOException("source file missing");
              try(FileInputStream in=new FileInputStream(source.file)){
                expected=in.getChannel().size();byte[] buffer=new byte[65536];int n;
                while((n=in.read(buffer))!=-1)out.write(buffer,0,n);
              }
            }else{
              expected=((Number)reader.getClass().getMethod("getSize").invoke(reader)).longValue();
              if(expected<=0)throw new IOException("empty provider");
              Method read=reader.getClass().getMethod("read",long.class,long.class);
              for(long offset=0;offset<expected;){
                int amount=(int)Math.min(65536L,expected-offset);
                byte[] bytes=(byte[])read.invoke(reader,(long)amount,offset);
                if(bytes==null||bytes.length!=amount)throw new IOException("short provider read");
                out.write(bytes);offset+=bytes.length;
              }
            }
            out.getFD().sync();
          }
          if(temp.length()!=expected||expected<5)throw new IOException("incomplete PDF");
          try(FileInputStream in=new FileInputStream(temp)){
            byte[] magic=new byte[5];
            if(in.read(magic)!=5||!Arrays.equals(magic,new byte[]{37,80,68,70,45}))throw new IOException("PDF header missing");
          }
          int pages;
          try(ParcelFileDescriptor fd=ParcelFileDescriptor.open(temp,ParcelFileDescriptor.MODE_READ_ONLY);
              PdfRenderer pdf=new PdfRenderer(fd)){
            pages=pdf.getPageCount();if(pages<1)throw new IOException("PDF has no pages");
          }
          log("DIAG_VALIDATION_OK doc="+source.id+" bytes="+expected+" pages="+pages);
          Uri published=publish(source,temp);
          log("SAVE_OK doc="+source.id+" bytes="+expected+" pages="+pages+" uri="+published);
          toast("Scribd-Local 폴더에 저장했습니다.");
        }catch(Throwable t){error("SAVE_FAIL doc="+source.id,t);toast("PDF 저장 실패 · 로그를 확인해 주세요.");}
        finally{
          if(temp!=null)temp.delete();
          if(reader!=null){
            try{reader.getClass().getMethod("release").invoke(reader);}catch(Throwable ignored){}
            try{Arrays.fill((byte[])reader.getClass().getField("d").get(reader),(byte)0);}catch(Throwable ignored){}
          }
          synchronized(ACTIVE){ACTIVE.remove(source.id);}
          log("DIAG_WRITER_EXIT doc="+source.id);
        }
      });
    }catch(Throwable t){
      if(isolated!=null)try{isolated.getClass().getMethod("release").invoke(isolated);}catch(Throwable ignored){}
      synchronized(ACTIVE){ACTIVE.remove(source.id);}error("SAVE_SETUP",t);
    }
  }
  /** Additive worker-success hook; the original worker's result is unchanged. */
  public static void onCacheCompleted(int documentId){
    try { OfflineReadQueue.onCacheCompleted(documentId); }
    catch(Throwable t){error("CACHE_CALLBACK",t);}
  }
  public static void onUnavailable(){
    try { OfflineReadQueue.onUnavailable(); }catch(Throwable t){error("QUEUE_UNAVAILABLE",t);}
  }
  public static void onReaderMessage(Object message){
    if(!(message instanceof Enum))return;
    String name=((Enum<?>)message).name();
    if(name.equals("DEEPLINK_DOCUMENT_DELETED")||name.equals("READER_FAILED_TO_LOAD")||
       name.equals("SOMETHING_WENT_WRONG")||name.equals("REDOWNLOADING_FAILURE")||
       name.equals("UNLOCK_GENERIC_ERROR")||name.startsWith("DOCUMENT_REDEEM_")&&name.endsWith("FAILURE"))
      onUnavailable();
  }
  public static void onDocumentError(int documentId){
    try { OfflineReadQueue.onDocumentError(documentId); }catch(Throwable t){error("QUEUE_ERROR",t);}
  }
  private static void readerLoaded(Object fragment){
    log("DIAG_READER_CALLBACK_ENTER fragment="+fragmentTag(fragment)+" enabled="+OfflineReadQueue.isEnabled());
    if(!OfflineReadQueue.isEnabled()){log("DIAG_READER_CALLBACK_RETURN reason=disabled");return;}
    try {
      int id=fragment.getClass().getField("H").getInt(fragment);
      Activity reader=(Activity)fragment.getClass().getMethod("getActivity").invoke(fragment);
      log("DIAG_READER_CALLBACK doc="+id+" host="+(reader==null?"null":reader.getClass().getSimpleName()));
      OfflineReadQueue.onLoaded(id,reader);
    }catch(Throwable t){error("READER_CALLBACK",t);}
  }
  private static Uri publish(Source source,File file)throws Exception{
    log("DIAG_PUBLISH_ENTER doc="+source.id+" bytes="+file.length());
    SharedPreferences prefs=app.getSharedPreferences(PREFS,0);
    String title=source.title.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]","_").trim();
    if(title.length()>100)title=title.substring(0,100);
    if(title.isEmpty())title="Scribd";
    ContentValues values=new ContentValues();
    values.put(MediaStore.MediaColumns.DISPLAY_NAME,title+"_"+source.id+".pdf");
    values.put(MediaStore.MediaColumns.MIME_TYPE,"application/pdf");
    values.put(MediaStore.MediaColumns.RELATIVE_PATH,FOLDER);
    values.put(MediaStore.MediaColumns.IS_PENDING,1);
    ContentResolver resolver=app.getContentResolver();
    Uri uri=resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI,values);
    log("DIAG_PUBLISH_INSERT doc="+source.id+" success="+(uri!=null));
    if(uri==null)throw new IOException("cannot create Downloads file");
    boolean complete=false;
    try{
      try(InputStream in=new FileInputStream(file);OutputStream out=resolver.openOutputStream(uri,"w")){
        if(out==null)throw new IOException("cannot write Downloads file");
        byte[] buffer=new byte[65536];int count;while((count=in.read(buffer))!=-1)out.write(buffer,0,count);
      }
      values.clear();values.put(MediaStore.MediaColumns.IS_PENDING,0);
      if(resolver.update(uri,values,null,null)!=1)throw new IOException("cannot publish PDF");
      complete=true;
      log("DIAG_PUBLISH_COMMIT doc="+source.id);
      if(!prefs.edit().putString("doc_"+source.id,uri.toString()).putString("last_uri",uri.toString()).commit())
        log("LOCAL_RECORD_PERSIST_FAIL doc="+source.id+" local file retained");
      return uri;
    }finally{log("DIAG_PUBLISH_EXIT doc="+source.id+" complete="+complete);if(!complete)resolver.delete(uri,null,null);}
  }
  static void toast(String text){MAIN.post(()->Toast.makeText(app,text,Toast.LENGTH_LONG).show());}
  static void error(String stage,Throwable error){
    Throwable root=error instanceof InvocationTargetException?((InvocationTargetException)error).getTargetException():error;
    log(stage+" "+root.getClass().getName()+": "+root.getMessage());
  }
  static synchronized void log(String text){
    android.util.Log.i(TAG,text);
    if(app==null)return;
    try{
      File file=new File(app.getFilesDir(),"scribd_local.log");
      if(file.length()>8388608){File old=new File(app.getFilesDir(),"scribd_local.previous.log");old.delete();file.renameTo(old);}
      try(FileOutputStream out=new FileOutputStream(file,true)){
        out.write((new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS",Locale.ROOT).format(new Date())+" "+text+"\n").getBytes("UTF-8"));
      }
    }catch(Exception ignored){}
  }
  static String logs(){
    if(app==null)return "Scribd local logs unavailable";
    try(FileInputStream in=new FileInputStream(new File(app.getFilesDir(),"scribd_local.log"));ByteArrayOutputStream out=new ByteArrayOutputStream()){
      byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1)out.write(b,0,n);return out.toString("UTF-8");
    }catch(Exception e){return "아직 로그가 없습니다.";}
  }
  static void showLogs(Activity host){
    String text=logs();TextView view=new TextView(host);view.setText(text);view.setTextIsSelectable(true);view.setTextSize(11);view.setPadding(16,16,16,16);
    ScrollView scroll=new ScrollView(host);scroll.addView(view);
    new AlertDialog.Builder(host).setTitle("Scribd 16.24 · 로컬 PDF 로그").setView(scroll)
      .setPositiveButton("복사",(d,w)->{
        ((ClipboardManager)host.getSystemService(Context.CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("Scribd_Local_Log",text));
        Toast.makeText(host,"로그를 복사했습니다.",Toast.LENGTH_SHORT).show();
      }).setNegativeButton("닫기",null).show();
  }
}

