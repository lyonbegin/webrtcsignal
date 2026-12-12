package kr.reader.unified;

import android.app.*;
import android.content.*;
import android.content.pm.ApplicationInfo;

public final class ExtraFactory extends AppComponentFactory {
    private AppComponentFactory baseline,guest;
    private AppComponentFactory baseline(ClassLoader cl) {
        if(baseline==null)try {
            baseline=Class.forName("kr.reader.unified.ModuleActivityFactory",true,ExtraFactory.class.getClassLoader()).asSubclass(AppComponentFactory.class).getDeclaredConstructor().newInstance();
        }catch(ReflectiveOperationException e){throw new IllegalStateException(e);}
        return baseline;
    }
    private AppComponentFactory guest(ClassLoader cl) {
        if(guest==null){
            String name=ExtraRuntime.config().factory;
            try{guest=name==null||name.isEmpty()?new AppComponentFactory():
                Class.forName(name,true,cl).asSubclass(AppComponentFactory.class).getDeclaredConstructor().newInstance();}
            catch(ReflectiveOperationException e){throw new IllegalStateException("Original component factory not available",e);}
        }
        return guest;
    }
    @Override public ClassLoader instantiateClassLoader(ClassLoader cl,ApplicationInfo info) {
        ClassLoader mod=ExtraRuntime.prepare(info);
        return mod==null?baseline(cl).instantiateClassLoader(cl,info):guest(mod).instantiateClassLoader(mod,info);
    }
    @Override public Application instantiateApplication(ClassLoader cl,String name)throws InstantiationException,IllegalAccessException,ClassNotFoundException {
        if(!ExtraRuntime.active())return baseline(cl).instantiateApplication(cl,name);
        String app=ExtraRuntime.config().app;
        if(app.equals("android.app.Application"))app="kr.reader.unified.ExtraRuntime$BaseApplication";
        return guest(cl).instantiateApplication(cl,app);
    }
    @Override public Activity instantiateActivity(ClassLoader cl,String n,Intent i)throws InstantiationException,IllegalAccessException,ClassNotFoundException{
        return ExtraRuntime.active()?guest(cl).instantiateActivity(cl,n,i):baseline(cl).instantiateActivity(cl,n,i);
    }
    @Override public Service instantiateService(ClassLoader cl,String n,Intent i)throws InstantiationException,IllegalAccessException,ClassNotFoundException{
        return ExtraRuntime.active()?guest(cl).instantiateService(cl,n,i):baseline(cl).instantiateService(cl,n,i);
    }
    @Override public BroadcastReceiver instantiateReceiver(ClassLoader cl,String n,Intent i)throws InstantiationException,IllegalAccessException,ClassNotFoundException{
        return ExtraRuntime.active()?guest(cl).instantiateReceiver(cl,n,i):baseline(cl).instantiateReceiver(cl,n,i);
    }
    @Override public ContentProvider instantiateProvider(ClassLoader cl,String n)throws InstantiationException,IllegalAccessException,ClassNotFoundException{
        return ExtraRuntime.active()?guest(cl).instantiateProvider(cl,n):baseline(cl).instantiateProvider(cl,n);
    }
}
