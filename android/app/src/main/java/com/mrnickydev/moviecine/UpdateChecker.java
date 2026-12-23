package com.mrnickydev.moviecine;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/** Checks GitHub Releases and downloads the latest APK. */
public final class UpdateChecker {
    private static final String API_URL =
            "https://api.github.com/repos/mr-nicky-dev/movie-port/releases/latest";

    public static final class UpdateInfo {
        public String version = "";
        public String tag = "";
        public String notes = "";
        public String url = "";
        public long size;
        public String name = "";
    }

    public interface Progress {
        void onProgress(long done, long total);
    }

    private UpdateChecker() {}

    private static List<Integer> parseVersion(String s) {
        List<Integer> out = new ArrayList<>();
        if (s == null) return out;
        int i = 0;
        while (i < s.length() && !Character.isDigit(s.charAt(i))) i++;
        StringBuilder cur = new StringBuilder();
        while (i < s.length()) {
            char c = s.charAt(i);
            if (Character.isDigit(c)) {
                cur.append(c);
            } else if (c == '.') {
                if (cur.length() == 0) break;
                out.add(parseInt(cur.toString()));
                cur.setLength(0);
            } else {
                break;
            }
            i++;
        }
        if (cur.length() > 0) out.add(parseInt(cur.toString()));
        return out;
    }

    private static int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }

    private static boolean versionGt(List<Integer> a, List<Integer> b) {
        int n = Math.max(a.size(), b.size());
        for (int i = 0; i < n; i++) {
            int x = i < a.size() ? a.get(i) : 0;
            int y = i < b.size() ? b.get(i) : 0;
            if (x != y) return x > y;
        }
        return false;
    }

    public static UpdateInfo check(String currentVersion) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(API_URL).openConnection();
        c.setConnectTimeout(15000);
        c.setReadTimeout(15000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("Accept", "application/vnd.github+json");
        c.setRequestProperty("User-Agent", "MovieCine-Android");
        int status = c.getResponseCode();
        if (status == 404) { c.disconnect(); return null; }
        if (status != 200) { c.disconnect(); throw new RuntimeException("GitHub API HTTP " + status); }
        byte[] body = ApiClient.readAll(c.getInputStream());
        c.disconnect();
        JSONObject v = new JSONObject(new String(body, StandardCharsets.UTF_8));
        String tag = v.optString("tag_name", "");
        if (tag.isEmpty()) return null;
        List<Integer> newVer = parseVersion(tag);
        List<Integer> curVer = parseVersion(currentVersion);
        if (!versionGt(newVer, curVer)) return null;
        JSONArray assets = v.optJSONArray("assets");
        if (assets == null) return null;
        for (int i = 0; i < assets.length(); i++) {
            JSONObject a = assets.optJSONObject(i);
            if (a == null) continue;
            String name = a.optString("name", "");
            if (!name.toLowerCase().endsWith(".apk")) continue;
            String url = a.optString("browser_download_url", "");
            if (url.isEmpty()) continue;
            UpdateInfo info = new UpdateInfo();
            StringBuilder ver = new StringBuilder();
            for (int n = 0; n < newVer.size(); n++) {
                if (n > 0) ver.append('.');
                ver.append(newVer.get(n));
            }
            info.version = ver.toString();
            info.tag = tag;
            info.notes = v.optString("body", "");
            info.url = url;
            info.size = a.optLong("size", 0);
            info.name = name;
            return info;
        }
        return null;
    }

    public static void download(String url, File dest, Progress cb) throws Exception {
        if (url == null || !url.startsWith("https://")) {
            throw new RuntimeException("URL update tidak aman");
        }
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(30000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "MovieCine-Android");
        int status = c.getResponseCode();
        if (status != 200) {
            c.disconnect();
            throw new RuntimeException("download HTTP " + status);
        }
        long total = c.getContentLengthLong();
        if (dest.exists()) dest.delete();
        long done = 0;
        try (InputStream in = c.getInputStream();
             FileOutputStream out = new FileOutputStream(dest)) {
            byte[] buf = new byte[65536];
            int n;
            long lastEmit = 0;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                done += n;
                if (cb != null && (done - lastEmit >= 150000 || done == total)) {
                    lastEmit = done;
                    cb.onProgress(done, total);
                }
            }
            out.flush();
        } finally {
            c.disconnect();
        }
        if (cb != null) cb.onProgress(done, total);
    }
}
