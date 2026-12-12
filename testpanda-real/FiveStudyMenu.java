package kr.reader.unified;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;

/** Original study navigation UI, separate from any module's interface. */
final class FiveStudyMenu {
    static final String TAG="FIVE_STUDY_MENU";
    static final String MARK="five_study_switch";
    enum Route {
        QANDA("문제 풀이","com.mathpresso.","com.mathpresso.splash.presentation.SplashActivity"),
        PULDA("학습 계획","com.filledu.pulda2.","com.filledu.pulda2.MainActivity"),
        MATH("수식 풀이","org.geogebra.math.solver.","org.geogebra.math.solver.MainActivity"),
        GEOMETRY("기하 풀이","net.cleanapps.geometry.","net.cleanapps.geometry.MainActivity"),
        VOCAB("영어 어휘","org.cocos2dx.javascript.","org.cocos2dx.javascript.AppActivity");
        final String label,prefix,entry;
        Route(String l,String p,String e){label=l;prefix=p;entry=e;}
    }
    private static final Map<Route,WeakReference<Activity>> previous=new HashMap<>();
    private static Route owner(Activity a) {
        String n=a.getClass().getName();
        for(Route r:Route.values())if(n.equals(r.entry)||n.startsWith(r.prefix))return r;
        return null;
    }
    private static int dp(Activity a,int n){return Math.round(n*a.getResources().getDisplayMetrics().density);}
    private static boolean warmRequested;
    private static void prewarm(Activity a){
        if(warmRequested||ExtraRuntime.active())return;
        warmRequested=true;
        for(Class<?> service:new Class<?>[]{ExtraWarmService.Math.class,ExtraWarmService.Geometry.class,ExtraWarmService.Vocab.class}){
            try{a.startService(new Intent(a,service));Log.i("TP_REAL","PREWARM_REQUEST "+service.getName());}
            catch(RuntimeException ex){Log.e("TP_REAL","PREWARM_FAILED "+service.getName(),ex);}
        }
    }
    static void attach(Activity a) {
        Route current=owner(a);
        if(current==null)current=ExtraRuntime.currentRoute();
        if(current==null||a.isFinishing()||a.isDestroyed())return;
        previous.put(current,new WeakReference<>(a));
        prewarm(a);
        View v=a.getWindow().getDecorView();
        if(!(v instanceof FrameLayout))return;
        FrameLayout root=(FrameLayout)v;
        if(root.findViewWithTag(MARK)!=null)return;
        LinearLayout panel=new LinearLayout(a);
        panel.setTag(MARK);panel.setOrientation(LinearLayout.VERTICAL);
        panel.setPadding(dp(a,8),dp(a,8),dp(a,8),dp(a,8));
        panel.setBackground(background(a,0xff16394b,18));
        ScrollView scroll=new ScrollView(a);
        scroll.setFillViewport(false);
        scroll.setVisibility(View.GONE);
        LinearLayout choices=new LinearLayout(a);
        choices.setOrientation(LinearLayout.VERTICAL);
        for(Route r:Route.values()){
            Button b=button(a,r.label,r==current?0xff486a70:0xff265e75);
            choices.addView(b);
            b.setOnClickListener(w->{scroll.setVisibility(View.GONE);launch(a,r);});
        }
        scroll.addView(choices);
        int height=dp(a,270);
        panel.addView(scroll,new LinearLayout.LayoutParams(dp(a,128),height));
        Button toggle=button(a,"학습 도구",0xff0f5065);
        toggle.setOnClickListener(w->scroll.setVisibility(scroll.getVisibility()==View.VISIBLE?View.GONE:View.VISIBLE));
        panel.addView(toggle);
        FrameLayout.LayoutParams lp=new FrameLayout.LayoutParams(-2,-2,Gravity.BOTTOM|Gravity.END);
        lp.setMargins(dp(a,8),dp(a,8),dp(a,12),dp(a,90));
        root.addView(panel,lp);
        panel.setElevation(dp(a,20));
        Log.i(TAG,"ATTACHED "+current);
    }
    private static GradientDrawable background(Activity a,int color,int radius) {
        GradientDrawable g=new GradientDrawable();g.setColor(color);g.setCornerRadius(dp(a,radius));return g;
    }
    private static Button button(Activity a,String name,int color) {
        Button b=new Button(a);
        b.setText(name);b.setContentDescription(name);b.setAllCaps(false);b.setTextColor(Color.WHITE);b.setTextSize(15);
        b.setBackground(background(a,color,12));
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(dp(a,128),dp(a,48));lp.bottomMargin=dp(a,4);b.setLayoutParams(lp);
        return b;
    }
    private static void launch(Activity a,Route r) {
        if(owner(a)==r||ExtraRuntime.currentRoute()==r)return;
        WeakReference<Activity> ref=previous.get(r);
        Activity last=ref==null?null:ref.get();
        String target=r.entry;
        if(last!=null&&!last.isFinishing()&&!last.isDestroyed()&&last.getTaskId()==a.getTaskId())target=last.getClass().getName();
        Intent i=new Intent().setClassName(a.getPackageName(),target);
        i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT|Intent.FLAG_ACTIVITY_SINGLE_TOP);
        try{
            a.startActivity(i);
            Log.i(TAG,"START "+r+" "+i.getComponent().flattenToShortString());
        }catch(RuntimeException e){
            Log.e(TAG,"UNAVAILABLE "+r,e);
            Toast.makeText(a,"아직 실행 환경을 확인하지 못했습니다.",Toast.LENGTH_SHORT).show();
        }
    }
}
