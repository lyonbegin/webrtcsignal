package kr.testpanda.bridge;
import android.app.Activity;import android.view.*;import android.widget.*;import android.graphics.drawable.GradientDrawable;
public final class SwitchBar {
 public static void attach(Activity a,boolean guest){
 FrameLayout frame=a.findViewById(android.R.id.content);Button b=new Button(a);b.setAllCaps(false);b.setText(guest?R.string.switch_host:R.string.switch_guest);b.setTextColor(0xffffffff);
 GradientDrawable bg=new GradientDrawable();bg.setColor(0xff263c51);bg.setCornerRadius(24);b.setBackground(bg);b.setPadding(18,8,18,8);b.setElevation(16);
 FrameLayout.LayoutParams lp=new FrameLayout.LayoutParams(-2,-2,Gravity.BOTTOM|Gravity.END);lp.setMargins(16,16,24,32);frame.addView(b,lp);
 b.setOnClickListener(v->Bridge.switchTo(a,guest?"kr.testpanda.bridge.HostActivity":"kr.testpanda.guest.PracticeActivity"));
 }
}