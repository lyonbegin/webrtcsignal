package kr.reader.unified;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.util.Log;
public class ExtraWarmService extends Service {
    @Override public IBinder onBind(Intent i){return null;}
    @Override public int onStartCommand(Intent i,int flags,int id){
        Log.i("TP_REAL","PREWARM_SERVICE_READY "+ExtraRuntime.owner()+" application="+getApplication().getClass().getName());
        stopSelf(id);return START_NOT_STICKY;
    }
    public static final class Math extends ExtraWarmService {}
    public static final class Geometry extends ExtraWarmService {}
    public static final class Vocab extends ExtraWarmService {}
}
