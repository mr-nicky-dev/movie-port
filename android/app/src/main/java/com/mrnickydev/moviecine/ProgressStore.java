package com.mrnickydev.moviecine;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/** Per-episode watch progress stored as JSON in SharedPreferences. */
public final class ProgressStore {
    public static final class Record {
        public String vodId = "";
        public int episode;
        public double position;
        public double duration;
        public boolean completed;
        public long updated;
        public String vodName = "";
        public String pic = "";
        public String episodeTitle = "";
    }

    private static SharedPreferences prefs;

    private ProgressStore() {}

    public static synchronized void init(Context ctx) {
        if (prefs == null && ctx != null) {
            prefs = ctx.getApplicationContext().getSharedPreferences("moviecine_progress", Context.MODE_PRIVATE);
        }
    }

    private static JSONObject load() {
        if (prefs == null) return new JSONObject();
        try {
            String s = prefs.getString("data", "{}");
            return new JSONObject(s);
        } catch (Exception e) {
            return new JSONObject();
        }
    }

    private static void save(JSONObject data) {
        if (prefs == null) return;
        prefs.edit().putString("data", data.toString()).apply();
    }

    private static Record fromJson(JSONObject o) {
        Record r = new Record();
        r.vodId = o.optString("vod_id", "");
        r.episode = o.optInt("episode", 0);
        r.position = o.optDouble("position", 0.0);
        r.duration = o.optDouble("duration", 0.0);
        r.completed = o.optBoolean("completed", false);
        r.updated = o.optLong("updated", 0);
        r.vodName = o.optString("vod_name", "");
        r.pic = o.optString("pic", "");
        r.episodeTitle = o.optString("episode_title", "");
        return r;
    }

    private static JSONObject toJson(Record r) {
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

    public static synchronized List<Record> all() {
        List<Record> out = new ArrayList<>();
        JSONObject data = load();
        JSONArray names = data.names();
        if (names == null) return out;
        for (int i = 0; i < names.length(); i++) {
            JSONObject o = data.optJSONObject(names.optString(i));
            if (o != null) out.add(fromJson(o));
        }
        Collections.sort(out, new Comparator<Record>() {
            @Override
            public int compare(Record a, Record b) {
                return Long.compare(b.updated, a.updated);
            }
        });
        return out;
    }

    public static synchronized Record get(Context ctx, String vodId, int episode) {
        init(ctx);
        JSONObject o = load().optJSONObject(vodId + ":" + episode);
        return o == null ? null : fromJson(o);
    }

    public static synchronized Record update(Context ctx, String vodId, int episode,
                                             double position, double duration, boolean completed,
                                             String vodName, String pic, String episodeTitle) {
        init(ctx);
        if (vodId == null || vodId.trim().isEmpty() || episode < 1) return null;
        vodId = vodId.trim();
        position = Math.max(0.0, position);
        duration = Math.max(0.0, duration);
        JSONObject data = load();
        String key = vodId + ":" + episode;
        Record old = data.optJSONObject(key) != null ? fromJson(data.optJSONObject(key)) : null;
        if (old != null && old.duration > 0) {
            if (duration <= 0) duration = old.duration;
        }
        if (position > duration && duration > 0) position = duration;
        boolean ended = completed || (duration > 0 && position >= Math.max(0.0, duration - 20));
        Record r = new Record();
        r.vodId = vodId;
        r.episode = episode;
        r.position = Math.round(position * 100.0) / 100.0;
        r.duration = Math.round(duration * 100.0) / 100.0;
        r.completed = ended;
        r.updated = System.currentTimeMillis() / 1000L;
        r.vodName = vodName != null ? vodName : (old != null ? old.vodName : "");
        r.pic = pic != null ? pic : (old != null ? old.pic : "");
        r.episodeTitle = episodeTitle != null ? episodeTitle : (old != null ? old.episodeTitle : "");
        try {
            data.put(key, toJson(r));
        } catch (Exception ignored) {}
        save(data);
        return r;
    }
}
