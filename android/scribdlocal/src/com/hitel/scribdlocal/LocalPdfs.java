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
    log("INIT Scribd 16.24 local PDF diagnostic 4 sdk="+Build.VERSION.SDK_INT);
    application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks(){
      public void onActivityCreated(Activity a,Bundle b){}
      public void onActivityStarted(Activity a){}
      public void onActivityResumed(Activity a){
        if(a.getClass().getName().startsWith("com.scribd.app.") &&
            !a.getClass().getName().contains("Splash"))
          a.getWindow().getDecorView().post(()->install(a));
      }
      public void onActivityPaused(Activity a){}
      public void onActivityStopped(Activity a){}
      public void onActivitySaveInstanceState(Activity a,Bundle b){}
      public void onActivityDestroyed(Activity a){}
    });
    final Thread.UncaughtExceptionHandler previous=Thread.getDefaultUncaughtExceptionHandler();
    Thread.setDefaultUncaughtExceptionHandler((thread,error)->{
      log("CRASH "+thread.getName()+" "+android.util.Log.getStackTraceString(error));
      if(previous!=null)previous.uncaughtException(thread,error);
      else {android.os.Process.killProcess(android.os.Process.myPid());System.exit(10);}
    });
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
      bar.addView(local);bar.addView(logs);
      int margin=Math.round(78*a.getResources().getDisplayMetrics().density);
      FrameLayout.LayoutParams params=new FrameLayout.LayoutParams(-2,-2,Gravity.BOTTOM|Gravity.END);
      params.bottomMargin=margin;content.addView(bar,params);
      log("UI "+a.getClass().getSimpleName());
    } catch(Throwable t){error("UI",t);}
  }
  public static void stageFile(Object fragment,File file){stage(fragment,file,null);}
  public static void stageProvider(Object fragment,Object provider){stage(fragment,null,provider);}
  private static void stage(Object fragment,File file,Object provider){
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
    final Source source;
    synchronized(SOURCES){source=SOURCES.remove(fragment);}
    if(source==null||app==null)return;
    synchronized(ACTIVE){if(!ACTIVE.add(source.id))return;}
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
      WRITER.execute(()->{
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
        }
      });
    }catch(Throwable t){
      if(isolated!=null)try{isolated.getClass().getMethod("release").invoke(isolated);}catch(Throwable ignored){}
      synchronized(ACTIVE){ACTIVE.remove(source.id);}error("SAVE_SETUP",t);
    }
  }
  /** Observe only failed document-download responses, without consuming the original body. */
  public static void downloadResponse(Object response){
    try{
      Class<?> type=response.getClass();
      Object request=type.getMethod("request").invoke(response);
      Object url=request.getClass().getMethod("url").invoke(request);
      String host=(String)url.getClass().getMethod("host").invoke(url);
      String path=(String)url.getClass().getMethod("encodedPath").invoke(url);
      if(!"api.scribd.com".equals(host)||!"/api/v2/documents/download".equals(path))return;
      int status=((Number)type.getMethod("code").invoke(response)).intValue();
      log("PDF_HTTP status="+status);
      if(status<400)return;
      Object peek=type.getMethod("peekBody",long.class).invoke(response,8192L);
      String body=(String)Class.forName("okhttp3.ResponseBody").getMethod("string").invoke(peek);
      try{
        org.json.JSONObject json=new org.json.JSONObject(body);
        logErrorFields(json,"",0);
      }catch(org.json.JSONException badJson){log("PDF_HTTP_ERROR non_json_body bytes="+body.length());}
      toast("PDF 요청 실패 ("+status+") · 로그를 확인해 주세요.");
    }catch(Throwable t){log("PDF_HTTP_DIAGNOSTIC "+t.getClass().getSimpleName());}
  }
  private static void logErrorFields(org.json.JSONObject obj,String prefix,int depth){
    if(depth>2)return;
    String[] fields={"response","data","error","errors","code","error_code","message","error_message","description","detail","reason","status"};
    for(String field:fields){
      Object value=obj.opt(field);if(value==null||value==org.json.JSONObject.NULL)continue;
      if(value instanceof org.json.JSONObject){logErrorFields((org.json.JSONObject)value,prefix+field+".",depth+1);continue;}
      if(value instanceof org.json.JSONArray){
        org.json.JSONArray list=(org.json.JSONArray)value;
        for(int i=0;i<Math.min(list.length(),4);i++){
          Object entry=list.opt(i);
          if(entry instanceof org.json.JSONObject)logErrorFields((org.json.JSONObject)entry,prefix+field+"["+i+"].",depth+1);
          else if(entry instanceof String)log("PDF_HTTP_ERROR "+prefix+field+"="+safeServerMessage((String)entry));
        }
      }else if(value instanceof String||value instanceof Number||value instanceof Boolean)
        log("PDF_HTTP_ERROR "+prefix+field+"="+safeServerMessage(String.valueOf(value)));
    }
  }
  private static String safeServerMessage(String text){
    text=text.replaceAll("https?://[^\\s]+","[URL]")
      .replaceAll("(?i)(bearer|token|password|cookie|authorization|uahk|secret|api_key)[\\s:=]+[^\\s,;]+","$1=[REDACTED]")
      .replaceAll("[A-Za-z0-9_+/=-]{24,}","[REDACTED]")
      .replaceAll("[\\r\\n]"," ");
    return text.substring(0,Math.min(text.length(),600));
  }
  private static Uri publish(Source source,File file)throws Exception{
    SharedPreferences prefs=app.getSharedPreferences(PREFS,0);
    String previous=prefs.getString("doc_"+source.id,null);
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
      prefs.edit().putString("doc_"+source.id,uri.toString()).putString("last_uri",uri.toString()).apply();
      if(previous!=null&&!previous.equals(uri.toString()))try{resolver.delete(Uri.parse(previous),null,null);}catch(Exception ignored){}
      return uri;
    }finally{if(!complete)resolver.delete(uri,null,null);}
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
      if(file.length()>1048576){File old=new File(app.getFilesDir(),"scribd_local.previous.log");old.delete();file.renameTo(old);}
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
