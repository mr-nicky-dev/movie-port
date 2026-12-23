package com.mrnickydev.moviecine;

import android.app.Activity;
import android.graphics.Color;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class PlayerActivity extends Activity implements SurfaceHolder.Callback {
    private static class Cue {
        long start;
        long end;
        String text;
    }

    private MediaPlayer player;
    private SurfaceView surface;
    private TextView titleView;
    private TextView timeView;
    private TextView subtitleView;
    private Button playBtn;
    private SeekBar seekBar;
    private boolean prepared;
    private boolean seeking;
    private boolean completedSent;

    private String streamUrl;
    private String title;
    private String vodId;
    private int episode;
    private String subtitleUrl;
    private long startMs;

    private final List<Cue> cues = new ArrayList<>();
    private final Handler handler = new Handler(Looper.getMainLooper());
    private long lastProgressSent = 0;

    private final Runnable ticker = new Runnable() {
        @Override
        public void run() {
            if (player != null && prepared) {
                try {
                    int pos = player.getCurrentPosition();
                    int dur = player.getDuration();
                    if (dur > 0) {
                        if (!seeking) {
                            seekBar.setMax(dur);
                            seekBar.setProgress(pos);
                        }
                        timeView.setText(formatTime(pos) + " / " + formatTime(dur));
                    }
                    updateSubtitle(pos);
                    long now = System.currentTimeMillis();
                    if (now - lastProgressSent > 5000) {
                        lastProgressSent = now;
                        sendProgress(pos, dur, false);
                    }
                } catch (Exception ignored) {}
            }
            handler.postDelayed(this, 250);
        }
    };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bridge.init(this);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        hideSystemBars();

        streamUrl = getIntent().getStringExtra("url");
        title = getIntent().getStringExtra("title");
        vodId = getIntent().getStringExtra("vod_id");
        episode = getIntent().getIntExtra("episode", 1);
        subtitleUrl = getIntent().getStringExtra("subtitle_url");
        startMs = getIntent().getLongExtra("start_ms", 0);
        if (title == null) title = "";
        if (streamUrl == null) {
            finish();
            return;
        }

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(Color.BLACK);

        surface = new SurfaceView(this);
        surface.getHolder().addCallback(this);
        root.addView(surface, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        subtitleView = new TextView(this);
        subtitleView.setTextColor(Color.WHITE);
        subtitleView.setTextSize(18);
        subtitleView.setGravity(Gravity.CENTER);
        subtitleView.setShadowLayer(3, 1, 1, Color.BLACK);
        subtitleView.setPadding(24, 8, 24, 8);
        FrameLayout.LayoutParams subLp = new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT);
        subLp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
        subLp.bottomMargin = 110;
        root.addView(subtitleView, subLp);

        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setBackgroundColor(0x99000000);
        topBar.setPadding(8, 4, 8, 4);
        Button back = new Button(this);
        back.setText("Kembali");
        back.setOnClickListener(v -> finish());
        topBar.addView(back);
        titleView = new TextView(this);
        titleView.setText(title);
        titleView.setTextColor(Color.WHITE);
        titleView.setTextSize(16);
        titleView.setSingleLine(true);
        titleView.setPadding(16, 0, 0, 0);
        topBar.addView(titleView, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        FrameLayout.LayoutParams topLp = new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT);
        topLp.gravity = Gravity.TOP;
        root.addView(topBar, topLp);

        LinearLayout bottomBar = new LinearLayout(this);
        bottomBar.setOrientation(LinearLayout.HORIZONTAL);
        bottomBar.setBackgroundColor(0x99000000);
        bottomBar.setPadding(8, 4, 8, 4);
        bottomBar.setGravity(Gravity.CENTER_VERTICAL);
        playBtn = new Button(this);
        playBtn.setText("Jeda");
        playBtn.setOnClickListener(v -> togglePlay());
        bottomBar.addView(playBtn);
        seekBar = new SeekBar(this);
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar sb, int progress, boolean fromUser) {}
            @Override
            public void onStartTrackingTouch(SeekBar sb) { seeking = true; }
            @Override
            public void onStopTrackingTouch(SeekBar sb) {
                seeking = false;
                if (player != null && prepared) {
                    try { player.seekTo(sb.getProgress()); } catch (Exception ignored) {}
                }
            }
        });
        bottomBar.addView(seekBar, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        timeView = new TextView(this);
        timeView.setTextColor(Color.WHITE);
        timeView.setTextSize(13);
        timeView.setPadding(12, 0, 4, 0);
        bottomBar.addView(timeView);
        FrameLayout.LayoutParams botLp = new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT);
        botLp.gravity = Gravity.BOTTOM;
        root.addView(bottomBar, botLp);

        setContentView(root);

        if (subtitleUrl != null && !subtitleUrl.isEmpty()) {
            fetchSubtitles(subtitleUrl);
        }
    }

    private void hideSystemBars() {
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController c = getWindow().getInsetsController();
            if (c != null) {
                c.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                c.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
            }
        } else {
            getWindow().getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                            | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);
        }
    }

    @Override
    public void surfaceCreated(SurfaceHolder holder) {
        try {
            player = new MediaPlayer();
            player.setDataSource(streamUrl);
            player.setDisplay(holder);
            player.setOnPreparedListener(mp -> {
                prepared = true;
                if (startMs > 1000 && startMs < mp.getDuration() - 5000) {
                    mp.seekTo((int) startMs);
                }
                mp.start();
                handler.post(ticker);
            });
            player.setOnCompletionListener(mp -> {
                sendProgress(mp.getDuration(), mp.getDuration(), true);
                completedSent = true;
                finish();
            });
            player.setOnErrorListener((mp, what, extra) -> {
                Toast.makeText(PlayerActivity.this, "Gagal memutar video (" + what + "/" + extra + ")",
                        Toast.LENGTH_LONG).show();
                finish();
                return true;
            });
            player.prepareAsync();
        } catch (Exception e) {
            Toast.makeText(this, "Gagal memutar: " + e.getMessage(), Toast.LENGTH_LONG).show();
            finish();
        }
    }

    @Override
    public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {}

    @Override
    public void surfaceDestroyed(SurfaceHolder holder) {}

    private void togglePlay() {
        if (player == null || !prepared) return;
        try {
            if (player.isPlaying()) {
                player.pause();
                playBtn.setText("Main");
                sendProgress(player.getCurrentPosition(), player.getDuration(), false);
            } else {
                player.start();
                playBtn.setText("Jeda");
            }
        } catch (Exception ignored) {}
    }

    private void sendProgress(int posMs, int durMs, boolean completed) {
        if (vodId == null || vodId.isEmpty()) return;
        try {
            Bridge.onProgress(vodId, episode, posMs, durMs, completed);
        } catch (Throwable ignored) {}
    }

    private String formatTime(int ms) {
        int total = Math.max(0, ms / 1000);
        int h = total / 3600;
        int m = (total % 3600) / 60;
        int s = total % 60;
        if (h > 0) return String.format(Locale.US, "%d:%02d:%02d", h, m, s);
        return String.format(Locale.US, "%02d:%02d", m, s);
    }

    private void fetchSubtitles(String url) {
        new Thread(() -> {
            try {
                HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
                c.setConnectTimeout(8000);
                c.setReadTimeout(8000);
                try (BufferedReader r = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"))) {
                    List<Cue> parsed = new ArrayList<>();
                    String line;
                    while ((line = r.readLine()) != null) {
                        if (line.contains("-->")) {
                            String[] parts = line.split("-->");
                            if (parts.length == 2) {
                                long st = parseTimestamp(parts[0].trim());
                                long en = parseTimestamp(parts[1].trim().split(" ")[0]);
                                StringBuilder text = new StringBuilder();
                                String t;
                                while ((t = r.readLine()) != null && !t.trim().isEmpty()) {
                                    if (text.length() > 0) text.append('\n');
                                    text.append(t.trim());
                                }
                                if (st >= 0 && en > st && text.length() > 0) {
                                    Cue cue = new Cue();
                                    cue.start = st;
                                    cue.end = en;
                                    cue.text = text.toString();
                                    parsed.add(cue);
                                }
                            }
                        }
                    }
                    runOnUiThread(() -> {
                        synchronized (cues) {
                            cues.clear();
                            cues.addAll(parsed);
                        }
                    });
                }
            } catch (Exception ignored) {}
        }).start();
    }

    private long parseTimestamp(String s) {
        try {
            s = s.replace(',', '.');
            String[] parts = s.split(":");
            if (parts.length != 3) return -1;
            int h = Integer.parseInt(parts[0]);
            int m = Integer.parseInt(parts[1]);
            double sec = Double.parseDouble(parts[2]);
            return (h * 3600L + m * 60L) * 1000L + Math.round(sec * 1000.0);
        } catch (Exception e) {
            return -1;
        }
    }

    private void updateSubtitle(int posMs) {
        String current = "";
        synchronized (cues) {
            for (Cue c : cues) {
                if (posMs >= c.start && posMs <= c.end) {
                    current = c.text;
                    break;
                }
            }
        }
        if (!current.equals(subtitleView.getText().toString())) {
            subtitleView.setText(current);
        }
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (player != null && prepared) {
            try {
                if (player.isPlaying()) {
                    player.pause();
                    playBtn.setText("Main");
                }
                sendProgress(player.getCurrentPosition(), player.getDuration(), false);
            } catch (Exception ignored) {}
        }
    }

    @Override
    protected void onDestroy() {
        handler.removeCallbacks(ticker);
        if (player != null) {
            try {
                if (prepared && !completedSent) {
                    sendProgress(player.getCurrentPosition(), player.getDuration(), false);
                }
                player.release();
            } catch (Exception ignored) {}
            player = null;
        }
        super.onDestroy();
    }
}
