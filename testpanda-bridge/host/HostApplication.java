package kr.testpanda.bridge;
import android.app.Application;import android.content.Context;import android.util.Log;
public final class HostApplication extends Application {
 @Override protected void attachBaseContext(Context base){super.attachBaseContext(base);Log.i("TP_BRIDGE","HOST_ATTACH_BEGIN");Bridge.prepare(base);Log.i("TP_BRIDGE","HOST_ATTACH_RETURN");}
 @Override public void onCreate(){super.onCreate();Bridge.initializeGuest();Log.i("TP_BRIDGE","HOST_ONCREATE_RETURN");Bridge.markReady();}
}