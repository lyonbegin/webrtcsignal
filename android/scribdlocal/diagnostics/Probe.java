package com.hitel.diag;
import android.util.Log;
public final class Probe {
    private static final String TAG="HitelDexTrace";
    private static final java.util.concurrent.atomic.AtomicLong SEQ=new java.util.concurrent.atomic.AtomicLong();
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
    private static void emit(String text) { Log.i(TAG,"seq="+SEQ.incrementAndGet()+" t="+android.os.SystemClock.elapsedRealtime()+" pid="+android.os.Process.myPid()+" tid="+android.os.Process.myTid()+" thread="+Thread.currentThread().getName()+" "+text); }
    private static String shape(Object v){
        if(v==null)return "state=NULL type=null";
        String out="state=PRESENT "+details(v);
        if(v instanceof String)return out+" "+secretState(v);
        if(v instanceof Boolean)return out+" value="+v;
        if(v.getClass().isArray())return out+" length="+java.lang.reflect.Array.getLength(v);
        if(v instanceof java.util.Map)return out+" size="+((java.util.Map<?,?>)v).size();
        if(v instanceof java.util.Collection)return out+" size="+((java.util.Collection<?>)v).size();
        if(v instanceof java.io.InputStream)return out+" stream=NOT_READ";
        return out;
    }
    private static String fieldState(Object owner,String key,boolean scalar){
        if(owner==null)return "state=OWNER_NULL";
        try{
            java.lang.reflect.Field f=field(owner,key);
            Object v=f.get(owner);
            String out="declared="+f.getType().getName()+" "+shape(v);
            if(scalar&&(v instanceof Integer||v instanceof Long||v instanceof Short||v instanceof Byte||v instanceof Float||v instanceof Double))out+=" value="+v;
            return out;
        }catch(NoSuchFieldException e){return "state=FIELD_MISSING";}
        catch(Throwable e){return "state=READ_FAILED exceptionClass="+type(e);}
    }
    private static void diagFailure(String stage,Throwable e){
        try{emit("PROBE_FAILURE stage="+stage+" exceptionClass="+type(e));}catch(Throwable ignored){}
    }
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
            emit("WORKER_FIELD "+method+" key=i "+fieldState(self,"i",false));
            emit("WORKER_FIELD "+method+" key=h "+fieldState(self,"h",true));
            Object input=field(self,"i").get(self);
            if(input!=null && input.getClass().getName().equals("to6")){
                emit("WORKER_INPUT "+method+" docId="+safeField(input,"a")+" input.b="+safeField(input,"b")+" input.c="+safeField(input,"c")+" worker.h="+safeField(self,"h"));
                for(String key:new String[]{"a","b","c"})emit("WORKER_INPUT_FIELD "+method+" key="+key+" "+fieldState(input,key,true));
            }
        }catch(Throwable e){diagFailure("workerInput",e);}
    }
    public static void enter(String method,Object self) { try { emit("ENTER "+method+" "+shape(self)); workerInput(method,self); }catch(Throwable ignored){} }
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
            else if(v!=null && label.contains("continuation")) extra=" coroutine_label="+fieldState(v,"label",true);
            else if(v==null)extra=" value=null";
            emit("ARG "+label+" "+shape(v)+extra);
        }catch(Throwable ignored){}
    }
    public static void exit(String method,Object result) { try { emit("RETURN "+method+" "+shape(result)); }catch(Throwable ignored){} }
    public static void value(String method,Object value) { try { emit("VALUE "+method+" "+shape(value)); }catch(Throwable ignored){} }
    public static void number(String method,int value) { try { emit("DOC "+method+" docId="+value); }catch(Throwable ignored){} }
    private static String targetPath(Object url) {
        if(!(url instanceof java.net.URL))return null;
        String p=((java.net.URL)url).getPath();
        if(p!=null && p.endsWith("/documents/access_token"))return "/documents/access_token";
        if(p!=null && p.endsWith("/documents/download"))return "/documents/download";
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
            java.net.URL u=(java.net.URL)url;
            emit("API_REQUEST path="+path+" expectedMethod=GET count="+map.size()+" scheme="+u.getProtocol()+" queryPresent="+(u.getQuery()!=null)+" mapType="+type(map)+" mapId="+System.identityHashCode(map));
            String[] publicKeys={"document_id","locale","client_version","app_version","brand","device_type","platform_version"};
            String[] sensitiveKeys={"api_key","session_key","uuid","machine_uuid","api_sig","token"};
            for(String key:publicKeys)emit("API_PARAM path="+path+" key="+key+" "+(map.containsKey(key)?visibleParam(map.get(key)):"state=MISSING"));
            for(String key:sensitiveKeys)emit("API_PARAM path="+path+" key="+key+" "+(map.containsKey(key)?secretState(map.get(key)):"state=MISSING"));
            java.util.Set<String> known=new java.util.HashSet<String>(java.util.Arrays.asList(publicKeys));
            known.addAll(java.util.Arrays.asList(sensitiveKeys));
            int unknown=0;
            for(java.util.Map.Entry<?,?> entry:map.entrySet()){
                if(known.contains(entry.getKey()))continue;
                unknown++;
                if(unknown<=32)emit("API_PARAM_OTHER path="+path+" index="+unknown+" keyType="+type(entry.getKey())+" "+secretState(entry.getValue()));
            }
            emit("API_PARAM_SUMMARY path="+path+" total="+map.size()+" unknownCount="+unknown+" unknownLogged="+Math.min(unknown,32));
        }catch(Throwable e){diagFailure("requestParams",e);}
    }
    public static void requestHeaders(Object url,Object request) {
        try{
            String path=targetPath(url);if(path==null)return;
            emit("API_BUILT path="+path+" "+shape(request));
            if(request==null)return;
            try{
                Object m=request.getClass().getMethod("method").invoke(request);
                emit("API_BUILT_METHOD path="+path+" method="+("GET".equals(m)?"GET":"POST".equals(m)?"POST":"OTHER_OR_UNKNOWN"));
            }catch(Throwable e){diagFailure("requestMethod",e);}
            try{
                Object headers=request.getClass().getMethod("headers").invoke(request);
                Object size=headers.getClass().getMethod("size").invoke(headers);
                emit("API_HEADER_COUNT path="+path+" count="+(size instanceof Integer?size:"unknown"));
            }catch(Throwable e){diagFailure("headerCount",e);}
            java.lang.reflect.Method getter=request.getClass().getMethod("header",String.class);
            for(String name:new String[]{"Authorization","Cookie","If-None-Match","If-Modified-Since","X-Api-Start","Accept","Accept-Encoding","Accept-Language","Content-Type","Content-Length","User-Agent","Cache-Control","Host"})
                try{emit("API_HEADER path="+path+" name="+name+" "+secretState(getter.invoke(request,name)));}catch(Throwable e){diagFailure("header_"+name,e);}
        }catch(Throwable e){diagFailure("requestHeaders",e);}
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
            for(String key:new String[]{"a","b","c","d","e"})emit("API_FAILURE_FIELD "+label+" key="+key+" "+fieldState(info,key,"a".equals(key)||"c".equals(key)));
            if(data!=null&&data.getClass().getName().equals("sqg")){
                Object sc=readField(data,"code");
                emit("API_FAILURE_DATA "+label+" serverCode="+(sc instanceof Number?sc:"unknown")+" serverMessage="+safeErrorText(readField(data,"message")));
            }
        }catch(Throwable e){diagFailure("failureInfo",e);}
    }
    public static void apiResult(Object result,String label){
        try{
            if(!"Load Document Download Token Get".equals(label)&&!"Document Download Get".equals(label))return;
            Object success=readField(result,"a");
            emit("API_RESULT stage="+label+" success="+(success instanceof Boolean?success:"unknown")+" resultType="+type(readField(result,"c")));
            for(String key:new String[]{"a","b","c"})emit("API_RESULT_FIELD stage="+label+" key="+key+" "+fieldState(result,key,false));
            if(Boolean.FALSE.equals(success))failureInfo(label,readField(result,"b"));
        }catch(Throwable e){diagFailure("apiResult",e);}
    }
    public static void error(String method,Throwable t) {
        try {
            for(int depth=0;t!=null&&depth<4;depth++,t=t.getCause()){
                String msg="THROW "+method+" depth="+depth+" class="+type(t)+" message="+secretState(t.getMessage())+" suppressedCount="+t.getSuppressed().length;
                if(t.getClass().getName().equals("e60"))failureInfo(method,readField(t,"a"));
                for(String name:new String[]{"code","getCode","getStatusCode"}) {
                    try { Object v=t.getClass().getMethod(name).invoke(t); if(v instanceof Number){int code=((Number)v).intValue(); if(code>=100&&code<=599){msg+=" httpStatus="+code;break;}} }catch(Throwable ignored){}
                }
                emit(msg);
                StackTraceElement[] frames=t.getStackTrace();
                emit("FRAME_COUNT "+method+" depth="+depth+" total="+frames.length+" logged="+Math.min(frames.length,24));
                for(int i=0;i<Math.min(frames.length,24);i++)emit("FRAME "+method+" depth="+depth+" index="+i+" "+frames[i]);
            }
        }catch(Throwable ignored){}
    }
}
