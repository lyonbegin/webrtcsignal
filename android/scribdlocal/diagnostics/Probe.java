package com.hitel.diag;
import android.util.Log;
public final class Probe {
    private static final String TAG="HitelDexTrace";
    private static final byte[] TRACE_COMPARE_KEY = makeCompareKey();
    private static byte[] makeCompareKey(){
        try{byte[] k=new byte[32];new java.security.SecureRandom().nextBytes(k);return k;}
        catch(Throwable ignored){return null;}
    }
    private static String compareId(String s){
        try{
            if(TRACE_COMPARE_KEY==null)return "unavailable";
            javax.crypto.Mac mac=javax.crypto.Mac.getInstance("HmacSHA256");
            mac.init(new javax.crypto.spec.SecretKeySpec(TRACE_COMPARE_KEY,"HmacSHA256"));
            byte[] h=mac.doFinal(s.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            StringBuilder b=new StringBuilder(24);
            for(int i=0;i<12;i++){int n=h[i]&255;if(n<16)b.append('0');b.append(Integer.toHexString(n));}
            return b.toString();
        }catch(Throwable ignored){return "unavailable";}
    }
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
            if(v instanceof String)extra=" "+secretState(v);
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
    private static String targetPath(Object url) {
        if(!(url instanceof java.net.URL))return null;
        String p=((java.net.URL)url).getPath();
        if(p!=null && (p.endsWith("/documents/access_token")||p.endsWith("/documents/download"))) return p;
        return null;
    }
    private static String secretState(Object v){
        if(v==null)return "state=NULL";
        if(v instanceof String){String s=(String)v;return "state="+(s.isEmpty()?"EMPTY":"PRESENT")+" length="+s.length()+" compareId="+compareId(s)+" value=[REDACTED]";}
        return "state=PRESENT type="+type(v)+" value=[REDACTED]";
    }
    private static String visibleParam(Object v){
        if(v==null)return "state=NULL";
        if(v instanceof Number || v instanceof Boolean)return "state=PRESENT value="+v;
        if(v instanceof String){
            String s=(String)v;
            if(s.isEmpty())return "state=EMPTY length=0";
            if(s.matches("[A-Za-z0-9_. -]{1,48}"))return "state=PRESENT value="+s;
        }
        return secretState(v);
    }
    public static void requestParams(Object url,Object parameters){
        try{
            String path=targetPath(url); if(path==null || !(parameters instanceof java.util.Map))return;
            java.util.Map<?,?> map=(java.util.Map<?,?>)parameters;
            emit("API_REQUEST path="+path+" method=GET count="+map.size());
            String[] publicKeys={"document_id","locale","client_version","app_version","brand","device_type","platform_version"};
            String[] sensitiveKeys={"api_key","session_key","uuid","machine_uuid","api_sig","token"};
            for(String key:publicKeys)emit("API_PARAM path="+path+" key="+key+" "+(map.containsKey(key)?visibleParam(map.get(key)):"state=MISSING"));
            for(String key:sensitiveKeys)emit("API_PARAM path="+path+" key="+key+" "+(map.containsKey(key)?secretState(map.get(key)):"state=MISSING"));
        }catch(Throwable ignored){}
    }
    public static void requestHeaders(Object url,Object request) {
        try{
            String path=targetPath(url);if(path==null||request==null)return;
            java.lang.reflect.Method getter=request.getClass().getMethod("header",String.class);
            for(String name:new String[]{"Authorization","Cookie","If-None-Match","If-Modified-Since","X-Api-Start"})
                emit("API_HEADER path="+path+" name="+name+" "+secretState(getter.invoke(request,name)));
        }catch(Throwable ignored){}
    }
    private static String safeErrorText(Object value) {
        if(value==null)return "null";
        if(!(value instanceof String))return "type="+type(value);
        String s=(String)value;
        String text=s.replaceAll("[\\p{Cntrl}]"," ")
            .replaceAll("(?i)\\b(?:https?://)\\S+","[URL_REDACTED]")
            .replaceAll("(?i)\\b(Bearer|Basic)\\s+[A-Za-z0-9._+/=-]+","$1 [REDACTED]")
            .replaceAll("(?i)(\\b(?:api[_-]?key|session[_-]?key|api[_-]?sig|token|authorization|cookie|password|secret|credential)\\b\\s*[:=]\\s*)(?:\"[^\"]*\"|'[^']*'|[^\\s,;]+)","$1[REDACTED]")
            .replaceAll("[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}","[EMAIL_REDACTED]")
            .replaceAll("(?<![A-Za-z0-9])[A-Za-z0-9_+/=.-]{24,}(?![A-Za-z0-9])","[REDACTED]");
        if(text.length()>600)text=text.substring(0,600)+" [TRUNCATED]";
        return "length="+s.length()+" text=\""+text.replace("\"","'")+"\"";
    }
    private static String reasonName(Object reason){
        if(!(reason instanceof Number))return "UNKNOWN";
        switch(((Number)reason).intValue()){
            case 1:return "CONNECTION_ERROR";
            case 2:return "JSON_PARSE_FAILED";
            case 3:return "SERVER_RETURNED_ERROR";
            case 4:return "INVALID_DATA";
            default:return "UNKNOWN";
        }
    }
    private static Object readField(Object obj,String key) {
        try{return obj==null?null:field(obj,key).get(obj);}catch(Throwable ignored){return null;}
    }
    private static void failureInfo(String label,Object info){
        try{
            if(info==null || !info.getClass().getName().equals("mu7"))return;
            Object reason=readField(info,"a"), code=readField(info,"c"), status=readField(info,"d"), cause=readField(info,"b"), data=readField(info,"e");
            emit("API_FAILURE "+label+" reasonCode="+(reason instanceof Number?reason:"unknown")+" reasonName="+reasonName(reason)+" errorCode="+(code instanceof Number?code:"unknown")+" statusLine="+safeErrorText(status)+" originalException="+type(cause));
            if(data!=null&&data.getClass().getName().equals("sqg")){
                Object sc=readField(data,"code");
                emit("API_FAILURE_DATA "+label+" serverCode="+(sc instanceof Number?sc:"unknown")+" serverMessage="+safeErrorText(readField(data,"message")));
            }
        }catch(Throwable ignored){}
    }
    public static void apiResult(Object result,String label){
        try{
            if(!"Load Document Download Token Get".equals(label)&&!"Document Download Get".equals(label))return;
            Object success=readField(result,"a");
            emit("API_RESULT stage="+label+" success="+(success instanceof Boolean?success:"unknown")+" resultType="+type(readField(result,"c")));
            if(Boolean.FALSE.equals(success))failureInfo(label,readField(result,"b"));
        }catch(Throwable ignored){}
    }
    public static void error(String method,Throwable t) {
        try {
            for(int depth=0;t!=null&&depth<4;depth++,t=t.getCause()){
                String msg="THROW "+method+" depth="+depth+" class="+type(t);
                if(t.getClass().getName().equals("e60"))failureInfo(method,readField(t,"a"));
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
