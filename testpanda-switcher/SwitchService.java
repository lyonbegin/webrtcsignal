package kr.testpanda.switcher;
import android.app.*;import android.content.*;import android.graphics.PixelFormat;import android.graphics.Color;import android.graphics.drawable.GradientDrawable;import android.os.*;import android.util.Log;import android.view.*;import android.widget.*;
public final class SwitchService extends Service {
 private static final String Q="com.mathpresso.qanda",P="com.filledu.pulda2",TAG="TP_DUAL_INIT";
 private WindowManager wm;private LinearLayout panel;private int phase=0;private final Handler handler=new Handler(Looper.getMainLooper());
 public IBinder onBind(Intent i){return null;}
 public int onStartCommand(Intent i,int f,int id){
  NotificationManager nm=getSystemService(NotificationManager.class);nm.createNotificationChannel(new NotificationChannel("switch","화면 전환",NotificationManager.IMPORTANCE_LOW));
  Notification n=new Notification.Builder(this,"switch").setContentTitle("TestPanda").setContentText("두 앱 준비 및 전환").setSmallIcon(android.R.drawable.ic_menu_manage).build();startForeground(9,n);
  if(panel==null){wm=getSystemService(WindowManager.class);panel=new LinearLayout(this);panel.setOrientation(1);panel.setPadding(8,8,8,8);GradientDrawable bg=new GradientDrawable();bg.setColor(0xff253b52);bg.setCornerRadius(22);panel.setBackground(bg);WindowManager.LayoutParams lp=new WindowManager.LayoutParams(-2,-2,WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,PixelFormat.TRANSLUCENT);lp.gravity=Gravity.RIGHT|Gravity.CENTER_VERTICAL;lp.x=12;wm.addView(panel,lp);show();handler.postDelayed(()->open(Q,"PREPARE"),700);}
  return START_NOT_STICKY;
 }
 private void button(String name,Runnable r){Button b=new Button(this);b.setText(name);b.setAllCaps(false);b.setOnClickListener(v->r.run());panel.addView(b);}
 private void show(){panel.removeAllViews();if(phase==0){button("콴다 준비 확인",()->{Log.i(TAG,"QANDA_READY_USER_CONFIRMED");phase=1;show();open(P,"PREPARE");});}
 else if(phase==1){button("풀다 준비 확인",()->{Log.i(TAG,"PULDA_READY_USER_CONFIRMED");phase=2;Log.i(TAG,"BOTH_READY_SWITCH_ENABLED");show();});}
 else {button("콴다 전환",()->open(Q,"SWITCH"));button("풀다 전환",()->open(P,"SWITCH"));}button("종료",()->stopSelf());}
 private void open(String pkg,String stage){try{Intent i=getPackageManager().getLaunchIntentForPackage(pkg);if(i==null)throw new IllegalStateException("Launcher missing");i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);Log.i(TAG,stage+"_ACTIVITY_CALL "+i.getComponent().flattenToShortString());startActivity(i);}catch(Exception e){Log.e(TAG,stage+"_FAILED "+pkg,e);Toast.makeText(this,"실행 실패: "+pkg,Toast.LENGTH_LONG).show();}}
 public void onDestroy(){handler.removeCallbacksAndMessages(null);if(wm!=null&&panel!=null)wm.removeView(panel);panel=null;super.onDestroy();}
}