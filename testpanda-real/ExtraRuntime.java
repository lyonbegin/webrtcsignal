package kr.reader.unified;

import android.app.*;
import android.content.*;
import android.content.pm.*;
import android.content.res.Resources;
import android.content.res.loader.*;
import android.os.*;
import android.util.Log;
import dalvik.system.DexClassLoader;
import java.io.*;
import java.util.*;
import java.util.zip.*;

public final class ExtraRuntime {
    static final String TAG="TP_REAL";
    private static File moduleFile, nativeDir;
    private static ModuleConfig selected;
    private static ClassLoader loader;
    private static ResourcesLoader assets;
    private static final Set<Resources> attached=Collections.newSetFromMap(new WeakHashMap<Resources,Boolean>());
    private static String hostPackage;
    static ModuleConfig config(){return selected;}
    static boolean active(){return selected!=null||owner()!=null;}
    static String owner(){
        String p=Application.getProcessName();
        if(p==null)try(FileInputStream in=new FileInputStream("/proc/self/cmdline")){
            ByteArrayOutputStream b=new ByteArrayOutputStream();int ch;while((ch=in.read())>0)b.write(ch);
            p=b.toString("UTF-8");
        }catch(IOException ignored){}
        if(p==null)return null;
        for(String key:new String[]{"math","geometry","vocab"})if(p.endsWith(":tp_"+key))return key;
        return null;
    }
    static FiveStudyMenu.Route currentRoute(){
        String o=owner();if(o==null)return null;
        return o.equals("math")?FiveStudyMenu.Route.MATH:o.equals("geometry")?FiveStudyMenu.Route.GEOMETRY:FiveStudyMenu.Route.VOCAB;
    }
    private static void copy(ZipFile z,String name,File target)throws IOException{
        ZipEntry e=z.getEntry(name);if(e==null)throw new IOException("Missing "+name);
        if(target.isFile()&&target.length()==e.getSize())return;
        File tmp=new File(target.getParentFile(),target.getName()+".tmp");tmp.delete();
        try(InputStream i=z.getInputStream(e);FileOutputStream o=new FileOutputStream(tmp)){
            tmp.setReadOnly();byte[] b=new byte[65536];int n;while((n=i.read(b))!=-1)o.write(b,0,n);
        }
        if(target.exists()&&!target.delete())throw new IOException("Cannot replace "+target);
        if(!tmp.renameTo(target))throw new IOException("Cannot stage "+target);
    }
    static synchronized ClassLoader prepare(ApplicationInfo info){
        String key=owner();if(key==null)return null;if(loader!=null)return loader;
        selected=ModuleConfig.forOwner(key);hostPackage=info.packageName;
        File root=new File(info.dataDir,"files/extra/"+key+"/"+selected.hash);
        if(!root.mkdirs()&&!root.isDirectory())throw new IllegalStateException("Cannot stage module");
        moduleFile=new File(root,"module.apk");File nativeApk=new File(root,"native.apk");
        File cache=new File(root,"dex-cache");cache.mkdirs();nativeDir=new File(root,"lib");nativeDir.mkdirs();
        try{
            try(ZipFile z=new ZipFile(info.sourceDir)){
                copy(z,"assets/extra/"+key+"/module.apk",moduleFile);
                copy(z,"assets/extra/"+key+"/native.apk",nativeApk);
            }
            try(ZipFile z=new ZipFile(nativeApk)){
                Enumeration<? extends ZipEntry> en=z.entries();while(en.hasMoreElements()){
                    String n=en.nextElement().getName();if(n.startsWith("lib/arm64-v8a/")&&n.endsWith(".so"))
                        copy(z,n,new File(nativeDir,new File(n).getName()));
                }
            }
            final ClassLoader host=ExtraRuntime.class.getClassLoader();
            loader=new DexClassLoader(moduleFile.getAbsolutePath(),cache.getAbsolutePath(),
                nativeApk.getAbsolutePath()+"!/lib/arm64-v8a"+File.pathSeparator+nativeDir.getAbsolutePath(),Object.class.getClassLoader()){
                @Override protected synchronized Class<?> loadClass(String n,boolean resolve)throws ClassNotFoundException{
                    if(n.startsWith("kr.reader.unified."))return host.loadClass(n);
                    return super.loadClass(n,resolve);
                }
                @Override public java.net.URL getResource(String n){return findResource(n);}
                @Override public java.util.Enumeration<java.net.URL> getResources(String n){return findResources(n);}
            };
            Log.i(TAG,"LOADER_READY "+key+" native="+nativeDir);
            return loader;
        }catch(IOException e){throw new IllegalStateException("Module staging failed "+key,e);}
    }
    public static synchronized Context attach(Context base){
        if(selected==null)return base;
        if(Build.VERSION.SDK_INT<30)throw new IllegalStateException("Resource loader requires Android 11+");
        Resources r=base.getResources();if(attached.contains(r))return base;
        try{
            if(assets==null){
                try(ParcelFileDescriptor fd=ParcelFileDescriptor.open(moduleFile,ParcelFileDescriptor.MODE_READ_ONLY)){
                    assets=new ResourcesLoader();
                    assets.addProvider(ResourcesProvider.loadFromApk(fd));
                }
            }
            r.addLoaders(assets);attached.add(r);
            Log.i(TAG,"ASSET_CONTEXT_READY "+selected.owner);
        }catch(IOException|RuntimeException e){throw new IllegalStateException("Module assets failed "+selected.owner,e);}
        return base;
    }
    public static void appReady(Application app){
        if(selected==null)return;
        Log.i(TAG,"APPLICATION_READY "+selected.owner+" "+app.getClass().getName());
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks(){
            public void onActivityCreated(Activity a,Bundle b){Log.i(TAG,"ACTIVITY_CREATED "+a.getClass().getName());}
            public void onActivityStarted(Activity a){}
            public void onActivityResumed(Activity a){
                Log.i(TAG,"ACTIVITY_RESUMED "+a.getClass().getName());
                a.getWindow().getDecorView().post(()->FiveStudyMenu.attach(a));
            }
            public void onActivityPaused(Activity a){}
            public void onActivityStopped(Activity a){}
            public void onActivitySaveInstanceState(Activity a,Bundle b){}
            public void onActivityDestroyed(Activity a){}
        });
    }
    public static class BaseApplication extends Application{
        @Override protected void attachBaseContext(Context base){super.attachBaseContext(attach(base));}
        @Override public void onCreate(){super.onCreate();appReady(this);}
    }
    public static int identifier(Resources r,String n,String t,String p){
        if(selected==null||n==null||r==Resources.getSystem())return r.getIdentifier(n,t,p);
        String name=n.startsWith("@")?n.substring(1):n;int colon=name.indexOf(':');
        if(colon>=0){p=name.substring(0,colon);name=name.substring(colon+1);}
        if(p!=null&&!p.equals(hostPackage)&&!p.equals(selected.pkg))return r.getIdentifier(n,t,p);
        int slash=name.indexOf('/');if(slash>=0){t=name.substring(0,slash);name=name.substring(slash+1);}
        if(!name.startsWith(selected.prefix))name=selected.prefix+name;
        int id=r.getIdentifier(name,t,hostPackage);
        return id!=0?id:r.getIdentifier(n,t,p);
    }
    public static String entryName(Resources r,int id){
        String n=r.getResourceEntryName(id);return selected!=null&&n.startsWith(selected.prefix)?n.substring(selected.prefix.length()):n;
    }
    public static String resourceName(Resources r,int id){
        String n=r.getResourceName(id);return selected==null?n:n.replace("/"+selected.prefix,"/");
    }
    public static String flutterNativePath(ApplicationInfo info){
        return nativeDir==null?info.nativeLibraryDir:nativeDir.getAbsolutePath();
    }
    public static ApplicationInfo flutterAppInfo(PackageManager pm,String pkg,int flags)throws PackageManager.NameNotFoundException{
        ApplicationInfo a=pm.getApplicationInfo(pkg,flags);
        if(selected==null||!pkg.equals(hostPackage))return a;
        ApplicationInfo b=new ApplicationInfo(a);b.nativeLibraryDir=flutterNativePath(a);
        b.metaData=selected.metadata();return b;
    }
}
