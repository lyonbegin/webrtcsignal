package kr.testpanda.bridge;
import android.app.*;import android.content.*;
public final class ModuleFactory extends AppComponentFactory {
 @Override public Activity instantiateActivity(ClassLoader c,String n,Intent i)throws InstantiationException,IllegalAccessException,ClassNotFoundException{if(n.startsWith("kr.testpanda.guest.")){Bridge.requireReady();c=Bridge.componentLoader(n);}return super.instantiateActivity(c,n,i);}
 @Override public ContentProvider instantiateProvider(ClassLoader c,String n)throws InstantiationException,IllegalAccessException,ClassNotFoundException{if(n.startsWith("kr.testpanda.guest."))c=Bridge.componentLoader(n);return super.instantiateProvider(c,n);}
}