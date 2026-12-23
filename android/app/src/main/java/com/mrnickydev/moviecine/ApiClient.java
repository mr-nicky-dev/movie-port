package com.mrnickydev.moviecine;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;

import javax.crypto.Cipher;
import javax.crypto.Mac;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/** Lightweight MovieCine API client. Uses only Android/Java built-in APIs. */
public final class ApiClient {
    public static final String BOOTSTRAP_BASE = "https://ssh2.ie2y.com/";
    private static final String AES_KEY = "0123456789123456";
    private static final String AES_IV = "2015030120123456";
    private static final String SIGN_SECRET = "47Q8tBqO4YqrMHf4";
    private static final String DEVICE_ENCRYPT_KEY = "Zox882LYjEn4Rqpa";
    private static final String STREAM_CK = "92b991dfcf878f362f6044f3d6e013255c0726617e4d17858890ecdab1d291c7";
    private static final int STREAM_CK_P = 0;
    private static final String APP_ID = "movieid";
    private static final String PACKAGE = "com.moviecine.movie_id";
    private static final String VERSION = "30003";
    private static final String CHANNEL = "movieid_sh_1000";

    private static final String WS_KEY_TABLE =
            "b81ae4c812cfec66b27d503a6d8bffb5 0197c28a07355e2947af5159445f1814 "
            + "da231a790e4c0acd27f96addea705af8 24e36876e1694c638f674448752fab50 "
            + "dd28733335123d986ef15f9cb34c5be1 ada064515a0e838c6aff3a2b8d442945 "
            + "6802d78642ec37e88f23415c8612ccc7 00cd268e7a5096c47278bc0436e97173 "
            + "c1337d3265888f78ed63ad220b30761b 8f5cc5079cbe19de656e627a7521b68d "
            + "4ac8ce4c1133afa0b0f08e25d41e7fb5 7b3b9467ee1dbd9ec3fca4415a9e9f51 "
            + "5ae67d1184069b5aaadc2eaaa1429927 374a89cfc4b82d1cfc9ffedc204ccd13 "
            + "03206b271cb97876283cf17d63ad99d4 ac13b7ec6fbc3458b1f05c8f88f1d3a8 "
            + "4a8d980adc1fad167fb53beb3d17aa14 85d6b9fe6c61604d9aadebb8c6e0b3df "
            + "436b52c6a7605fb76dda84583370d65e 7be33a26479cbda09782ef2cfc94a6f3 "
            + "620382e94c5129a23bba4aa35eeba8a0 ecbca2e4cf315288ca531943dfd673e2 "
            + "e11596204cc4929db84c0fb64af546a7 dc52885983159e98c9862095c43412ef "
            + "2e7aa563136753979e09d68a07fac795 f6fea558e1c930b274aa7ff8122cbec7 "
            + "a5b089b560005225df705142367fbb80 4a6a499dc81d440cc3d510c2411603d1 "
            + "bff828f72dadb6305f31b8c1b68ed321 9f765a58095b199d75b77e1fb34fa42d "
            + "52e6a37bb1f2f06e0a1ab0efaa0def35 4266b51b8769aaa14c87acdf85840996 "
            + "508e26c156b16fbceaa07d13494db06d c4f383454aa24a23c2a469c528d5d718 "
            + "213ad579aa253db33b18918587a6277b f820d8dc7241d610660bab648d0b2aaa "
            + "7da175b43e3ebc570587eb50edd88709 592adef639a8de9ac9814d2a5b5e7d1c "
            + "909d976552c361881f327e00c10c17ec f9e79a1abceb8f24491910f2d58a3ada "
            + "277731d9a763071a5ff39b58a4ede39e 233b72057a91054ea6abec07cdb56c21 "
            + "3d92a68c8ef074f57e31979a28f01abc 8c48cc2aa0359fba715a6b1d1b67c2ad "
            + "b0c3d7bbdc20b582873af41740a44edb 7333d7c8ba4ad86aa8ad3bfb817b888c "
            + "0574b2aec39e0eb6de17ecae8100641c 2bc698c1646545055f7b4988491101a0 "
            + "d78e64b85fe8bd86d94fba82680140c8 8ac770d91fd04c262f7ee4caa028a74a "
            + "5d3aba52931975ac6fbf8eef0c57768c fef131be5c2494fc76f1a3f8b7c01657 "
            + "6102bb4785e43d5748787fa33ff64997 135af72c38a82ac9c17cd903605e0ca7 "
            + "be653db7884ba111fa9240a1bc5cfc62 d4659138b6856db6aecc219574bfff11 "
            + "77f71bc1a4e496e53cd435f5de451074 4cef246b4ffb4d8adbd050c0415d069f "
            + "b4330e0ed8cc8d50e6708a20509192a0 0499d1c9795aedbcd3282f1a8076b927 "
            + "17ce95e3d2a0862a42e4f55100c89154 9dfc5415d2e988670aaac0a7c37cb8d6 "
            + "7a63e9e5d68a274fccf929049b351cb9 e8ddf1933c5e2c4fd74d90f9312311d9";

    public static final class VideoItem {
        public String id = "";
        public String name = "";
        public String year = "";
        public String pic = "";
    }

    public static final class Channel {
        public String id = "";
        public String name = "";
    }

    public static final class Episode {
        public int episode;
        public String title = "";
        public String duration = "";
        public long durationSeconds;
        public String url = "";
        public boolean subtitle;
        public ProgressStore.Record progress;
    }

    public static final class Series {
        public String id = "";
        public String name = "";
        public boolean isDefault;
    }

    public static final class Detail {
        public String id = "";
        public String name = "?";
        public String pic = "";
        public String year = "";
        public String rating = "";
        public String tag = "";
        public String blurb = "";
        public String actor = "";
        public String director = "";
        public String area = "";
        public List<Series> series = new ArrayList<>();
        public List<Episode> episodes = new ArrayList<>();
    }

    private final Context appCtx;
    private final SharedPreferences prefs;
    private String deviceId;
    private String androidId;
    private String base;
    private String token;
    private boolean inited;

    public ApiClient(Context ctx) {
        appCtx = ctx.getApplicationContext();
        prefs = appCtx.getSharedPreferences("moviecine_api", Context.MODE_PRIVATE);
        deviceId = prefs.getString("device_id", "");
        if (deviceId.isEmpty()) {
            deviceId = UUID.randomUUID().toString().replace("-", "").substring(0, 16);
            prefs.edit().putString("device_id", deviceId).apply();
        }
        androidId = prefs.getString("androidid", deviceId);
        base = prefs.getString("base", "");
        if (base.isEmpty()) base = BOOTSTRAP_BASE;
        token = prefs.getString("token", "");
        inited = prefs.getBoolean("inited", false);
    }

    private void save() {
        prefs.edit()
                .putString("device_id", deviceId)
                .putString("androidid", androidId)
                .putString("base", base)
                .putString("token", token)
                .putBoolean("inited", inited)
                .apply();
    }

    public static long nowMs() {
        return System.currentTimeMillis();
    }

    private static String hex(byte[] bytes, boolean upper) {
        StringBuilder sb = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) {
            String h = Integer.toHexString(b & 0xff);
            if (h.length() == 1) sb.append('0');
            sb.append(h);
        }
        String s = sb.toString();
        return upper ? s.toUpperCase(Locale.US) : s;
    }

    public static String md5Hex(String data, boolean upper) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            return hex(md.digest(data.getBytes(StandardCharsets.UTF_8)), upper);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static String hmacHex(String key, String data) {
        try {
            Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
            return hex(mac.doFinal(data.getBytes(StandardCharsets.UTF_8)), false);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    private static byte[] rc4(byte[] key, byte[] data) {
        int[] s = new int[256];
        for (int i = 0; i < 256; i++) s[i] = i;
        int j = 0;
        for (int i = 0; i < 256; i++) {
            j = (j + s[i] + (key[i % key.length] & 0xff)) & 0xff;
            int t = s[i]; s[i] = s[j]; s[j] = t;
        }
        byte[] out = new byte[data.length];
        int i = 0; j = 0;
        for (int n = 0; n < data.length; n++) {
            i = (i + 1) & 0xff;
            j = (j + s[i]) & 0xff;
            int t = s[i]; s[i] = s[j]; s[j] = t;
            int k = s[(s[i] + s[j]) & 0xff];
            out[n] = (byte) (data[n] ^ k);
        }
        return out;
    }

    private static byte[] hexDecode(String s) {
        int n = s.length() / 2;
        byte[] out = new byte[n];
        for (int i = 0; i < n; i++) {
            out[i] = (byte) Integer.parseInt(s.substring(i * 2, i * 2 + 2), 16);
        }
        return out;
    }

    public static String deriveWsKey() {
        String[] tokens = WS_KEY_TABLE.trim().split("\\s+");
        byte[] tableKey = tokens[STREAM_CK_P % tokens.length].getBytes(StandardCharsets.US_ASCII);
        byte[] out = rc4(tableKey, hexDecode(STREAM_CK));
        return new String(out, StandardCharsets.US_ASCII);
    }

    public static String signStreamUrl(String url, String key) {
        String base = url;
        int qi = url.indexOf('?');
        if (qi >= 0) base = url.substring(0, qi);
        String path;
        int scheme = base.indexOf("://");
        if (scheme >= 0) {
            String rest = base.substring(scheme + 3);
            int slash = rest.indexOf('/');
            path = slash >= 0 ? rest.substring(slash) : "/";
        } else {
            path = base;
        }
        String wsTime = Long.toHexString(System.currentTimeMillis() / 1000L);
        String secret = md5Hex(key + path + wsTime, false);
        String sep = url.indexOf('?') >= 0 ? "&" : "?";
        return url + sep + "wsSecret=" + secret + "&wsTime=" + wsTime;
    }

    private static String enc(String s) {
        try {
            return URLEncoder.encode(s, "UTF-8");
        } catch (Exception e) {
            return s;
        }
    }

    private Map<String, String> headers() {
        String curTime = String.valueOf(nowMs());
        String sign = md5Hex(SIGN_SECRET + deviceId + curTime, true);
        Map<String, String> h = new LinkedHashMap<>();
        h.put("User-Agent", "okhttp/3.10.0");
        h.put("Content-Type", "application/x-www-form-urlencoded");
        h.put("app_id", APP_ID);
        h.put("package_name", PACKAGE);
        h.put("version", VERSION);
        h.put("sys_platform", "2");
        h.put("mob_mfr", "linux");
        h.put("mobmodel", "linux");
        h.put("sysrelease", "6.1");
        h.put("device_id", deviceId);
        h.put("gaid", "");
        h.put("channel_code", CHANNEL);
        h.put("androidid", androidId);
        h.put("cur_time", curTime);
        h.put("token", token);
        h.put("sign", sign);
        h.put("is_vvv", "0");
        h.put("is_language", "0");
        h.put("is_display", "0");
        h.put("app_language", "en");
        h.put("en_al", "0");
        return h;
    }

    public static byte[] readAll(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        return out.toByteArray();
    }

    public static byte[] httpRequest(String method, String urlStr, Map<String, String> headers,
                                     byte[] body, int timeoutMs) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(urlStr).openConnection();
        c.setRequestMethod(method);
        c.setConnectTimeout(timeoutMs);
        c.setReadTimeout(timeoutMs);
        c.setInstanceFollowRedirects(true);
        c.setUseCaches(false);
        c.setRequestProperty("Accept-Encoding", "identity");
        if (headers != null) {
            for (Map.Entry<String, String> e : headers.entrySet()) {
                c.setRequestProperty(e.getKey(), e.getValue());
            }
        }
        if (body != null) {
            c.setDoOutput(true);
            c.setFixedLengthStreamingMode(body.length);
            try (OutputStream os = c.getOutputStream()) {
                os.write(body);
            }
        }
        int status = c.getResponseCode();
        InputStream is = status >= 400 ? c.getErrorStream() : c.getInputStream();
        byte[] data = is == null ? new byte[0] : readAll(is);
        if (is != null) is.close();
        c.disconnect();
        if (status >= 400) {
            throw new RuntimeException("HTTP " + status + " " + urlStr);
        }
        return data;
    }

    private Object decode(byte[] body) throws Exception {
        String text = new String(body, StandardCharsets.UTF_8).trim();
        if (text.startsWith("{") || text.startsWith("[")) {
            return text.startsWith("{") ? new JSONObject(text) : new JSONArray(text);
        }
        if (text.startsWith("error") || text.startsWith("system")) {
            throw new RuntimeException(text);
        }
        String cleaned = text.replaceAll("\\s+", "");
        byte[] raw = Base64.decode(cleaned, Base64.DEFAULT);
        if (raw.length == 0 || raw.length % 16 != 0) {
            throw new RuntimeException("bad cipher length");
        }
        Cipher cipher = Cipher.getInstance("AES/CBC/NoPadding");
        cipher.init(Cipher.DECRYPT_MODE,
                new SecretKeySpec(AES_KEY.getBytes(StandardCharsets.UTF_8), "AES"),
                new IvParameterSpec(AES_IV.getBytes(StandardCharsets.UTF_8)));
        byte[] plain = cipher.doFinal(raw);
        int pad = plain.length > 0 ? (plain[plain.length - 1] & 0xff) : 0;
        int len = (pad > 0 && pad <= 16 && pad <= plain.length) ? plain.length - pad : plain.length;
        String json = new String(plain, 0, len, StandardCharsets.UTF_8);
        return json.startsWith("[") ? new JSONArray(json) : new JSONObject(json);
    }

    private JSONObject post(String path, Map<String, String> data, String baseOverride) throws Exception {
        String b = baseOverride != null ? baseOverride : base;
        if (b.endsWith("/")) b = b.substring(0, b.length() - 1);
        String url = b + path;
        StringBuilder form = new StringBuilder();
        if (data != null) {
            for (Map.Entry<String, String> e : data.entrySet()) {
                if (form.length() > 0) form.append('&');
                form.append(enc(e.getKey())).append('=').append(enc(e.getValue()));
            }
        }
        byte[] body = form.toString().getBytes(StandardCharsets.UTF_8);
        byte[] resp = httpRequest("POST", url, headers(), body, 25000);
        return (JSONObject) decode(resp);
    }

    public synchronized void init() throws Exception {
        Map<String, String> data = new LinkedHashMap<>();
        data.put("is_install", "0");
        JSONObject r = post("/api/public/init", data, BOOTSTRAP_BASE);
        if (r.optInt("code", 0) != 10000) {
            throw new RuntimeException("init failed: " + r.optInt("code", 0));
        }
        JSONObject res = r.optJSONObject("result");
        if (res == null) res = new JSONObject();
        JSONObject sys = res.optJSONObject("sys_conf");
        String newBase = base;
        if (sys != null) {
            String v = sys.optString("api_url2", "");
            if (v.isEmpty()) v = sys.optString("api_url", "");
            if (!v.isEmpty()) newBase = v;
        }
        JSONObject user = res.optJSONObject("user_info");
        String newToken = user != null ? user.optString("token", "") : "";
        base = newBase;
        if (!newToken.isEmpty()) token = newToken;
        save();
    }

    private synchronized void ensureInit() throws Exception {
        if (token.isEmpty() || !inited) {
            init();
            inited = true;
            save();
        }
    }

    private static String pick(JSONObject o, String... keys) {
        if (o == null) return "";
        for (String k : keys) {
            String v = o.optString(k, "");
            if (!v.isEmpty() && !"null".equals(v)) return v;
        }
        return "";
    }

    private static List<VideoItem> normItems(JSONArray items) {
        List<VideoItem> out = new ArrayList<>();
        if (items == null) return out;
        for (int i = 0; i < items.length(); i++) {
            JSONObject it = items.optJSONObject(i);
            if (it == null) continue;
            String id = pick(it, "id", "vod_id");
            String name = pick(it, "name", "vod_name");
            if (id.isEmpty() || name.isEmpty()) continue;
            VideoItem v = new VideoItem();
            v.id = id;
            v.name = name;
            v.year = pick(it, "year", "vod_year");
            v.pic = pick(it, "vod_pic", "pic");
            out.add(v);
        }
        return out;
    }

    private static List<VideoItem> videosFromModules(JSONArray modules) {
        List<VideoItem> out = new ArrayList<>();
        if (modules == null) return out;
        HashSet<String> seen = new HashSet<>();
        for (int i = 0; i < modules.length(); i++) {
            JSONObject m = modules.optJSONObject(i);
            if (m == null) continue;
            JSONArray blocks = m.optJSONArray("block_list");
            if (blocks == null) continue;
            for (int j = 0; j < blocks.length(); j++) {
                JSONObject b = blocks.optJSONObject(j);
                if (b == null) continue;
                JSONObject info = b.optJSONObject("vod_info");
                if (info == null) info = new JSONObject();
                String name = pick(b, "vod_name");
                if (name.isEmpty()) name = pick(info, "vod_name");
                String id = pick(info, "id");
                if (id.isEmpty()) id = pick(b, "data_id");
                if (id.isEmpty() || name.isEmpty() || seen.contains(id)) continue;
                String pic = pick(info, "vod_pic");
                if (pic.isEmpty()) pic = pick(b, "banner_pic");
                VideoItem v = new VideoItem();
                v.id = id;
                v.name = name;
                v.year = pick(info, "vod_year");
                v.pic = pic;
                seen.add(id);
                out.add(v);
            }
        }
        return out;
    }

    public synchronized List<VideoItem> hotSearch() throws Exception {
        ensureInit();
        JSONObject r = post("/api/search/hot_search", new LinkedHashMap<String, String>(), null);
        return normItems(r.optJSONArray("result"));
    }

    public synchronized List<Channel> channels() throws Exception {
        ensureInit();
        JSONObject r = post("/api/channel/get_list", new LinkedHashMap<String, String>(), null);
        JSONArray arr = r.optJSONArray("result");
        List<Channel> out = new ArrayList<>();
        if (arr == null) return out;
        for (int i = 0; i < arr.length(); i++) {
            JSONObject ch = arr.optJSONObject(i);
            if (ch == null) continue;
            String id = pick(ch, "id");
            if (id.isEmpty()) continue;
            String name = pick(ch, "channel_name");
            if (name.isEmpty()) name = id;
            Channel c = new Channel();
            c.id = id;
            c.name = name;
            out.add(c);
        }
        return out;
    }

    public synchronized List<VideoItem> channelInfo(String channelId, int page) throws Exception {
        ensureInit();
        Map<String, String> data = new LinkedHashMap<>();
        data.put("channel_id", channelId);
        data.put("curPage", String.valueOf(page));
        data.put("pageSize", "24");
        JSONObject r = post("/api/channel/get_info", data, null);
        if (r.optInt("code", 0) != 10000) throw new RuntimeException("channel failed: " + r.optInt("code", 0));
        return videosFromModules(r.optJSONArray("result"));
    }

    public synchronized List<VideoItem> search(String keyword, int page) throws Exception {
        ensureInit();
        Map<String, String> data = new LinkedHashMap<>();
        data.put("kw", keyword);
        data.put("pn", String.valueOf(page));
        JSONObject r = post("/api/search/result", data, null);
        if (r.optInt("code", 0) != 10000) throw new RuntimeException("search failed: " + r.optInt("code", 0));
        return normItems(r.optJSONArray("result"));
    }

    public synchronized Detail detail(String vodId) throws Exception {
        ensureInit();
        String curTime = String.valueOf(nowMs());
        String sign = md5Hex(DEVICE_ENCRYPT_KEY + androidId + vodId + curTime, true);
        Map<String, String> data = new LinkedHashMap<>();
        data.put("vod_id", vodId);
        data.put("cur_time", curTime);
        data.put("sign", sign);
        data.put("audio_type", "0");
        JSONObject r = post("/api/vod/info_new", data, null);
        if (r.optInt("code", 0) != 10000) {
            String msg = pick(r, "message");
            throw new RuntimeException(msg.isEmpty() ? "detail failed: " + r.optInt("code", 0) : msg);
        }
        JSONObject d = r.optJSONObject("result");
        if (d == null) d = new JSONObject();
        Detail det = new Detail();
        String vid = pick(d, "id");
        det.id = vid.isEmpty() ? vodId : vid;
        String name = pick(d, "vod_name");
        det.name = name.isEmpty() ? "?" : name;
        det.pic = pick(d, "vod_pic");
        det.year = pick(d, "vod_year");
        det.rating = pick(d, "vod_douban_score");
        det.tag = pick(d, "vod_tag");
        det.blurb = pick(d, "vod_blurb");
        det.actor = pick(d, "vod_actor");
        det.director = pick(d, "vod_director");
        det.area = pick(d, "vod_area");
        JSONArray seriesArr = d.optJSONArray("series_info");
        if (seriesArr != null) {
            for (int i = 0; i < seriesArr.length(); i++) {
                JSONObject s = seriesArr.optJSONObject(i);
                if (s == null) continue;
                String sid = pick(s, "vod_id");
                if (sid.isEmpty()) continue;
                Series ser = new Series();
                ser.id = sid;
                ser.name = pick(s, "series");
                ser.isDefault = s.optBoolean("default", false);
                det.series.add(ser);
            }
        }
        JSONArray cols = d.optJSONArray("vod_collection");
        if (cols != null) {
            for (int i = 0; i < cols.length(); i++) {
                JSONObject ep = cols.optJSONObject(i);
                if (ep == null) continue;
                String url = pick(ep, "vod_url");
                if (url.isEmpty()) continue;
                int number = det.episodes.size() + 1;
                Episode e = new Episode();
                e.episode = number;
                e.title = pick(ep, "title");
                if (e.title.isEmpty()) e.title = String.valueOf(number);
                e.duration = pick(ep, "duration");
                try {
                    e.durationSeconds = Long.parseLong(pick(ep, "vod_duration"));
                } catch (Exception ignored) {
                    e.durationSeconds = 0;
                }
                e.url = url;
                e.subtitle = hasSubtitle(det.id, number);
                e.progress = ProgressStore.get(appCtx, det.id, number);
                det.episodes.add(e);
            }
        }
        return det;
    }

    public static boolean hasSubtitle(String vodId, int episode) {
        return "659701755".equals(vodId) && episode >= 1 && episode <= 10;
    }
}
