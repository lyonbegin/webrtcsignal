package com.hitel.diag;
import android.util.Log;
public final class Probe {
    private static final String TAG="HitelDexTrace";
    private static String type(Object o) { return o==null?"null":o.getClass().getName(); }
    private static String details(Object o) {
        return "type="+type(o)+(o instanceof Enum?" enum="+((Enum<?>)o).name():"")+" identity="+System.identityHashCode(o);
    }
    private static void emit(String text) { Log.i(TAG,"t="+android.os.SystemClock.elapsedRealtime()+" thread="+Thread.currentThread().getName()+" "+text); }
    private static java.lang.reflect.Field field(Object value,String name) throws Exception {
        for(Class<?> k=value.getClass(); k!=null; k=k.getSuperclass()){
            try { java.lang.reflect.Field f=k.getDeclaredField(name); f.setAccessible(true); return f; } catch(NoSuchFieldException ignored){}
        }
        throw new NoSuchFieldException(name);
    }
    private static String safeField(Object value,String name) {
        try { Object v=field(value,name).get(value); if(v instanceof Number || v instanceof Boolean || v instanceof Enum) return String.valueOf(v); }
        catch(Throwable ignored){}
        return "unknown";
    }
    private static void workerInput(String method,Object self){
        if(self==null || !self.getClass().getName().startsWith("com.scribd.data.downloadv2.workers.")) return;
        try{
            Object input=field(self,"i").get(self);
            if(input!=null && input.getClass().getName().equals("to6")){
                emit("WORKER_INPUT "+method+" docId="+safeField(input,"a")+" input.b="+safeField(input,"b")+" input.c="+safeField(input,"c")+" worker.h="+safeField(self,"h"));
            }
        }catch(Throwable ignored){}
    }
    public static void enter(String method,Object self) { try { emit("ENTER "+method+" "+details(self)); workerInput(method,self); }catch(Throwable ignored){} }
    public static void argScalar(String label,int v){try{emit("ARG "+label+" value="+v);}catch(Throwable ignored){}}
    public static void argScalar(String label,boolean v){try{emit("ARG "+label+" value="+v);}catch(Throwable ignored){}}
    public static void argScalar(String label,float v){try{emit("ARG "+label+" value="+v);}catch(Throwable ignored){}}
    public static void argWide(String label,long v){try{emit("ARG "+label+" value="+v);}catch(Throwable ignored){}}
    public static void argWide(String label,double v){try{emit("ARG "+label+" value="+v);}catch(Throwable ignored){}}
    public static void argObject(String label,Object v){
        try{
            String extra="";
            if(v instanceof String)extra=" isNull=false empty="+((String)v).isEmpty()+" length="+((String)v).length()+" value=[REDACTED]";
            else if(v instanceof Number || v instanceof Boolean)extra=" value="+v;
            else if(v!=null && v.getClass().isArray())extra=" length="+java.lang.reflect.Array.getLength(v);
            else if(v!=null && label.contains("continuation")) extra=" coroutine_label="+safeField(v,"label");
            else if(v==null)extra=" value=null";
            emit("ARG "+label+" "+details(v)+extra);
        }catch(Throwable ignored){}
    }
    public static void exit(String method,Object result) { try { emit("RETURN "+method+" "+details(result)); }catch(Throwable ignored){} }
    public static void value(String method,Object value) { try { emit("VALUE "+method+" "+details(value)); }catch(Throwable ignored){} }
    public static void number(String method,int value) { try { emit("DOC "+method+" docId="+value); }catch(Throwable ignored){} }
    public static void error(String method,Throwable t) {
        try {
            for(int depth=0;t!=null&&depth<4;depth++,t=t.getCause()){
                String msg="THROW "+method+" depth="+depth+" class="+type(t);
                for(String name:new String[]{"code","getCode","getStatusCode"}) {
                    try { Object v=t.getClass().getMethod(name).invoke(t); if(v instanceof Number){int code=((Number)v).intValue(); if(code>=100&&code<=599){msg+=" httpStatus="+code;break;}} }catch(Throwable ignored){}
                }
                emit(msg);
                StackTraceElement[] frames=t.getStackTrace();
                for(int i=0;i<Math.min(frames.length,12);i++)emit("FRAME "+method+" "+frames[i]);
            }
        }catch(Throwable ignored){}
    }
}
