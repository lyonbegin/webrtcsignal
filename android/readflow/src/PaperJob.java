package com.hitel.readflow;

import java.io.*;
import java.nio.charset.StandardCharsets;
import org.json.*;

/** One exam owns its response and output directory from request through commit. */
public final class PaperJob {
    public interface Source {
        JSONObject fetch(String id) throws Exception;
        void download(String url, File output) throws Exception;
    }
    public interface Progress { void update(String stage); }
    public static String run(File root, String id, String title, Source source, Progress progress) throws Exception {
        if (!id.matches("[1-9][0-9]{0,9}") || Long.parseLong(id) > Integer.MAX_VALUE)
            throw new IOException("INVALID_EXAM");
        File folder = new File(root, id);
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("CREATE_DIRECTORY_FAILED");
        File pdf = new File(folder, id + ".pdf");
        File json = new File(folder, id + ".json");
        File questions = new File(folder, id + ".questions.json");
        File marker = new File(folder, "complete.json");
        if (marker.isFile()) {
            try {
                JSONObject done = new JSONObject(read(marker));
                if (id.equals(done.optString("examNo")) && json.length() == done.getLong("jsonBytes")
                    && questions.length() == done.getLong("questionBytes")
                    && (!done.optBoolean("pdf") || (pdf.length() == done.getLong("pdfBytes") && validPdf(pdf))))
                    return "ALREADY_SAVED";
            } catch (Exception ignored) { /* Interrupted/removed output is processed again. */ }
            if (!marker.delete()) throw new IOException("INVALID_MARKER_DELETE_FAILED");
        }
        progress.update("문항 요청");
        JSONObject model = source.fetch(id);
        String url = model.optString("pdf_path", "");
        JSONArray rows = model.optJSONArray("qst_list");
        if (rows == null) rows = new JSONArray();
        if (url.isEmpty() && rows.length() == 0)
            throw new IOException("EMPTY_RESPONSE code=" + model.optString("response_code", "unknown"));
        if (!url.isEmpty()) {
            progress.update("PDF 수신");
            File part = new File(folder, id + ".pdf.part");
            try {
                source.download(url, part);
                if (!validPdf(part)) throw new IOException("INVALID_PDF");
                replace(part, pdf);
            } finally { if (part.exists()) part.delete(); }
        }
        progress.update("JSON 저장 · 문항 " + rows.length());
        write(json, model.toString());
        JSONObject paths = new JSONObject().put("examNo", id).put("title", title)
            .put("count", rows.length()).put("qst_list", rows);
        write(questions, paths.toString());
        // This is a completion marker, written only after every requested output is closed.
        write(marker, new JSONObject().put("examNo", id).put("title", title)
            .put("pdf", !url.isEmpty()).put("pdfBytes", url.isEmpty() ? 0 : pdf.length())
            .put("jsonBytes", json.length()).put("questionBytes", questions.length())
            .put("questionCount", rows.length()).put("savedAt", System.currentTimeMillis()).toString());
        return (url.isEmpty() ? "JSON_SAVED" : "PDF_AND_JSON_SAVED") + " · 문항 " + rows.length();
    }
    // Read-only verification of an existing committed output; never modifies a file.
    static long completedAt(File folder, String id) {
        if (!id.matches("[1-9][0-9]{0,9}") || Long.parseLong(id) > Integer.MAX_VALUE) return -1;
        File marker = new File(folder, "complete.json");
        if (!marker.isFile()) return -1;
        try {
            JSONObject done = new JSONObject(read(marker));
            File json = new File(folder, id + ".json");
            File questions = new File(folder, id + ".questions.json");
            File pdf = new File(folder, id + ".pdf");
            if (!id.equals(done.optString("examNo")) || !json.isFile() || !questions.isFile()
                || json.length() != done.getLong("jsonBytes")
                || questions.length() != done.getLong("questionBytes")
                || (done.optBoolean("pdf") && (!pdf.isFile() || pdf.length() != done.getLong("pdfBytes") || !validPdf(pdf)))) return -1;
            return Math.max(0, done.optLong("savedAt", marker.lastModified()));
        } catch (Exception e) { return -1; }
    }

    static boolean validPdf(File file) throws IOException {
        if (file.length() < 5) return false;
        try (InputStream in = new FileInputStream(file)) {
            byte[] b = new byte[5];
            return in.read(b) == 5 && "%PDF-".equals(new String(b, StandardCharsets.US_ASCII));
        }
    }
    static void replace(File from, File to) throws IOException {
        if (!from.renameTo(to)) throw new IOException("ATOMIC_RENAME_FAILED");
    }
    static void write(File file, String data) throws IOException {
        File part = new File(file.getParentFile(), file.getName() + ".part");
        try {
            try (FileOutputStream out = new FileOutputStream(part)) {
                out.write(data.getBytes(StandardCharsets.UTF_8)); out.getFD().sync();
            }
            replace(part, file);
        } finally { if (part.exists()) part.delete(); }
    }
    static String read(File file) throws IOException {
        try (InputStream in = new FileInputStream(file); ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] b = new byte[8192]; int n;
            while ((n = in.read(b)) != -1) out.write(b, 0, n);
            return out.toString("UTF-8");
        }
    }
}
