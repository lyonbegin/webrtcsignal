package com.hitel.readflow;

import java.io.*;
import java.lang.reflect.*;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;

/** Uses the app's configured OkHttp client. No credentials are copied or fabricated. */
public final class OriginalApi implements PaperJob.Source {
    private static volatile Object apiClient;
    private static volatile String initializationError = "";
    private final Object client;
    private final String device;
    private final Class<?> request = Class.forName("okhttp3.Request");
    private final Class<?> body = Class.forName("okhttp3.RequestBody");
    private final Class<?> response = Class.forName("okhttp3.Response");
    private final Class<?> responseBody = Class.forName("okhttp3.ResponseBody");
    private final Class<?> call = Class.forName("okhttp3.Call");

    public static void captureClient(Object original) {
        try {
            Object builder = invoke(original, "newBuilder");
            builder.getClass().getMethod("callTimeout", long.class, TimeUnit.class).invoke(builder, 90L, TimeUnit.SECONDS);
            apiClient = invoke(builder, "build");
            initializationError = "";
        } catch (Exception e) { initializationError = reason(e); }
    }
    static boolean ready() { return apiClient != null; }
    static String status() { return ready() ? "원본 통신 연결됨" : "원본 통신 준비 중 " + initializationError; }
    public OriginalApi() throws Exception {
        client = apiClient;
        if (client == null) throw new IOException("ORIGINAL_CLIENT_UNAVAILABLE");
        // i3/Q0 reads exactly A3.K.d and sends T (tablet) or M (mobile).
        Field tablet = Class.forName("A3.K").getDeclaredField("d"); tablet.setAccessible(true);
        device = tablet.getBoolean(null) ? "T" : "M";
    }
    private static Object invoke(Object target, String name) throws Exception {
        return target.getClass().getMethod(name).invoke(target);
    }
    private Object request(String url, String json) throws Exception {
        Object builder = Class.forName("okhttp3.Request$Builder").getConstructor().newInstance();
        builder.getClass().getMethod("url", String.class).invoke(builder, url);
        if (json != null) {
            Class<?> media = Class.forName("okhttp3.MediaType");
            Object mime = media.getMethod("parse", String.class).invoke(null, "application/json; charset=utf-8");
            Object content = body.getMethod("create", media, String.class).invoke(null, mime, json);
            builder.getClass().getMethod("post", body).invoke(builder, content);
        }
        return invoke(builder, "build");
    }
    private Object execute(Object http, Object req) throws Exception {
        Object c = Class.forName("okhttp3.OkHttpClient").getMethod("newCall", request).invoke(http, req);
        try { return call.getMethod("execute").invoke(c); }
        catch (InvocationTargetException e) {
            Throwable cause = e.getCause();
            if (cause instanceof Exception) throw (Exception) cause;
            throw e;
        }
    }
    @Override public JSONObject fetch(String id) throws Exception {
        // Defaults are verified in v3/n's original synthetic constructor.
        Object model = Class.forName("v3.n").getConstructor(int.class, String.class, String.class,
            String.class, boolean.class, String.class).newInstance(Integer.parseInt(id), "Q", "", "", false, device);
        Class<?> gson = Class.forName("com.google.gson.Gson");
        String payload = (String) gson.getMethod("toJson", Object.class).invoke(gson.getConstructor().newInstance(), model);
        Object r = execute(client, request("https://m.zocbo.com/_AppApi/app.api.asp?cmd=VIEWER_FILE_PATH", payload));
        try {
            int code = (Integer) response.getMethod("code").invoke(r);
            if (code < 200 || code >= 300) throw new IOException("API_HTTP_" + code);
            Object b = response.getMethod("body").invoke(r);
            if (b == null) throw new IOException("EMPTY_BODY");
            try (InputStream in = (InputStream) responseBody.getMethod("byteStream").invoke(b);
                 ByteArrayOutputStream out = new ByteArrayOutputStream()) {
                copy(in, out, 16L * 1024 * 1024);
                return new JSONObject(out.toString("UTF-8"));
            }
        } finally { response.getMethod("close").invoke(r); }
    }
    @Override public void download(String url, File output) throws Exception {
        // The original PDF downloader uses a separate client without API headers.
        java.net.URI uri = new java.net.URI(url);
        if (!"https".equalsIgnoreCase(uri.getScheme()) && !"http".equalsIgnoreCase(uri.getScheme()))
            throw new IOException("INVALID_PDF_URL");
        Object builder = Class.forName("okhttp3.OkHttpClient$Builder").getConstructor().newInstance();
        for (String timeout : new String[]{"connectTimeout", "readTimeout", "callTimeout"})
            builder.getClass().getMethod(timeout, long.class, TimeUnit.class)
                .invoke(builder, timeout.equals("callTimeout") ? 180L : 30L, TimeUnit.SECONDS);
        Object r = execute(invoke(builder, "build"), request(url, null));
        try {
            int code = (Integer) response.getMethod("code").invoke(r);
            if (code < 200 || code >= 300) throw new IOException("PDF_HTTP_" + code);
            Object b = response.getMethod("body").invoke(r);
            if (b == null) throw new IOException("EMPTY_PDF_BODY");
            long expected = ((Number) responseBody.getMethod("contentLength").invoke(b)).longValue();
            try (InputStream in = (InputStream) responseBody.getMethod("byteStream").invoke(b);
                 FileOutputStream out = new FileOutputStream(output)) {
                long size = copy(in, out, Long.MAX_VALUE);
                if (expected >= 0 && size != expected) throw new IOException("PDF_LENGTH_MISMATCH");
                out.getFD().sync();
            }
        } finally { response.getMethod("close").invoke(r); }
    }
    private static long copy(InputStream in, OutputStream out, long limit) throws IOException {
        byte[] buffer = new byte[32768]; int n; long total = 0;
        while ((n = in.read(buffer)) != -1) {
            total += n; if (total > limit) throw new IOException("RESPONSE_TOO_LARGE"); out.write(buffer, 0, n);
        }
        return total;
    }
    static String reason(Throwable t) {
        while (t instanceof InvocationTargetException && t.getCause() != null) t = t.getCause();
        String message = t.getMessage();
        // Log no request URLs, signed query strings or credential values.
        if (message == null || !message.matches("[A-Z_0-9 =.a-z-]{1,120}")) message = "";
        return t.getClass().getSimpleName() + (message.isEmpty() ? "" : ": " + message);
    }
}
