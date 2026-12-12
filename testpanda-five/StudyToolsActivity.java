package kr.reader.study;

import android.app.Activity;
import android.os.Bundle;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.widget.*;
import android.view.View;
import android.view.Gravity;
import android.text.InputType;
import java.util.Locale;

public abstract class StudyToolsActivity extends Activity {
    static final int INK=0xff193441, BG=0xffe9f1f0, ACCENT=0xff165c66;
    LinearLayout content;
    TextView result;
    int dp(int n){return java.lang.Math.round(n*getResources().getDisplayMetrics().density);}
    abstract String heading();
    abstract String subtitle();
    abstract void createTool();
    abstract String originalPackage();
    abstract String originalActivity();
    abstract String originalName();
    @Override public void onCreate(Bundle saved){
        setTheme(android.R.style.Theme_Material_Light_NoActionBar);
        super.onCreate(saved);
        getWindow().setStatusBarColor(INK);
        getWindow().setNavigationBarColor(INK);
        ScrollView scroll=new ScrollView(this);
        scroll.setFillViewport(true);scroll.setBackgroundColor(BG);
        content=new LinearLayout(this);content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(22),dp(24),dp(22),dp(170));
        scroll.addView(content,new ScrollView.LayoutParams(-1,-2));
        setContentView(scroll);
        label("TESTPANDA  /  내장 학습 도구",13,ACCENT,true);
        label(heading(),30,INK,true);
        label(subtitle(),16,INK,false);
        createTool();
        button("원본 앱 열기 · "+originalName(),()->{
            try{startActivity(new Intent().setClassName(originalPackage(),originalActivity()));}
            catch(RuntimeException e){Toast.makeText(this,"원본 앱을 별도로 설치한 후 이용하실 수 있습니다.",Toast.LENGTH_LONG).show();}
        });
        label("원본 앱의 로그인과 라이선스는 변경하지 않습니다.",12,INK,false);
    }
    TextView label(String s,int size,int color,boolean bold){
        TextView v=new TextView(this);v.setText(s);v.setTextSize(size);v.setTextColor(color);
        if(bold)v.setTypeface(Typeface.DEFAULT,Typeface.BOLD);
        v.setPadding(0,dp(6),0,dp(8));content.addView(v);return v;
    }
    EditText number(String hint,String text){
        EditText e=new EditText(this);e.setSingleLine(true);e.setHint(hint);e.setText(text);
        e.setInputType(InputType.TYPE_CLASS_NUMBER|InputType.TYPE_NUMBER_FLAG_SIGNED|InputType.TYPE_NUMBER_FLAG_DECIMAL);
        e.setTextColor(INK);e.setHintTextColor(0xff54727c);content.addView(e,new LinearLayout.LayoutParams(-1,dp(54)));return e;
    }
    double read(EditText e){double v=Double.parseDouble(e.getText().toString().trim());if(!Double.isFinite(v))throw new IllegalArgumentException();return v;}
    String fmt(double n){return String.format(Locale.US,"%.6g",n);}
    void button(String text,Runnable r){
        Button b=new Button(this);b.setText(text);b.setAllCaps(false);b.setTextColor(Color.WHITE);b.setTextSize(14);
        GradientDrawable g=new GradientDrawable();g.setColor(ACCENT);g.setCornerRadius(dp(12));b.setBackground(g);
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(-1,dp(52));lp.setMargins(0,dp(8),0,dp(8));content.addView(b,lp);b.setOnClickListener(v->r.run());
    }
    void answer(String s){result.setText(s);}
    public static final class Math extends StudyToolsActivity {
        String heading(){return "수식 풀이";}
        String subtitle(){return "이차방정식 ax² + bx + c = 0의 풀이 과정을 확인합니다.";}
        String originalPackage(){return "org.geogebra.math.solver";}
        String originalActivity(){return "org.geogebra.math.solver.MainActivity";}
        String originalName(){return "GeoGebra Math Solver";}
        void createTool(){
            EditText a=number("a","1"),b=number("b","-5"),c=number("c","6");
            button("방정식 계산",()->{try{
                double x=read(a),y=read(b),z=read(c);
                if(x==0){answer(y==0?(z==0?"모든 실수가 해입니다.":"해가 없습니다."):"일차방정식: x = "+fmt(-z/y));return;}
                double d=y*y-4*x*z;
                if(d<0){answer("판별식 D = "+fmt(d)+"\n실수 해가 없습니다.");return;}
                double sq=java.lang.Math.sqrt(d);
                answer("판별식 D = "+fmt(d)+"\n x₁ = "+fmt((-y+sq)/(2*x))+"\n x₂ = "+fmt((-y-sq)/(2*x)));
            }catch(RuntimeException e){answer("유효한 숫자를 입력해 주십시오.");}});
            result=label("결과가 여기에 표시됩니다.",18,INK,true);
        }
    }
    public static final class Geometry extends StudyToolsActivity {
        String heading(){return "기하 풀이";}
        String subtitle(){return "직각삼각형의 두 직각변으로 빗변, 각도, 넓이를 계산합니다.";}
        String originalPackage(){return "net.cleanapps.geometry";}
        String originalActivity(){return "net.cleanapps.geometry.MainActivity";}
        String originalName(){return "Geometry Solver";}
        void createTool(){
            EditText a=number("직각변 a","3"),b=number("직각변 b","4");
            button("삼각형 계산",()->{try{
                double x=read(a),y=read(b);if(x<=0||y<=0)throw new IllegalArgumentException();
                double h=java.lang.Math.hypot(x,y), angle=java.lang.Math.toDegrees(java.lang.Math.atan2(y,x));
                answer("빗변 = "+fmt(h)+"\n넓이 = "+fmt(x*y/2)+"\n각도 = "+fmt(angle)+"° / "+fmt(90-angle)+"°");
            }catch(RuntimeException e){answer("양수인 두 변을 입력해 주십시오.");}});
            result=label("결과가 여기에 표시됩니다.",18,INK,true);
        }
    }
    public static final class Vocab extends StudyToolsActivity {
        String[][] terms={{"derive","도출하다"},{"angle","각도"},{"equation","방정식"},{"estimate","추정하다"},{"verify","검증하다"}};
        int cursor;TextView word;
        String heading(){return "영어 어휘";}
        String subtitle(){return "직접 제작한 학습용 단어 카드입니다.";}
        String originalPackage(){return "kr.epopsoft.word";}
        String originalActivity(){return "org.cocos2dx.javascript.AppActivity";}
        String originalName(){return "말해보카";}
        void createTool(){
            word=label(terms[0][0],30,INK,true);
            button("뜻 확인",()->answer(terms[cursor][1]));
            button("다음 단어",()->{cursor=(cursor+1)%terms.length;word.setText(terms[cursor][0]);answer("뜻을 떠올려 보십시오.");});
            result=label("뜻을 떠올려 보십시오.",18,INK,true);
        }
    }
}
