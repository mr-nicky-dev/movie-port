package com.mrnickydev.moviecine;

import android.content.Context;
import android.util.Base64;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URL;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import java.security.MessageDigest;
import java.security.SecureRandom;
import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/** Local HTTP server for the web UI, API JSON, HLS proxy and subtitles. */
public final class LocalProxy {
    private static volatile int port = 0;
    private static volatile String wsKey = null;
    private static volatile Context appCtx = null;

    private static final class Resp {
        int status;
        byte[] body;
        String contentRange;
        String contentType;
    }

    private LocalProxy() {}

    public static synchronized int start(Context ctx) {
        if (port > 0) return port;
        appCtx = ctx.getApplicationContext();
        wsKey = ApiClient.deriveWsKey();
        try {
            final ServerSocket listener = new ServerSocket(0, 50, InetAddress.getByName("127.0.0.1"));
            port = listener.getLocalPort();
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    while (true) {
                        try {
                            final Socket conn = listener.accept();
                            Thread worker = new Thread(new Runnable() {
                                @Override
                                public void run() {
                                    try {
                                        handleConnection(conn);
                                    } catch (Exception ignored) {
                                    } finally {
                                        try { conn.close(); } catch (Exception ignored) {}
                                    }
                                }
                            });
                            worker.setDaemon(true);
                            worker.start();
                        } catch (Exception e) {
                            if (listener.isClosed()) break;
                        }
                    }
                }
            });
            t.setDaemon(true);
            t.start();
        } catch (Exception e) {
            port = 0;
        }
        return port;
    }

    public static String key() {
        if (wsKey == null) wsKey = ApiClient.deriveWsKey();
        return wsKey;
    }

    private static final long STREAM_TTL = 24 * 3600L;
    private static final long IMAGE_TTL = 0L; // image tokens do not expire

    private static byte[] tokenKey(String purpose) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        return md.digest((key() + ":" + purpose).getBytes(StandardCharsets.UTF_8));
    }

    private static String seal(String purpose, String value, long ttlSeconds) {
        try {
            byte[] nonce = new byte[12];
            new SecureRandom().nextBytes(nonce);
            long exp = ttlSeconds <= 0 ? 0L : System.currentTimeMillis() / 1000L + ttlSeconds;
            String payload = exp + "|" + value;
            Cipher c = Cipher.getInstance("AES/GCM/NoPadding");
            c.init(Cipher.ENCRYPT_MODE, new SecretKeySpec(tokenKey(purpose), "AES"),
                    new GCMParameterSpec(128, nonce));
            byte[] ct = c.doFinal(payload.getBytes(StandardCharsets.UTF_8));
            byte[] out = new byte[nonce.length + ct.length];
            System.arraycopy(nonce, 0, out, 0, nonce.length);
            System.arraycopy(ct, 0, out, nonce.length, ct.length);
            return Base64.encodeToString(out, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
        } catch (Exception e) {
            return null;
        }
    }

    private static String open(String purpose, String token) {
        if (token == null || token.isEmpty() || token.length() > 4096) return null;
        try {
            byte[] raw = Base64.decode(token, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
            if (raw.length < 13) return null;
            byte[] nonce = new byte[12];
            System.arraycopy(raw, 0, nonce, 0, 12);
            Cipher c = Cipher.getInstance("AES/GCM/NoPadding");
            c.init(Cipher.DECRYPT_MODE, new SecretKeySpec(tokenKey(purpose), "AES"),
                    new GCMParameterSpec(128, nonce));
            byte[] pt = c.doFinal(raw, 12, raw.length - 12);
            String payload = new String(pt, StandardCharsets.UTF_8);
            int bar = payload.indexOf('|');
            if (bar <= 0) return null;
            long exp = Long.parseLong(payload.substring(0, bar));
            if (exp != 0L && exp < System.currentTimeMillis() / 1000L) return null;
            return payload.substring(bar + 1);
        } catch (Exception e) {
            return null;
        }
    }

    private static String tokenFor(String upstream) {
        return seal("stream", upstream, STREAM_TTL);
    }

    private static String decodeToken(String token) {
        String url = open("stream", token);
        if (url != null && (url.startsWith("http://") || url.startsWith("https://"))) return url;
        return null;
    }

    public static String playlistUrl(String upstream) {
        if (port <= 0) return upstream;
        return "http://127.0.0.1:" + port + "/stream/" + tokenFor(upstream) + "/playlist.m3u8";
    }

    public static String subtitleUrl(String vodId, int episode) {
        if (port <= 0 || !ApiClient.hasSubtitle(vodId, episode)) return null;
        return "http://127.0.0.1:" + port + "/subtitle/" + vodId + "/" + episode + ".vtt";
    }

    private static Resp fetch(String urlStr, String range) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(urlStr).openConnection();
        c.setConnectTimeout(20000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "Mozi");
        c.setRequestProperty("Accept-Encoding", "identity");
        if (range != null && !range.isEmpty()) c.setRequestProperty("Range", range);
        Resp r = new Resp();
        r.status = c.getResponseCode();
        InputStream is = r.status >= 400 ? c.getErrorStream() : c.getInputStream();
        r.body = is == null ? new byte[0] : ApiClient.readAll(is);
        if (is != null) is.close();
        r.contentRange = c.getHeaderField("Content-Range");
        r.contentType = c.getContentType();
        c.disconnect();
        return r;
    }

    private static String reason(int status) {
        switch (status) {
            case 200: return "OK";
            case 204: return "No Content";
            case 206: return "Partial Content";
            case 400: return "Bad Request";
            case 403: return "Forbidden";
            case 404: return "Not Found";
            case 502: return "Bad Gateway";
            default: return "Error";
        }
    }

    private static void respond(OutputStream out, int status, String contentType,
                                String extra, byte[] body, boolean head) throws IOException {
        StringBuilder h = new StringBuilder();
        h.append("HTTP/1.1 ").append(status).append(' ').append(reason(status)).append("\r\n");
        h.append("Content-Type: ").append(contentType).append("\r\n");
        h.append("Content-Length: ").append(body.length).append("\r\n");
        h.append("Connection: close\r\n");
        if (extra != null && !extra.isEmpty()) h.append(extra);
        h.append("\r\n");
        out.write(h.toString().getBytes(StandardCharsets.UTF_8));
        if (!head) out.write(body);
        out.flush();
    }

    private static void respondJson(OutputStream out, JSONObject obj, int status, boolean head)
            throws IOException {
        respond(out, status, "application/json; charset=utf-8",
                "Cache-Control: no-store\r\n", obj.toString().getBytes(StandardCharsets.UTF_8), head);
    }

    private static byte[] loadAsset(String name) {
        if (appCtx == null) return null;
        try (InputStream in = appCtx.getAssets().open(name)) {
            return ApiClient.readAll(in);
        } catch (Exception e) {
            return null;
        }
    }

    private static byte[] loadSrt(String vod, int episode) {
        if (appCtx == null) return null;
        String path;
        if ("659701755".equals(vod) && episode >= 1 && episode <= 10) {
            path = String.format(Locale.US, "subtitles/mr-robot-s01/S01E%02d.srt", episode);
        } else {
            path = String.format(Locale.US, "subtitles/%s/E%02d.srt", vod, episode);
        }
        return loadAsset(path);
    }

    public static String srtToVtt(String text) {
        if (text.startsWith("\uFEFF")) text = text.substring(1);
        text = text.replace("\r\n", "\n").replace("\r", "\n");
        text = text.replaceAll("</?font[^>]*>", "");
        text = text.replaceAll("\\{\\\\an\\d+\\}", "");
        text = text.replaceAll("(\\d{2}:\\d{2}:\\d{2}),(\\d{3})", "$1.$2");
        return "WEBVTT\n\n" + text.trim() + "\n";
    }

    private static String readHeaderLine(InputStream in) throws IOException {
        ByteArrayOutputStream buf = new ByteArrayOutputStream();
        int b;
        boolean any = false;
        while ((b = in.read()) != -1) {
            any = true;
            if (b == '\n') break;
            if (b != '\r') buf.write(b);
        }
        if (!any) return null;
        return new String(buf.toByteArray(), StandardCharsets.UTF_8);
    }

    private static Map<String, String> parseQuery(String query) {
        Map<String, String> out = new HashMap<>();
        if (query == null || query.isEmpty()) return out;
        String[] pairs = query.split("&");
        for (String pair : pairs) {
            int eq = pair.indexOf('=');
            try {
                String k = eq >= 0 ? pair.substring(0, eq) : pair;
                String v = eq >= 0 ? pair.substring(eq + 1) : "";
                k = URLDecoder.decode(k, "UTF-8");
                v = URLDecoder.decode(v, "UTF-8");
                out.put(k, v);
            } catch (Exception ignored) {}
        }
        return out;
    }

    // ------------------------------------------------------------------
    // JSON views for the web frontend
    // ------------------------------------------------------------------
    private static String picUrl(String pic) {
        if (pic == null || pic.isEmpty()) return "";
        String token = seal("image", pic, IMAGE_TTL);
        return token == null ? "" : "/api/image?t=" + token;
    }

    private static JSONObject videoJson(ApiClient.VideoItem v) {
        JSONObject o = new JSONObject();
        try {
            o.put("id", v.id);
            o.put("name", v.name);
            o.put("year", v.year);
            o.put("pic", picUrl(v.pic));
        } catch (Exception ignored) {}
        return o;
    }

    private static JSONArray videosJson(List<ApiClient.VideoItem> items) {
        JSONArray arr = new JSONArray();
        if (items != null) {
            for (ApiClient.VideoItem v : items) arr.put(videoJson(v));
        }
        return arr;
    }

    private static JSONObject progressJson(ProgressStore.Record r) {
        JSONObject o = new JSONObject();
        try {
            o.put("vod_id", r.vodId);
            o.put("episode", r.episode);
            o.put("position", r.position);
            o.put("duration", r.duration);
            o.put("completed", r.completed);
            o.put("updated", r.updated);
            o.put("vod_name", r.vodName);
            o.put("pic", r.pic);
            o.put("episode_title", r.episodeTitle);
        } catch (Exception ignored) {}
        return o;
    }

    private static JSONArray progressArray(List<ProgressStore.Record> items) {
        JSONArray arr = new JSONArray();
        if (items != null) {
            for (ProgressStore.Record r : items) arr.put(progressJson(r));
        }
        return arr;
    }

    private static JSONObject detailJson(ApiClient.Detail d) {
        JSONObject o = new JSONObject();
        try {
            o.put("id", d.id);
            o.put("name", d.name);
            o.put("pic", picUrl(d.pic));
            o.put("year", d.year);
            o.put("rating", d.rating);
            o.put("tag", d.tag);
            o.put("blurb", d.blurb);
            o.put("actor", d.actor);
            o.put("director", d.director);
            o.put("area", d.area);
            JSONArray series = new JSONArray();
            for (ApiClient.Series s : d.series) {
                JSONObject so = new JSONObject();
                so.put("id", s.id);
                so.put("name", s.name);
                so.put("default", s.isDefault);
                series.put(so);
            }
            o.put("series", series);
            JSONArray eps = new JSONArray();
            for (ApiClient.Episode ep : d.episodes) {
                JSONObject eo = new JSONObject();
                eo.put("episode", ep.episode);
                eo.put("title", ep.title);
                eo.put("duration", ep.duration);
                eo.put("duration_seconds", ep.durationSeconds);
                eo.put("stream", "/stream/" + tokenFor(ep.url) + "/playlist.m3u8");
                eo.put("subtitle", ep.subtitle
                        ? "/api/subtitle/" + d.id + "/" + ep.episode + ".vtt"
                        : JSONObject.NULL);
                eo.put("progress", ep.progress != null ? progressJson(ep.progress) : JSONObject.NULL);
                eps.put(eo);
            }
            o.put("episodes", eps);
        } catch (Exception ignored) {}
        return o;
    }

    private static void handleProgressPost(OutputStream out, byte[] body, boolean head)
            throws IOException {
        try {
            JSONObject payload = new JSONObject(new String(body, StandardCharsets.UTF_8));
            String vodId = payload.optString("vod_id", "").trim();
            int episode = payload.optInt("episode", 0);
            double position = payload.optDouble("position", 0.0);
            double duration = payload.optDouble("duration", 0.0);
            boolean completed = payload.optBoolean("completed", false);
            String vodName = payload.has("vod_name") && !payload.isNull("vod_name")
                    ? payload.optString("vod_name") : null;
            String pic = payload.has("pic") && !payload.isNull("pic")
                    ? payload.optString("pic") : null;
            String epTitle = payload.has("episode_title") && !payload.isNull("episode_title")
                    ? payload.optString("episode_title") : null;
            ProgressStore.Record r = ProgressStore.update(appCtx, vodId, episode,
                    position, duration, completed, vodName, pic, epTitle);
            if (r == null) {
                JSONObject err = new JSONObject();
                err.put("error", "vod_id and episode are required");
                respondJson(out, err, 400, head);
                return;
            }
            respondJson(out, progressJson(r), 200, head);
        } catch (Exception e) {
            JSONObject err = new JSONObject();
            try { err.put("error", String.valueOf(e.getMessage())); } catch (Exception ignored) {}
            respondJson(out, err, 400, head);
        }
    }

    private static void handleConnection(Socket socket) throws Exception {
        socket.setSoTimeout(15000);
        InputStream in = socket.getInputStream();
        OutputStream out = socket.getOutputStream();
        String first = readHeaderLine(in);
        if (first == null) return;
        String[] parts = first.trim().split("\\s+");
        String method = parts.length > 0 ? parts[0] : "";
        String target = parts.length > 1 ? parts[1] : "/";
        Map<String, String> headers = new HashMap<>();
        String line;
        while ((line = readHeaderLine(in)) != null) {
            if (line.isEmpty()) break;
            int idx = line.indexOf(':');
            if (idx > 0) {
                headers.put(line.substring(0, idx).trim().toLowerCase(Locale.US),
                        line.substring(idx + 1).trim());
            }
        }
        boolean head = "HEAD".equals(method);
        int qi = target.indexOf('?');
        String pathOnly = qi >= 0 ? target.substring(0, qi) : target;
        String query = qi >= 0 ? target.substring(qi + 1) : "";
        Map<String, String> params = parseQuery(query);

        if ("POST".equals(method)) {
            int len = 0;
            try { len = Integer.parseInt(headers.get("content-length")); } catch (Exception ignored) {}
            if (len < 0 || len > 65536) len = 0;
            byte[] body = new byte[len];
            int off = 0;
            while (off < len) {
                int n = in.read(body, off, len - off);
                if (n <= 0) break;
                off += n;
            }
            if ("/api/progress".equals(pathOnly)) {
                handleProgressPost(out, body, head);
            } else {
                respondJson(out, new JSONObject().put("error", "not found"), 404, head);
            }
            return;
        }
        if (!"GET".equals(method) && !head) {
            respond(out, 404, "text/plain", null, "not found".getBytes(StandardCharsets.UTF_8), head);
            return;
        }

        try {
            // ---- static web files ----
            String staticName = null;
            String staticType = null;
            if ("/".equals(pathOnly) || "/index.html".equals(pathOnly)) {
                staticName = "web/index.html";
                staticType = "text/html; charset=utf-8";
            } else if ("/app.js".equals(pathOnly)) {
                staticName = "web/app.js";
                staticType = "application/javascript; charset=utf-8";
            } else if ("/style.css".equals(pathOnly)) {
                staticName = "web/style.css";
                staticType = "text/css; charset=utf-8";
            } else if ("/hls.min.js".equals(pathOnly)) {
                staticName = "web/hls.min.js";
                staticType = "application/javascript; charset=utf-8";
            } else if ("/logo.svg".equals(pathOnly)) {
                staticName = "web/logo.svg";
                staticType = "image/svg+xml; charset=utf-8";
            } else if ("/favicon.svg".equals(pathOnly)) {
                staticName = "web/favicon.svg";
                staticType = "image/svg+xml; charset=utf-8";
            }
            if (staticName != null) {
                byte[] body = loadAsset(staticName);
                if (body == null) {
                    respond(out, 404, "text/plain", null, "not found".getBytes(StandardCharsets.UTF_8), head);
                } else {
                    String cache = staticName.endsWith("hls.min.js")
                            ? "Cache-Control: public, max-age=86400\r\n"
                            : "Cache-Control: no-cache\r\n";
                    respond(out, 200, staticType, cache, body, head);
                }
                return;
            }
            if ("/favicon.ico".equals(pathOnly)) {
                respond(out, 204, "image/x-icon", null, new byte[0], head);
                return;
            }

            // ---- API ----
            if ("/api/home".equals(pathOnly)) {
                ApiClient api = new ApiClient(appCtx);
                List<ApiClient.VideoItem> hot = api.hotSearch();
                List<ApiClient.Channel> channels;
                try {
                    channels = api.channels();
                } catch (Exception e) {
                    channels = new java.util.ArrayList<>();
                }
                JSONObject o = new JSONObject();
                o.put("featured", hot.isEmpty() ? JSONObject.NULL : videoJson(hot.get(0)));
                o.put("hot", videosJson(hot));
                JSONArray chArr = new JSONArray();
                for (ApiClient.Channel ch : channels) {
                    JSONObject co = new JSONObject();
                    co.put("id", ch.id);
                    co.put("name", ch.name);
                    chArr.put(co);
                }
                o.put("channels", chArr);
                o.put("continue", progressArray(ProgressStore.all()));
                respondJson(out, o, 200, head);
                return;
            }
            if ("/api/search".equals(pathOnly)) {
                String q = params.containsKey("q") ? params.get("q").trim() : "";
                JSONObject o = new JSONObject();
                if (q.isEmpty()) {
                    o.put("items", new JSONArray());
                } else {
                    ApiClient api = new ApiClient(appCtx);
                    o.put("items", videosJson(api.search(q, 1)));
                }
                respondJson(out, o, 200, head);
                return;
            }
            if ("/api/channel".equals(pathOnly)) {
                String id = params.containsKey("id") ? params.get("id") : "";
                int page = 1;
                try { page = Integer.parseInt(params.get("page")); } catch (Exception ignored) {}
                ApiClient api = new ApiClient(appCtx);
                JSONObject o = new JSONObject();
                o.put("items", videosJson(api.channelInfo(id, page)));
                respondJson(out, o, 200, head);
                return;
            }
            if ("/api/detail".equals(pathOnly)) {
                String id = params.containsKey("id") ? params.get("id") : "";
                if (id.isEmpty()) {
                    respondJson(out, new JSONObject().put("error", "missing id"), 400, head);
                    return;
                }
                ApiClient api = new ApiClient(appCtx);
                respondJson(out, detailJson(api.detail(id)), 200, head);
                return;
            }
            if ("/api/progress".equals(pathOnly)) {
                JSONObject o = new JSONObject();
                o.put("items", progressArray(ProgressStore.all()));
                respondJson(out, o, 200, head);
                return;
            }
            if ("/api/image".equals(pathOnly)) {
                String token = params.containsKey("t") ? params.get("t") : "";
                String url = open("image", token);
                if (url == null || url.isEmpty()) {
                    respond(out, 403, "text/plain", null, "forbidden".getBytes(StandardCharsets.UTF_8), head);
                    return;
                }
                String host;
                try {
                    host = new URL(url).getHost();
                } catch (Exception e) {
                    host = "";
                }
                if (!(host.equals("q2w7.com") || host.endsWith(".q2w7.com"))) {
                    respond(out, 403, "text/plain", null, "forbidden".getBytes(StandardCharsets.UTF_8), head);
                    return;
                }
                Resp r = fetch(url, null);
                if (r.status != 200) {
                    respond(out, 502, "text/plain", null,
                            ("upstream HTTP " + r.status).getBytes(StandardCharsets.UTF_8), head);
                    return;
                }
                String ct = r.contentType != null && !r.contentType.isEmpty()
                        ? r.contentType : "image/jpeg";
                respond(out, 200, ct, "Cache-Control: public, max-age=86400\r\n", r.body, head);
                return;
            }
            if (pathOnly.startsWith("/api/subtitle/")) {
                String rest = pathOnly.substring("/api/subtitle/".length());
                if (rest.endsWith(".vtt")) {
                    String name = rest.substring(0, rest.length() - 4);
                    int slash = name.lastIndexOf('/');
                    if (slash > 0) {
                        String vod = name.substring(0, slash);
                        try {
                            int ep = Integer.parseInt(name.substring(slash + 1));
                            byte[] srt = loadSrt(vod, ep);
                            if (srt != null) {
                                String vtt = srtToVtt(new String(srt, StandardCharsets.UTF_8));
                                respond(out, 200, "text/vtt; charset=utf-8",
                                        "Cache-Control: public, max-age=3600\r\n",
                                        vtt.getBytes(StandardCharsets.UTF_8), head);
                                return;
                            }
                        } catch (Exception ignored) {}
                    }
                }
                respond(out, 404, "text/plain", null, "not found".getBytes(StandardCharsets.UTF_8), head);
                return;
            }
            if (pathOnly.startsWith("/stream/")) {
                String rest = pathOnly.substring("/stream/".length());
                int slash = rest.indexOf('/');
                String token = slash >= 0 ? rest.substring(0, slash) : rest;
                String tail = slash >= 0 ? rest.substring(slash + 1) : "";
                String upstream = decodeToken(token);
                if (upstream == null) {
                    respond(out, 404, "text/plain", null, "bad token".getBytes(StandardCharsets.UTF_8), head);
                    return;
                }
                String clean = upstream;
                int uq = clean.indexOf('?');
                if (uq >= 0) clean = clean.substring(0, uq);
                int lastSlash = clean.lastIndexOf('/');
                String base = lastSlash > 0 ? clean.substring(0, lastSlash) : clean;

                if ("playlist.m3u8".equals(tail)) {
                    String signed = ApiClient.signStreamUrl(upstream, key());
                    Resp r = fetch(signed, null);
                    if (r.status != 200) {
                        respond(out, 502, "text/plain", null,
                                ("playlist upstream HTTP " + r.status).getBytes(StandardCharsets.UTF_8), head);
                        return;
                    }
                    String text = new String(r.body, StandardCharsets.UTF_8);
                    StringBuilder body = new StringBuilder();
                    String[] lines = text.split("\n", -1);
                    for (int i = 0; i < lines.length; i++) {
                        String lineStr = lines[i];
                        if (lineStr.endsWith("\r")) lineStr = lineStr.substring(0, lineStr.length() - 1);
                        String item = lineStr.trim();
                        if (item.isEmpty() || item.startsWith("#")) {
                            body.append(lineStr).append('\n');
                        } else {
                            String rel;
                            if (item.startsWith("http://") || item.startsWith("https://") || item.startsWith("/")) {
                                int iq = item.indexOf('?');
                                String p = iq >= 0 ? item.substring(0, iq) : item;
                                String q = iq >= 0 ? item.substring(iq) : "";
                                int ls = p.lastIndexOf('/');
                                rel = (ls >= 0 ? p.substring(ls + 1) : p) + q;
                            } else {
                                rel = item;
                            }
                            body.append("seg/").append(rel).append('\n');
                        }
                    }
                    if (body.length() > 0 && body.charAt(body.length() - 1) != '\n') body.append('\n');
                    respond(out, 200, "application/vnd.apple.mpegurl",
                            "Cache-Control: no-store\r\n", body.toString().getBytes(StandardCharsets.UTF_8), head);
                    return;
                } else if (tail.startsWith("seg/")) {
                    String rel = tail.substring("seg/".length());
                    String upstreamUrl = base + "/" + rel;
                    String signed = ApiClient.signStreamUrl(upstreamUrl, key());
                    Resp r = fetch(signed, headers.get("range"));
                    if (r.status >= 400) {
                        respond(out, 502, "text/plain", null,
                                ("segment upstream HTTP " + r.status).getBytes(StandardCharsets.UTF_8), head);
                        return;
                    }
                    StringBuilder extra = new StringBuilder();
                    extra.append("Accept-Ranges: bytes\r\n");
                    extra.append("Cache-Control: no-store\r\n");
                    if (r.contentRange != null && !r.contentRange.isEmpty()) {
                        extra.append("Content-Range: ").append(r.contentRange).append("\r\n");
                    }
                    respond(out, r.status, "video/mp2t", extra.toString(), r.body, head);
                    return;
                }
            }
            respond(out, 404, "text/plain", null, "not found".getBytes(StandardCharsets.UTF_8), head);
        } catch (Exception e) {
            JSONObject err = new JSONObject();
            try { err.put("error", String.valueOf(e.getMessage())); } catch (Exception ignored) {}
            respondJson(out, err, 502, head);
        }
    }
}
