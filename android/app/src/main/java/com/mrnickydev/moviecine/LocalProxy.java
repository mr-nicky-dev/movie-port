package com.mrnickydev.moviecine;

import android.content.Context;
import android.util.Base64;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/** Small local HTTP proxy for HLS playlists/segments and subtitles. */
public final class LocalProxy {
    private static volatile int port = 0;
    private static volatile String wsKey = null;
    private static volatile Context appCtx = null;

    private static final class Resp {
        int status;
        byte[] body;
        String contentRange;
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

    private static String tokenFor(String upstream) {
        String raw = Base64.encodeToString(upstream.getBytes(StandardCharsets.UTF_8),
                Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
        String sig = ApiClient.hmacHex(key(), raw).substring(0, 16);
        return raw + "." + sig;
    }

    private static String decodeToken(String token) {
        int dot = token.lastIndexOf('.');
        if (dot <= 0) return null;
        String raw = token.substring(0, dot);
        String sig = token.substring(dot + 1);
        String expected = ApiClient.hmacHex(key(), raw).substring(0, 16);
        if (!sig.equals(expected)) return null;
        try {
            int pad = (4 - raw.length() % 4) % 4;
            StringBuilder sb = new StringBuilder(raw);
            for (int i = 0; i < pad; i++) sb.append('=');
            byte[] bytes = Base64.decode(sb.toString(),
                    Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
            String url = new String(bytes, StandardCharsets.UTF_8);
            if (url.startsWith("http://") || url.startsWith("https://")) return url;
        } catch (Exception ignored) {}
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
        c.disconnect();
        return r;
    }

    private static String reason(int status) {
        switch (status) {
            case 200: return "OK";
            case 206: return "Partial Content";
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

    private static byte[] loadSrt(String vod, int episode) {
        if (appCtx == null) return null;
        String path;
        if ("659701755".equals(vod) && episode >= 1 && episode <= 10) {
            path = String.format(Locale.US, "subtitles/mr-robot-s01/S01E%02d.srt", episode);
        } else {
            path = String.format(Locale.US, "subtitles/%s/E%02d.srt", vod, episode);
        }
        try (InputStream in = appCtx.getAssets().open(path)) {
            return ApiClient.readAll(in);
        } catch (Exception e) {
            return null;
        }
    }

    public static String srtToVtt(String text) {
        if (text.startsWith("\uFEFF")) text = text.substring(1);
        text = text.replace("\r\n", "\n").replace("\r", "\n");
        text = text.replaceAll("</?font[^>]*>", "");
        text = text.replaceAll("\\{\\\\an\\d+\\}", "");
        text = text.replaceAll("(\\d{2}:\\d{2}:\\d{2}),(\\d{3})", "$1.$2");
        return "WEBVTT\n\n" + text.trim() + "\n";
    }

    private static void handleConnection(Socket socket) throws Exception {
        socket.setSoTimeout(15000);
        BufferedReader reader = new BufferedReader(new InputStreamReader(
                socket.getInputStream(), StandardCharsets.UTF_8));
        String first = reader.readLine();
        if (first == null) return;
        String[] parts = first.trim().split("\\s+");
        String method = parts.length > 0 ? parts[0] : "";
        String target = parts.length > 1 ? parts[1] : "/";
        Map<String, String> headers = new HashMap<>();
        String line;
        while ((line = reader.readLine()) != null) {
            if (line.isEmpty()) break;
            int idx = line.indexOf(':');
            if (idx > 0) {
                headers.put(line.substring(0, idx).trim().toLowerCase(Locale.US),
                        line.substring(idx + 1).trim());
            }
        }
        OutputStream out = socket.getOutputStream();
        boolean head = "HEAD".equals(method);
        if (!"GET".equals(method) && !head) {
            respond(out, 404, "text/plain", null, "not found".getBytes(StandardCharsets.UTF_8), head);
            return;
        }
        int qi = target.indexOf('?');
        String pathOnly = qi >= 0 ? target.substring(0, qi) : target;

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
        } else if (pathOnly.startsWith("/subtitle/")) {
            String rest = pathOnly.substring("/subtitle/".length());
            if (rest.endsWith(".vtt")) {
                String name = rest.substring(0, rest.length() - 4);
                int slash = name.lastIndexOf('/');
                if (slash > 0) {
                    String vod = name.substring(0, slash);
                    String epStr = name.substring(slash + 1);
                    try {
                        int ep = Integer.parseInt(epStr);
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
        }
        respond(out, 404, "text/plain", null, "not found".getBytes(StandardCharsets.UTF_8), head);
    }
}
