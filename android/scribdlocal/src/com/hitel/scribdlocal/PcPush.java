package com.hitel.scribdlocal;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import java.io.IOException;
import java.io.InputStream;
import java.util.*;
import java.util.concurrent.*;

/** Independent post-publication outbox. No reader policy/cursor changes. */
final class PcPush {
  private static final String PENDING="pc_pending_", SENT="pc_sent_";
  private static final ScheduledExecutorService IO=Executors.newSingleThreadScheduledExecutor();
  private static final Map<Integer,String> pending=new LinkedHashMap<>();
  private static final Map<Integer,String> parked=new HashMap<>();
  private static final Set<Integer> sent=new HashSet<>();
  private static Context app;
  private static SharedPreferences prefs;
  private static ScheduledFuture<?> scheduled;
  private static boolean draining;
  private static String status="PC 전송 대기";

  static synchronized void init(Context context){
    if(app!=null)return;
    app=context.getApplicationContext();
    prefs=app.getSharedPreferences(LocalPdfs.PREFS,Context.MODE_PRIVATE);
    load();schedule(0);
  }
  private static void load(){
    pending.clear();sent.clear();
    for(Map.Entry<String,?> e:prefs.getAll().entrySet()){
      try{
        String key=e.getKey();
        if(key.startsWith(PENDING)&&e.getValue() instanceof String)
          pending.put(Integer.parseInt(key.substring(PENDING.length())),(String)e.getValue());
        else if(key.startsWith(SENT)&&e.getValue() instanceof String)
          sent.add(Integer.parseInt(key.substring(SENT.length())));
      }catch(NumberFormatException ignored){}
    }
  }
  private static String item(Uri uri,long bytes){return bytes+"\n"+uri;}
  static synchronized void recordPublished(SharedPreferences storage,int id,Uri uri,long bytes){
    if(!storage.edit().putString("doc_"+id,uri.toString()).putString("last_uri",uri.toString())
        .putString(PENDING+id,item(uri,bytes)).commit())
      LocalPdfs.log("PC_QUEUE_PERSIST_FAIL doc="+id+" local file retained");
  }
  static synchronized void saved(int id,Uri uri,long bytes){
    if(prefs==null)return;
    String raw=item(uri,bytes);
    pending.put(id,raw);parked.remove(id);
    if(!prefs.edit().putString(PENDING+id,raw).commit())
      LocalPdfs.log("PC_QUEUE_PERSIST_RETRY_FAIL doc="+id);
    LocalPdfs.log("PC_QUEUED doc="+id+" bytes="+bytes);
    schedule(0);
  }
  private static synchronized void schedule(long seconds){
    if(draining||pending.isEmpty())return;
    if(scheduled!=null&&!scheduled.isDone()){
      if(seconds!=0)return;
      scheduled.cancel(false);
    }
    scheduled=IO.schedule(PcPush::drain,seconds,TimeUnit.SECONDS);
  }
  private static void drain(){
    List<Map.Entry<Integer,String>> batch;
    synchronized(PcPush.class){
      scheduled=null;draining=true;
      batch=new ArrayList<>(new LinkedHashMap<>(pending).entrySet());
    }
    boolean retry=false;
    try{
      for(Map.Entry<Integer,String> entry:batch){
        int id=entry.getKey();String raw=entry.getValue();
        synchronized(PcPush.class){
          if(!raw.equals(pending.get(id))||raw.equals(parked.get(id)))continue;
        }
        try{
          int sep=raw.indexOf('\n');
          if(sep<1)throw new IOException("PC_INVALID_SOURCE");
          long size=Long.parseLong(raw.substring(0,sep));
          Uri uri=Uri.parse(raw.substring(sep+1));
          try(InputStream check=app.getContentResolver().openInputStream(uri)){
            if(check==null||check.read()<0)throw new IOException("PC_SOURCE_MISSING");
          }catch(java.io.FileNotFoundException e){throw new IOException("PC_SOURCE_MISSING",e);}
          byte[] hash=null;
          for(int attempt=1;attempt<=2;attempt++){
            try{
              state("문서 "+id+" · PC 전송 "+attempt+"/2");
              LocalPdfs.log("PC_TRANSFER_ATTEMPT doc="+id+" attempt="+attempt+" deadline_ms="+PcWire.deadlineFor(size));
              hash=PcWire.push(id,size,()->app.getContentResolver().openInputStream(uri),
                 "127.0.0.1",8765,PcWire.deadlineFor(size));
              break;
            }catch(IOException e){
              LocalPdfs.error("PC_TRANSFER_FAIL doc="+id+" attempt="+attempt,e);
              if(attempt==2||permanent(e))throw e;
              Thread.sleep(1000);
            }
          }
          synchronized(PcPush.class){
            SharedPreferences.Editor edit=prefs.edit().putString(SENT+id,PcWire.hex(hash));
            boolean current=raw.equals(prefs.getString(PENDING+id,null));
            if(current)edit.remove(PENDING+id);
            if(!edit.commit()){
              if(current)prefs.edit().putString(PENDING+id,raw).commit();
              throw new IOException("PC_SUCCESS_RECORD_FAILED");
            }
            sent.add(id);
            if(raw.equals(pending.get(id)))pending.remove(id);
            parked.remove(id);
          }
          state("문서 "+id+" · PC 저장 확인 완료");
          LocalPdfs.log("PC_SAVED doc="+id+" sha256="+PcWire.hex(hash));
        }catch(Exception e){
          LocalPdfs.error("PC_PENDING doc="+id,e);
          state("문서 "+id+" · PC 전송 실패 / 로컬 파일 유지");
          if(permanent(e)){
            synchronized(PcPush.class){if(raw.equals(pending.get(id)))parked.put(id,raw);}
          }else{
            retry=true;
            if(e.getMessage()!=null&&e.getMessage().startsWith("PC_CONNECT_FAILED"))break;
          }
        }
      }
    }finally{
      synchronized(PcPush.class){
        draining=false;
        boolean eligible=false;
        for(Map.Entry<Integer,String> e:pending.entrySet())
          if(!e.getValue().equals(parked.get(e.getKey()))){eligible=true;break;}
        if(eligible)schedule(retry?60:0);
      }
    }
  }
  private static boolean permanent(Exception e){
    String m=e.getMessage();if(m==null)return false;
    return m.startsWith("PC_NACK")||m.startsWith("PC_SOURCE_")||m.startsWith("PC_INVALID_SOURCE")
        ||m.startsWith("PC_ACK_INVALID_STATUS")||m.startsWith("PC_ACK_HASH_MISMATCH");
  }
  private static synchronized void state(String value){status=value;}
  static void show(Activity host){
    String message;
    synchronized(PcPush.class){
      message=status+"\nPC 저장 확인: "+sent.size()+"\n미전송: "+pending.size()+
        "\n수동 확인 필요: "+parked.size()+"\n저장 위치: D:\\Scribd\nUSB 포트: 8765";
    }
    new AlertDialog.Builder(host).setTitle("Scribd PC 전송").setMessage(message)
      .setPositiveButton("미전송 재시도",(d,w)->{
        synchronized(PcPush.class){
          if(draining){LocalPdfs.toast("현재 전송이 끝난 후 다시 눌러 주세요.");return;}
          if(prefs!=null){load();parked.clear();schedule(0);}
        }
      }).setNegativeButton("닫기",null).show();
  }
}
