package com.hitel.scribdlocal;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import java.io.IOException;
import java.util.*;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/** Durable, separate transfer queue. Never changes reader cursor or deletes PDFs. */
final class PcPush {
  private static final ExecutorService IO=Executors.newSingleThreadExecutor();
  private static final Set<String> attempted=new HashSet<>();
  private static Context app;
  private static SharedPreferences prefs;
  private static boolean draining;
  private static String status="PC 전송 대기";
  static synchronized void init(Context context) {
    app=context.getApplicationContext();
    prefs=app.getSharedPreferences("hitel_scribd_pc_push_v1",Context.MODE_PRIVATE);
    schedule();
  }
  // Called on the existing PDF writer, after publication and its SAVE_OK message.
  static synchronized void saved(int id,Uri uri,long bytes) {
    try {
      String item=new JSONObject().put("id",id).put("uri",uri.toString()).put("bytes",bytes).toString();
      if(!prefs.edit().putString("pending_"+id,item).commit())throw new IOException("PC_QUEUE_RECORD_FAILED");
      LocalPdfs.log("PC_QUEUED doc="+id+" bytes="+bytes);
      schedule();
    } catch(Exception e) {status="PC 전송 등록 실패 · 로컬 파일 유지";LocalPdfs.error("PC_QUEUE_FAIL doc="+id,e);}
  }
  private static synchronized void schedule() {
    if(draining)return;
    draining=true;IO.execute(PcPush::drain);
  }
  private static synchronized String take() {
    for(Map.Entry<String,?> e:new TreeMap<String,Object>(prefs.getAll()).entrySet()) {
      if(e.getKey().startsWith("pending_")&&e.getValue() instanceof String) {
        String raw=(String)e.getValue();
        if(attempted.add(raw))return raw;
      }
    }
    draining=false;return null;
  }
  private static void drain() {
    for(String raw;(raw=take())!=null;) {
      int id=0;
      try {
        JSONObject job=new JSONObject(raw);id=job.getInt("id");
        final Uri uri=Uri.parse(job.getString("uri"));long size=job.getLong("bytes");
        byte[] hash=null;
        for(int attempt=1;attempt<=2;attempt++) {
          // Missing files are not network failures and must not open a PC socket.
          try(java.io.InputStream check=app.getContentResolver().openInputStream(uri)) {
            if(check==null||check.read()<0)throw new IOException("PC_SOURCE_MISSING");
          }
          state("문서 "+id+" · PC 전송 "+attempt+"/2");
          LocalPdfs.log("PC_TRANSFER_ATTEMPT doc="+id+" attempt="+attempt);
          try {
            hash=PcWire.push(id,size,()->app.getContentResolver().openInputStream(uri),"127.0.0.1",8765,120000);
            break;
          }catch(Exception e) {
            LocalPdfs.error("PC_TRANSFER_FAIL doc="+id+" attempt="+attempt,e);
            if(attempt==2)throw e;
            Thread.sleep(1000);
          }
        }
        synchronized(PcPush.class) {
          // A newer publication of the same document retains its own queue entry.
          SharedPreferences.Editor edit=prefs.edit().putString("sent_"+id,PcWire.hex(hash));
          if(raw.equals(prefs.getString("pending_"+id,null)))edit.remove("pending_"+id);
          if(!edit.commit())throw new IOException("PC_SUCCESS_RECORD_FAILED");
          status="문서 "+id+" · PC 저장 확인 완료";
        }
        LocalPdfs.log("PC_SAVED doc="+id+" sha256="+PcWire.hex(hash));
      }catch(Exception e) {
        state("문서 "+id+" · PC 전송 실패 / 로컬 파일 유지");
        LocalPdfs.error("PC_PENDING doc="+id,e);
      }
    }
  }
  private static synchronized void state(String text){status=text;}
  static void show(Activity host) {
    final String report;
    synchronized(PcPush.class) {
      int pending=0,sent=0;
      for(String key:prefs.getAll().keySet()){if(key.startsWith("pending_"))pending++;if(key.startsWith("sent_"))sent++;}
      report=status+"\nPC 저장 확인 기록: "+sent+"\n미전송 기록: "+pending
        +"\n\n저장 위치: D:\\Scribd\nADB 포트: 8765\n스마트폰 PDF는 삭제하지 않습니다.";
    }
    new AlertDialog.Builder(host).setTitle("Scribd PC 전송").setMessage(report)
      .setPositiveButton("미전송 재시도",(d,w)->{
        synchronized(PcPush.class) {
          if(draining){LocalPdfs.toast("현재 전송이 끝난 후 다시 눌러 주세요.");return;}
          attempted.clear();schedule();
        }
      }).setNegativeButton("닫기",null).show();
  }
}
