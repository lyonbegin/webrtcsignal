package kr.testpanda.bridge;
import android.app.*;import android.content.*;import android.util.Log;import dalvik.system.DexClassLoader;import java.io.*;
public final class Bridge {
 public static final String TAG="TP_BRIDGE";static ClassLoader loader;static ModuleContext context;static Application guest;
 static boolean providerReady,guestCreated,ready;
 static synchronized void prepare(Context base){
  if(loader!=null)throw new IllegalStateException("duplicate prepare");
  try{File file=new File(base.getCodeCacheDir(),"practice.dex");if(file.exists()&&!file.delete())throw new IOException("delete stale code");
   try(FileOutputStream out=new FileOutputStream(file);InputStream in=base.getAssets().open("modules/practice.dex")){if(!file.setReadOnly())throw new IOException("seal code");byte[] b=new byte[32768];int n;while((n=in.read(b))!=-1)out.write(b,0,n);}
   loader=new DexClassLoader(file.getAbsolutePath(),base.getCodeCacheDir().getAbsolutePath(),null,Bridge.class.getClassLoader());
   context=new ModuleContext(base,loader);Log.i(TAG,"GUEST_ATTACH_BEGIN loader="+loader);
   guest=new Instrumentation().newApplication(loader,"kr.testpanda.guest.GuestApplication",context);
   context.bind(guest);Log.i(TAG,"GUEST_ATTACH_RETURN app="+System.identityHashCode(guest)+" resources="+System.identityHashCode(context.getResources()));
  }catch(Exception e){throw new IllegalStateException("guest attach failed",e);}
 }
 public static synchronized ClassLoader componentLoader(String name){if(!name.startsWith("kr.testpanda.guest."))throw new IllegalArgumentException(name);if(loader==null)throw new IllegalStateException("not attached");return loader;}
 public static synchronized ModuleContext guestContext(Context base){if(context==null||guest==null)throw new IllegalStateException("guest not attached");ModuleContext c=new ModuleContext(base,loader);c.bind(guest);return c;}
 public static synchronized void providerReady(){if(guest==null||providerReady)throw new IllegalStateException("provider order");providerReady=true;Log.i(TAG,"GUEST_PROVIDER_RETURN");}
 static synchronized void initializeGuest(){if(!providerReady||guestCreated)throw new IllegalStateException("provider order");Log.i(TAG,"GUEST_ONCREATE_BEGIN");new Instrumentation().callApplicationOnCreate(guest);guestCreated=true;Log.i(TAG,"GUEST_ONCREATE_RETURN");}
 static synchronized void markReady(){if(!guestCreated||ready)throw new IllegalStateException("init order");ready=true;Log.i(TAG,"BOTH_APPLICATIONS_READY");}
 public static synchronized void requireReady(){if(!ready)throw new IllegalStateException("initialization incomplete");}
 public static void switchTo(Activity a,String cls){requireReady();Log.i(TAG,"SWITCH_ACTIVITY "+cls);Intent i=new Intent().setClassName(a.getPackageName(),cls);i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT|Intent.FLAG_ACTIVITY_SINGLE_TOP);a.startActivity(i);}
}