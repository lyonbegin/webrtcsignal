package com.hitel.scribdlocal;

import android.app.Activity;
import android.content.*;
import android.database.Cursor;
import android.graphics.*;
import android.graphics.pdf.PdfRenderer;
import android.net.Uri;
import android.os.*;
import android.provider.*;
import android.view.Gravity;
import android.widget.*;
import java.io.*;
import java.util.concurrent.*;

/** Android system picker followed by a local PDF reader; no network request. */
public final class LocalPdfActivity extends Activity {
  private static final int PICK=1624, PICK_LIST=1625;
  private final ExecutorService worker=Executors.newSingleThreadExecutor();
  private final Handler main=new Handler(Looper.getMainLooper());
  private Uri selected,cachedUri;
  private File cache;
  private int page,generation;
  private boolean picking,dead,listMode;
  private ImageView image;
  private TextView title,counter;
  private Button previous,next;
  private Bitmap shown;
  public void onCreate(Bundle state){
    super.onCreate(state);
    listMode=getIntent().getBooleanExtra("offline_list",false);
    if(listMode){
      if(state==null){
        Intent list=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("text/plain");
        list.putExtra(Intent.EXTRA_LOCAL_ONLY,true);
        try{startActivityForResult(list,PICK_LIST);}catch(RuntimeException e){LocalPdfs.error("OFFLINE_LIST_PICK",e);finish();}
      }
      return;
    }
    if(state!=null){String uri=state.getString("uri");selected=uri==null?null:Uri.parse(uri);page=state.getInt("page");picking=state.getBoolean("picking");}
    LinearLayout root=new LinearLayout(this);root.setOrientation(LinearLayout.VERTICAL);root.setBackgroundColor(Color.WHITE);
    LinearLayout bar=new LinearLayout(this);bar.setGravity(Gravity.CENTER_VERTICAL);
    bar.addView(button("PDF 선택",()->pick()));bar.addView(button("로그",()->LocalPdfs.showLogs(this)));
    title=new TextView(this);title.setTextSize(14);title.setTextColor(Color.BLACK);title.setPadding(12,6,12,6);
    root.addView(bar);root.addView(title);
    image=new ImageView(this);image.setBackgroundColor(Color.LTGRAY);image.setScaleType(ImageView.ScaleType.FIT_CENTER);
    image.setContentDescription("로컬 PDF 페이지");root.addView(image,new LinearLayout.LayoutParams(-1,0,1));
    LinearLayout nav=new LinearLayout(this);nav.setGravity(Gravity.CENTER);
    previous=button("이전",()->{if(page>0){page--;render();}});
    next=button("다음",()->{page++;render();});
    counter=new TextView(this);counter.setTextColor(Color.BLACK);counter.setPadding(20,8,20,8);
    nav.addView(previous);nav.addView(counter);nav.addView(next);root.addView(nav);
    setContentView(root);previous.setEnabled(false);next.setEnabled(false);
    if(selected!=null)render();
    else {title.setText("Download / Scribd-Local");counter.setText("PDF를 선택해 주세요.");if(state==null)pick();}
  }
  private Button button(String text,Runnable action){Button b=new Button(this);b.setText(text);b.setOnClickListener(v->action.run());return b;}
  private void pick(){
    if(picking)return;
    Intent intent=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/pdf");
    intent.putExtra(Intent.EXTRA_LOCAL_ONLY,true);
    intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION|Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
    intent.putExtra(DocumentsContract.EXTRA_INITIAL_URI,DocumentsContract.buildDocumentUri(
      "com.android.externalstorage.documents","primary:Download/Scribd-Local"));
    try{picking=true;startActivityForResult(intent,PICK);LocalPdfs.log("PICKER_OPEN");}
    catch(Exception e){picking=false;LocalPdfs.error("PICKER_FAIL",e);counter.setText("파일 선택창을 열 수 없습니다.");}
  }
  protected void onActivityResult(int request,int result,Intent data){
    super.onActivityResult(request,result,data);
    if(request==PICK_LIST){
      if(result!=RESULT_OK||data==null||data.getData()==null){finish();return;}
      final Uri list=data.getData();
      new android.app.AlertDialog.Builder(this).setTitle("열람 목록 가져오기")
        .setMessage("7,074건 문서 ID 목록만 가져옵니다. 같은 목록은 이전 순번을 유지하고 다른 목록은 1번부터 시작합니다.")
        .setPositiveButton("가져오기",(d,w)->{
          worker.execute(()->{
            try{OfflineReadQueue.importConfirmed(this,list);main.post(()->{LocalPdfs.toast("목록 확인 완료");finish();});}
            catch(Exception e){main.post(()->{LocalPdfs.toast("목록 확인 실패: "+e.getMessage());finish();});}
          });
        }).setNegativeButton("취소",(d,w)->finish()).setOnCancelListener(d->finish()).show();
      return;
    }
    if(request!=PICK)return;picking=false;
    if(result!=RESULT_OK||data==null||data.getData()==null){LocalPdfs.log("PICKER_CANCEL");return;}
    Uri uri=data.getData();if(!"content".equals(uri.getScheme()))return;
    try{if((data.getFlags()&Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION)!=0)
      getContentResolver().takePersistableUriPermission(uri,Intent.FLAG_GRANT_READ_URI_PERMISSION);}catch(SecurityException ignored){}
    selected=uri;page=0;LocalPdfs.log("LOCAL_SELECTED "+uri);render();
  }
  private void render(){
    final int version=++generation,requested=page;
    final Uri uri=selected;
    previous.setEnabled(false);next.setEnabled(false);counter.setText("여는 중…");
    final int width=Math.max(800,Math.min(2200,getResources().getDisplayMetrics().widthPixels));
    worker.execute(()->{
      Bitmap bitmap=null;
      try{
        File file=readLocal(uri);
        String name="로컬 PDF";
        try(Cursor c=getContentResolver().query(uri,new String[]{OpenableColumns.DISPLAY_NAME},null,null,null)){
          if(c!=null&&c.moveToFirst())name=c.getString(0);
        }catch(Exception ignored){}
        final int count,position;
        try(ParcelFileDescriptor fd=ParcelFileDescriptor.open(file,ParcelFileDescriptor.MODE_READ_ONLY);PdfRenderer pdf=new PdfRenderer(fd)){
          count=pdf.getPageCount();if(count<1)throw new IOException("empty PDF");
          position=Math.max(0,Math.min(count-1,requested));
          try(PdfRenderer.Page p=pdf.openPage(position)){
            float scale=Math.min(width/(float)p.getWidth(),3200f/p.getHeight());
            bitmap=Bitmap.createBitmap(Math.max(1,Math.round(p.getWidth()*scale)),Math.max(1,Math.round(p.getHeight()*scale)),Bitmap.Config.ARGB_8888);
            bitmap.eraseColor(Color.WHITE);p.render(bitmap,null,null,PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY);
          }
        }
        final Bitmap ready=bitmap;final String documentName=name;
        main.post(()->{
          if(dead||version!=generation){ready.recycle();return;}
          Bitmap old=shown;shown=ready;image.setImageBitmap(ready);if(old!=null)old.recycle();
          title.setText(documentName);page=position;counter.setText((position+1)+" / "+count);
          previous.setEnabled(position>0);next.setEnabled(position+1<count);
          LocalPdfs.log("LOCAL_RENDER_OK page="+(position+1)+" total="+count);
        });
      }catch(Throwable t){if(bitmap!=null)bitmap.recycle();LocalPdfs.error("LOCAL_OPEN_FAIL",t);
        main.post(()->{if(!dead&&version==generation)counter.setText("열기 실패 · 로그 확인");});}
    });
  }
  private File readLocal(Uri uri)throws IOException{
    if(uri.equals(cachedUri)&&cache!=null&&cache.isFile())return cache;
    File temp=File.createTempFile("scribd-read-",".pdf",getCacheDir());boolean complete=false;
    try{
      try(InputStream in=getContentResolver().openInputStream(uri);FileOutputStream out=new FileOutputStream(temp)){
        if(in==null)throw new IOException("no local input");byte[] buf=new byte[65536];int n;while((n=in.read(buf))!=-1)out.write(buf,0,n);
      }
      if(temp.length()==0)throw new IOException("empty local file");
      if(cache!=null)cache.delete();cache=temp;cachedUri=uri;complete=true;return cache;
    }finally{if(!complete)temp.delete();}
  }
  protected void onSaveInstanceState(Bundle out){super.onSaveInstanceState(out);out.putString("uri",selected==null?null:selected.toString());out.putInt("page",page);out.putBoolean("picking",picking);}
  protected void onDestroy(){
    dead=true;generation++;if(image!=null)image.setImageDrawable(null);if(shown!=null){shown.recycle();shown=null;}
    worker.execute(()->{if(cache!=null)cache.delete();});worker.shutdown();super.onDestroy();
  }
}
