package com.hitel.diag;
import android.util.Log;
public final class Probe {
    private static final String TAG="HitelDexTrace";
    private static String type(Object o) { return o==null?"null":o.getClass().getName(); }
    private static String details(Object o) {
        return "type="+type(o)+(o instanceof Enum?" enum="+((Enum<?>)o).name():"")+" identity="+System.identityHashCode(o);
    }
    private static void emit(String text) { Log.i(TAG,"t="+android.os.SystemClock.elapsedRealtime()+" thread="+Thread.currentThread().getName()+" "+text); }
    public static void enter(String method,Object self) { try { emit("ENTER "+method+" "+details(self)); }catch(Throwable ignored){} }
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
