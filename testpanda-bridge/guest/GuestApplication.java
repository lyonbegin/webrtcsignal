package kr.testpanda.guest;
import android.app.Application;import android.content.Context;import android.util.Log;import kr.testpanda.bridge.Bridge;
public final class GuestApplication extends Application {
 @Override protected void attachBaseContext(Context c){super.attachBaseContext(c);Log.i(Bridge.TAG,"GUEST_APPLICATION_ATTACH app="+System.identityHashCode(this)+" loader="+getClassLoader());}
 @Override public void onCreate(){super.onCreate();getSharedPreferences("state",0).edit().putBoolean("initialized",true).apply();Log.i(Bridge.TAG,"GUEST_APPLICATION_ONCREATE");}
}