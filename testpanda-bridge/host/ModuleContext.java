package kr.testpanda.bridge;
import android.app.Application;import android.content.*;import android.content.res.Resources;import java.io.File;
public final class ModuleContext extends ContextWrapper {
 private final ClassLoader loader;private Application app;
 ModuleContext(Context base,ClassLoader loader){super(base);this.loader=loader;}
 void bind(Application a){if(app!=null||a==null)throw new IllegalStateException();app=a;}
 @Override public Context getApplicationContext(){return app==null?this:app;}
 @Override public ClassLoader getClassLoader(){return loader;}
 @Override public Resources getResources(){return super.getResources();}
 private File dir(File base){File f=new File(base,"practice_module");if(!f.isDirectory()&&!f.mkdirs())throw new IllegalStateException("directory");return f;}
 @Override public File getFilesDir(){return dir(super.getFilesDir());}
 @Override public File getCacheDir(){return dir(super.getCacheDir());}
 @Override public File getDatabasePath(String n){if(n.contains("/")||n.contains(".."))throw new IllegalArgumentException(n);return new File(dir(super.getFilesDir()),"db_"+n);}
 @Override public SharedPreferences getSharedPreferences(String n,int m){return super.getSharedPreferences("practice_"+n,m);}
}