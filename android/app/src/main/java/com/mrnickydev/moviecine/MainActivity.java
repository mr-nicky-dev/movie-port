package com.mrnickydev.moviecine;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;

/** Main screen: home, search, channel, detail, continue, themes, update. */
public class MainActivity extends Activity {
    public static final String VERSION_NAME = "1.1.0";

    private static final int BG = 0xFF09090C;
    private static final int CARD = 0xFF14141B;
    private static final int MUTED = 0xFFB0B0BC;
    private static final int[] THEME_COLORS = {
            0xFFE50914, 0xFF2563EB, 0xFF10B981, 0xFF8B5CF6, 0xFFF59E0B
    };
    private static final String[] THEME_NAMES = {"Merah", "Biru", "Hijau", "Ungu", "Amber"};

    private static final int PAGE_HOME = 0;
    private static final int PAGE_SEARCH = 1;
    private static final int PAGE_CHANNEL = 2;
    private static final int PAGE_DETAIL = 3;
    private static final int PAGE_CONTINUE = 4;
    private static final int PAGE_THEME = 5;

    private interface Task {
        void run() throws Exception;
    }

    private ApiClient api;
    private SharedPreferences settings;
    private final ExecutorService pool = Executors.newFixedThreadPool(3);
    private final Handler main = new Handler(Looper.getMainLooper());

    private LinearLayout root;
    private LinearLayout content;
    private LinearLayout updateBanner;
    private TextView titleCine;
    private Button searchBtn;
    private EditText searchInput;
    private Button[] navButtons;
    private TextView themeUpdateStatus;

    private int page = PAGE_HOME;
    private int themeIdx = 0;
    private String query = "";
    private String channelName = "";
    private int pendingAutoEp = 0;

    private List<ApiClient.VideoItem> hotItems = new ArrayList<>();
    private List<ApiClient.VideoItem> searchItems = new ArrayList<>();
    private List<ApiClient.VideoItem> channelItems = new ArrayList<>();
    private ApiClient.Detail detail;

    private UpdateChecker.UpdateInfo updateInfo;
    private boolean updateChecking = false;
    private boolean updateChecked = false;
    private String updateError;
    private boolean updateDownloading = false;
    private boolean updateDone = false;
    private int updatePercent = 0;
    private boolean resumedOnce = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bridge.init(this);
        LocalProxy.start(this);
        api = new ApiClient(this);
        settings = getSharedPreferences("moviecine_settings", MODE_PRIVATE);
        themeIdx = settings.getInt("theme", 0) % THEME_COLORS.length;
        buildUi();
        applyChrome();
        showHome();
        checkUpdate(false);
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (resumedOnce && page == PAGE_CONTINUE) showContinue();
        resumedOnce = true;
    }

    @Override
    public void onBackPressed() {
        if (page != PAGE_HOME) {
            showHome();
        } else {
            super.onBackPressed();
        }
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }

    private int accent() {
        return THEME_COLORS[themeIdx % THEME_COLORS.length];
    }

    private GradientDrawable bg(int fill, int stroke, int strokeDp, int radiusDp) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(fill);
        d.setCornerRadius(dp(radiusDp));
        if (strokeDp > 0) d.setStroke(dp(strokeDp), stroke);
        return d;
    }

    private TextView textView(String text, float sp, int color, boolean bold) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(sp);
        tv.setTextColor(color);
        if (bold) tv.setTypeface(tv.getTypeface(), android.graphics.Typeface.BOLD);
        return tv;
    }

    private Button makeButton(String label) {
        Button b = new Button(this);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextColor(Color.WHITE);
        b.setTextSize(14);
        b.setMinHeight(0);
        b.setMinimumHeight(0);
        b.setMinWidth(0);
        b.setMinimumWidth(0);
        b.setPadding(dp(14), dp(9), dp(14), dp(9));
        b.setBackground(bg(0xFF1B1B24, 0x66FFFFFF, 1, 12));
        return b;
    }

    private Button makeChip(String label) {
        Button b = makeButton(label);
        b.setTextSize(13);
        b.setPadding(dp(12), dp(6), dp(12), dp(6));
        b.setBackground(bg(CARD, accent(), 1, 20));
        return b;
    }

    private void buildUi() {
        root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);

        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setPadding(dp(14), dp(10), dp(14), dp(4));
        TextView titleMovie = textView("MOVIE ", 21, Color.WHITE, true);
        titleCine = textView("CINE", 21, accent(), true);
        topBar.addView(titleMovie);
        topBar.addView(titleCine);
        View spacer = new View(this);
        topBar.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
        Button themeBtn = makeButton("Tema");
        themeBtn.setOnClickListener(v -> showTheme());
        topBar.addView(themeBtn);
        root.addView(topBar);

        LinearLayout searchRow = new LinearLayout(this);
        searchRow.setOrientation(LinearLayout.HORIZONTAL);
        searchRow.setPadding(dp(12), dp(6), dp(12), dp(6));
        searchInput = new EditText(this);
        searchInput.setHint("Cari film atau serial...");
        searchInput.setSingleLine(true);
        searchInput.setTextSize(15);
        searchInput.setTextColor(Color.WHITE);
        searchInput.setHintTextColor(0xFF888894);
        searchInput.setBackground(bg(CARD, 0x44FFFFFF, 1, 14));
        searchInput.setPadding(dp(14), dp(10), dp(14), dp(10));
        searchInput.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
        searchInput.setOnEditorActionListener((v, actionId, event) -> {
            doSearch();
            return true;
        });
        searchRow.addView(searchInput, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        searchBtn = makeButton("Cari");
        searchBtn.setBackground(bg(accent(), accent(), 1, 14));
        searchBtn.setOnClickListener(v -> doSearch());
        LinearLayout.LayoutParams sbLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sbLp.leftMargin = dp(8);
        searchRow.addView(searchBtn, sbLp);
        root.addView(searchRow);

        updateBanner = new LinearLayout(this);
        updateBanner.setOrientation(LinearLayout.HORIZONTAL);
        updateBanner.setGravity(Gravity.CENTER_VERTICAL);
        updateBanner.setPadding(dp(12), dp(8), dp(12), dp(8));
        updateBanner.setVisibility(View.GONE);
        LinearLayout.LayoutParams bannerLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bannerLp.setMargins(dp(12), dp(2), dp(12), dp(4));
        root.addView(updateBanner, bannerLp);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(12), dp(8), dp(12), dp(18));
        scroll.addView(content, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        LinearLayout nav = new LinearLayout(this);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        nav.setPadding(dp(8), dp(6), dp(8), dp(10));
        nav.setBackgroundColor(0xFF0D0D12);
        navButtons = new Button[3];
        String[] labels = {"Beranda", "Lanjut", "Tema"};
        for (int i = 0; i < 3; i++) {
            final int idx = i;
            Button b = makeButton(labels[i]);
            b.setBackground(bg(0xFF15151D, 0x33FFFFFF, 1, 14));
            b.setOnClickListener(v -> {
                if (idx == 0) showHome();
                else if (idx == 1) showContinue();
                else showTheme();
            });
            nav.addView(b, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            navButtons[i] = b;
        }
        root.addView(nav);

        setContentView(root);
    }

    private void applyChrome() {
        if (titleCine != null) titleCine.setTextColor(accent());
        if (searchBtn != null) searchBtn.setBackground(bg(accent(), accent(), 1, 14));
        if (navButtons != null) {
            int selected = page == PAGE_CONTINUE ? 1 : (page == PAGE_THEME ? 2 : 0);
            for (int i = 0; i < navButtons.length; i++) {
                navButtons[i].setTextColor(i == selected ? accent() : 0xFFBEBEC8);
                navButtons[i].setBackground(bg(i == selected ? 0xFF1E1E29 : 0xFF15151D,
                        i == selected ? accent() : 0x33FFFFFF, 1, 14));
            }
        }
    }

    private void background(final Task task, final Runnable onOk, final Consumer<String> onErr) {
        pool.execute(() -> {
            try {
                task.run();
                main.post(() -> {
                    if (onOk != null) onOk.run();
                });
            } catch (Exception e) {
                final String msg = e.getMessage() != null ? e.getMessage() : e.toString();
                main.post(() -> {
                    if (onErr != null) onErr.accept(msg);
                });
            }
        });
    }

    private void toast(String msg) {
        Toast.makeText(this, msg, Toast.LENGTH_LONG).show();
    }

    private void showLoading(String msg) {
        content.removeAllViews();
        TextView tv = textView(msg, 15, MUTED, false);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(0, dp(48), 0, 0);
        content.addView(tv);
    }

    private void showError(String msg, final Runnable retry) {
        content.removeAllViews();
        TextView tv = textView(msg, 14, 0xFFFFBE78, false);
        tv.setPadding(0, dp(30), 0, dp(12));
        content.addView(tv);
        Button b = makeButton("Coba lagi");
        b.setOnClickListener(v -> {
            if (retry != null) retry.run();
        });
        content.addView(b);
    }

    private void addBackButton() {
        Button back = makeButton("← Kembali");
        back.setOnClickListener(v -> showHome());
        content.addView(back);
    }

    private void doSearch() {
        String q = searchInput.getText().toString().trim();
        if (q.isEmpty()) return;
        query = q;
        showSearch(q);
    }

    private void showHome() {
        page = PAGE_HOME;
        applyChrome();
        showLoading("Memuat beranda...");
        background(() -> {
            List<ApiClient.VideoItem> hot = api.hotSearch();
            List<ApiClient.Channel> chans;
            try {
                chans = api.channels();
            } catch (Exception e) {
                chans = new ArrayList<>();
            }
            hotItems = hot;
            channelList = chans;
        }, this::renderHome, e -> showError("Gagal memuat beranda: " + e, this::showHome));
    }

    private List<ApiClient.Channel> channelList = new ArrayList<>();

    private void renderHome() {
        page = PAGE_HOME;
        applyChrome();
        content.removeAllViews();
        if (!channelList.isEmpty()) {
            content.addView(textView("Channel", 14, MUTED, true));
            HorizontalScrollView hsv = new HorizontalScrollView(this);
            hsv.setHorizontalScrollBarEnabled(false);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setPadding(0, dp(6), 0, dp(10));
            for (final ApiClient.Channel ch : channelList) {
                Button chip = makeChip(ch.name);
                chip.setOnClickListener(v -> showChannel(ch.id, ch.name));
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                lp.rightMargin = dp(8);
                row.addView(chip, lp);
            }
            hsv.addView(row);
            content.addView(hsv);
        }
        content.addView(textView("Populer", 17, Color.WHITE, true));
        View gap = new View(this);
        content.addView(gap, new LinearLayout.LayoutParams(1, dp(8)));
        if (hotItems.isEmpty()) {
            content.addView(textView("Belum ada data.", 14, MUTED, false));
            Button retry = makeButton("Muat ulang");
            retry.setOnClickListener(v -> showHome());
            content.addView(retry);
        } else {
            addVideoGrid(hotItems);
        }
    }

    private void addVideoGrid(List<ApiClient.VideoItem> items) {
        if (items == null || items.isEmpty()) {
            content.addView(textView("Tidak ada hasil.", 14, MUTED, false));
            return;
        }
        LinearLayout grid = new LinearLayout(this);
        grid.setOrientation(LinearLayout.VERTICAL);
        for (int i = 0; i < items.size(); i += 2) {
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rowLp.bottomMargin = dp(12);
            for (int j = 0; j < 2; j++) {
                if (i + j >= items.size()) break;
                final ApiClient.VideoItem it = items.get(i + j);
                LinearLayout cell = new LinearLayout(this);
                cell.setOrientation(LinearLayout.VERTICAL);
                LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (j == 0) cellLp.rightMargin = dp(6);
                else cellLp.leftMargin = dp(6);
                ImageView iv = new ImageView(this);
                iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                iv.setBackground(bg(CARD, 0x33FFFFFF, 1, 10));
                iv.setLayoutParams(new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, dp(205)));
                ImageLoader.load(iv, it.pic);
                cell.addView(iv);
                TextView name = textView(it.name, 13, 0xFFE2E2EA, false);
                name.setMaxLines(2);
                name.setEllipsize(TextUtils.TruncateAt.END);
                name.setPadding(0, dp(6), 0, 0);
                cell.addView(name);
                if (!it.year.isEmpty()) {
                    cell.addView(textView(it.year, 11, 0xFF8E8E9A, false));
                }
                cell.setOnClickListener(v -> openDetail(it.id, 0));
                row.addView(cell, cellLp);
            }
            grid.addView(row, rowLp);
        }
        content.addView(grid);
    }

    private void showSearch(final String keyword) {
        page = PAGE_SEARCH;
        applyChrome();
        showLoading("Mencari...");
        background(() -> searchItems = api.search(keyword, 1),
                () -> {
                    page = PAGE_SEARCH;
                    applyChrome();
                    content.removeAllViews();
                    addBackButton();
                    content.addView(textView("Hasil untuk \"" + keyword + "\"", 16, Color.WHITE, true));
                    View gap = new View(this);
                    content.addView(gap, new LinearLayout.LayoutParams(1, dp(8)));
                    addVideoGrid(searchItems);
                },
                e -> showError("Pencarian gagal: " + e, () -> showSearch(keyword)));
    }

    private void showChannel(final String id, final String name) {
        page = PAGE_CHANNEL;
        applyChrome();
        channelName = name;
        showLoading("Memuat channel...");
        background(() -> channelItems = api.channelInfo(id, 1),
                () -> {
                    page = PAGE_CHANNEL;
                    applyChrome();
                    content.removeAllViews();
                    addBackButton();
                    content.addView(textView(name, 17, Color.WHITE, true));
                    View gap = new View(this);
                    content.addView(gap, new LinearLayout.LayoutParams(1, dp(8)));
                    addVideoGrid(channelItems);
                },
                e -> showError("Gagal memuat channel: " + e, () -> showChannel(id, name)));
    }

    private void openDetail(final String id, int autoEpisode) {
        page = PAGE_DETAIL;
        pendingAutoEp = autoEpisode;
        detail = null;
        applyChrome();
        showLoading("Memuat detail...");
        background(() -> detail = api.detail(id),
                this::renderDetail,
                e -> showError("Gagal memuat detail: " + e, () -> openDetail(id, pendingAutoEp)));
    }

    private void renderDetail() {
        page = PAGE_DETAIL;
        applyChrome();
        content.removeAllViews();
        addBackButton();
        final ApiClient.Detail d = detail;
        if (d == null) {
            content.addView(textView("Detail tidak tersedia.", 14, MUTED, false));
            return;
        }
        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setPadding(0, dp(10), 0, 0);
        ImageView poster = new ImageView(this);
        poster.setScaleType(ImageView.ScaleType.CENTER_CROP);
        poster.setBackground(bg(CARD, 0x33FFFFFF, 1, 10));
        LinearLayout.LayoutParams pLp = new LinearLayout.LayoutParams(dp(108), dp(158));
        pLp.rightMargin = dp(12);
        head.addView(poster, pLp);
        ImageLoader.load(poster, d.pic);
        LinearLayout info = new LinearLayout(this);
        info.setOrientation(LinearLayout.VERTICAL);
        info.addView(textView(d.name, 18, Color.WHITE, true));
        StringBuilder meta = new StringBuilder();
        if (!d.year.isEmpty()) meta.append(d.year);
        if (!d.rating.isEmpty()) {
            if (meta.length() > 0) meta.append(" • ");
            meta.append("Rating ").append(d.rating);
        }
        if (!d.area.isEmpty()) {
            if (meta.length() > 0) meta.append(" • ");
            meta.append(d.area);
        }
        if (meta.length() > 0) {
            TextView mt = textView(meta.toString(), 12, 0xFFA8A8B4, false);
            mt.setPadding(0, dp(4), 0, 0);
            info.addView(mt);
        }
        if (!d.tag.isEmpty()) {
            TextView tg = textView(d.tag, 12, 0xFF8E8E9A, false);
            tg.setPadding(0, dp(4), 0, 0);
            info.addView(tg);
        }
        if (!d.blurb.isEmpty()) {
            TextView bl = textView(d.blurb, 12, 0xFFD8D8E0, false);
            bl.setPadding(0, dp(6), 0, 0);
            info.addView(bl);
        }
        head.addView(info, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        content.addView(head);

        if (!d.actor.isEmpty()) {
            TextView tv = textView("Pemain: " + d.actor, 11, 0xFFA0A0AC, false);
            tv.setPadding(0, dp(8), 0, 0);
            content.addView(tv);
        }
        if (!d.director.isEmpty()) {
            content.addView(textView("Sutradara: " + d.director, 11, 0xFFA0A0AC, false));
        }
        View gap = new View(this);
        content.addView(gap, new LinearLayout.LayoutParams(1, dp(12)));
        content.addView(textView("Episode", 16, Color.WHITE, true));
        View gap2 = new View(this);
        content.addView(gap2, new LinearLayout.LayoutParams(1, dp(6)));

        for (final ApiClient.Episode ep : d.episodes) {
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(0, dp(4), 0, dp(6));
            Button b = makeButton("E" + ep.episode + "  " + ep.title);
            b.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            b.setOnClickListener(v -> playEpisode(d, ep));
            row.addView(b, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            if (ep.progress != null && ep.progress.duration > 0 && !ep.progress.completed) {
                int pct = (int) Math.min(100, Math.round(ep.progress.position * 100.0 / ep.progress.duration));
                TextView pv = textView("Ditonton " + pct + "% (" + fmtSec(ep.progress.position)
                        + " / " + fmtSec(ep.progress.duration) + ")", 11, accent(), false);
                pv.setPadding(dp(4), dp(2), 0, 0);
                row.addView(pv);
            }
            content.addView(row);
        }

        if (pendingAutoEp > 0) {
            int auto = pendingAutoEp;
            pendingAutoEp = 0;
            for (ApiClient.Episode ep : d.episodes) {
                if (ep.episode == auto) {
                    playEpisode(d, ep);
                    break;
                }
            }
        }
    }

    private void playEpisode(ApiClient.Detail d, ApiClient.Episode ep) {
        double startSec = (ep.progress != null && !ep.progress.completed) ? ep.progress.position : 0.0;
        double dur = (ep.progress != null && ep.progress.duration > 0)
                ? ep.progress.duration : ep.durationSeconds;
        ProgressStore.update(this, d.id, ep.episode, startSec, dur, false, d.name, d.pic, ep.title);
        String playlist = LocalProxy.playlistUrl(ep.url);
        String sub = LocalProxy.subtitleUrl(d.id, ep.episode);
        String title = d.name + " - " + ep.title;
        Bridge.play(this, playlist, title, d.id, ep.episode, sub, (long) (startSec * 1000.0));
    }

    private void showContinue() {
        page = PAGE_CONTINUE;
        applyChrome();
        content.removeAllViews();
        List<ProgressStore.Record> items = ProgressStore.all();
        if (items.isEmpty()) {
            TextView tv = textView("Belum ada riwayat tontonan.", 15, MUTED, false);
            tv.setGravity(Gravity.CENTER);
            tv.setPadding(0, dp(40), 0, 0);
            content.addView(tv);
            return;
        }
        content.addView(textView("Lanjut Tonton", 17, Color.WHITE, true));
        View gap = new View(this);
        content.addView(gap, new LinearLayout.LayoutParams(1, dp(8)));
        for (final ProgressStore.Record rec : items) {
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(dp(12), dp(10), dp(12), dp(10));
            card.setBackground(bg(CARD, 0x33FFFFFF, 1, 12));
            LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cLp.bottomMargin = dp(10);
            String name = rec.vodName.isEmpty() ? "Video " + rec.vodId : rec.vodName;
            String sub = rec.episodeTitle.isEmpty()
                    ? "Episode " + rec.episode : "E" + rec.episode + " • " + rec.episodeTitle;
            card.addView(textView(name, 15, Color.WHITE, true));
            TextView subTv = textView(sub, 12, 0xFFA8A8B4, false);
            subTv.setPadding(0, dp(2), 0, dp(4));
            card.addView(subTv);
            if (rec.duration > 0) {
                int pct = rec.completed ? 100
                        : (int) Math.min(100, Math.round(rec.position * 100.0 / rec.duration));
                card.addView(textView(pct + "% • " + fmtSec(rec.position) + " / "
                        + fmtSec(rec.duration), 11, accent(), false));
            }
            Button b = makeButton(rec.completed ? "Putar ulang" : "Lanjut");
            b.setOnClickListener(v -> openDetail(rec.vodId, rec.episode));
            LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            bLp.topMargin = dp(6);
            card.addView(b, bLp);
            content.addView(card, cLp);
        }
    }

    private void showTheme() {
        page = PAGE_THEME;
        applyChrome();
        content.removeAllViews();
        content.addView(textView("Tema", 17, Color.WHITE, true));
        View gap = new View(this);
        content.addView(gap, new LinearLayout.LayoutParams(1, dp(8)));
        for (int i = 0; i < THEME_NAMES.length; i++) {
            final int idx = i;
            Button b = makeButton((i == themeIdx ? "● " : "○ ") + THEME_NAMES[i]);
            b.setTextColor(THEME_COLORS[i]);
            b.setBackground(bg(CARD, i == themeIdx ? THEME_COLORS[i] : 0x33FFFFFF, 1, 12));
            b.setOnClickListener(v -> {
                themeIdx = idx;
                settings.edit().putInt("theme", themeIdx).apply();
                applyChrome();
                showTheme();
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(6);
            content.addView(b, lp);
        }
        View gap2 = new View(this);
        content.addView(gap2, new LinearLayout.LayoutParams(1, dp(14)));
        content.addView(textView("Pembaruan", 17, Color.WHITE, true));
        View gap3 = new View(this);
        content.addView(gap3, new LinearLayout.LayoutParams(1, dp(6)));
        themeUpdateStatus = null;
        if (updateInfo != null) {
            content.addView(textView("Versi baru v" + updateInfo.version + " tersedia.", 14, Color.WHITE, false));
            if (!updateInfo.notes.isEmpty()) {
                String notes = updateInfo.notes.length() > 400
                        ? updateInfo.notes.substring(0, 400) : updateInfo.notes;
                TextView nv = textView(notes, 12, 0xFFA0A0AC, false);
                nv.setPadding(0, dp(4), 0, dp(4));
                content.addView(nv);
            }
            themeUpdateStatus = textView(updateDownloading
                    ? "Mengunduh update... " + updatePercent + "%"
                    : (updateDone ? "Update sudah terunduh. Pasang lewat dialog sistem."
                    : ""), 12, MUTED, false);
            content.addView(themeUpdateStatus);
            if (!updateDownloading && !updateDone) {
                Button ub = makeButton("Update sekarang");
                ub.setOnClickListener(v -> startUpdate());
                content.addView(ub);
            }
        } else if (updateChecking) {
            content.addView(textView("Memeriksa update...", 13, MUTED, false));
        } else if (updateChecked) {
            content.addView(textView("Aplikasi versi terbaru.", 13, MUTED, false));
        }
        if (updateError != null) {
            content.addView(textView("Gagal cek update: " + updateError, 12, MUTED, false));
        }
        Button check = makeButton("Cek update");
        check.setOnClickListener(v -> checkUpdate(true));
        content.addView(check);
        View gap4 = new View(this);
        content.addView(gap4, new LinearLayout.LayoutParams(1, dp(14)));
        content.addView(textView("MovieCine Android v" + VERSION_NAME + " • Java native + MediaPlayer",
                12, 0xFF9696A2, false));
        content.addView(textView("Update diambil dari GitHub Releases (mr-nicky-dev/movie-port).",
                12, 0xFF9696A2, false));
    }

    private void checkUpdate(final boolean force) {
        if (updateChecking) return;
        updateChecking = true;
        updateError = null;
        refreshUpdateBanner();
        if (page == PAGE_THEME) showTheme();
        background(() -> {
            UpdateChecker.UpdateInfo info = UpdateChecker.check(VERSION_NAME);
            main.post(() -> {
                updateChecking = false;
                updateChecked = true;
                if (info != null) {
                    updateInfo = info;
                    updateError = null;
                }
                refreshUpdateBanner();
                if (page == PAGE_THEME) showTheme();
            });
        }, null, e -> {
            updateChecking = false;
            updateChecked = true;
            updateError = e;
            refreshUpdateBanner();
            if (force) toast("Gagal cek update: " + e);
            if (page == PAGE_THEME) showTheme();
        });
    }

    private void refreshUpdateBanner() {
        if (updateBanner == null) return;
        updateBanner.removeAllViews();
        if (updateInfo == null && !updateDownloading && !updateDone) {
            updateBanner.setVisibility(View.GONE);
            return;
        }
        updateBanner.setVisibility(View.VISIBLE);
        updateBanner.setBackground(bg(0xFF15151E, accent(), 1, 12));
        String label;
        if (updateInfo != null) {
            if (updateDownloading) label = "Mengunduh update v" + updateInfo.version + " (" + updatePercent + "%)";
            else if (updateDone) label = "Update v" + updateInfo.version + " terunduh";
            else label = "Update v" + updateInfo.version + " tersedia";
        } else {
            label = updateDownloading ? "Mengunduh update... (" + updatePercent + "%)" : "Update terunduh";
        }
        TextView tv = textView(label, 13, Color.WHITE, true);
        updateBanner.addView(tv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        if (updateInfo != null && !updateDownloading && !updateDone) {
            Button b = makeButton("Update");
            b.setOnClickListener(v -> startUpdate());
            updateBanner.addView(b);
        }
    }

    private void startUpdate() {
        if (updateInfo == null || updateDownloading || updateDone) return;
        updateDownloading = true;
        updatePercent = 0;
        updateError = null;
        refreshUpdateBanner();
        if (page == PAGE_THEME) showTheme();
        final File dest = new File(getFilesDir(), "update.apk");
        background(() -> UpdateChecker.download(updateInfo.url, dest, (done, total) -> {
            final int pct = total > 0 ? (int) Math.min(100, done * 100 / total) : 0;
            main.post(() -> {
                updatePercent = pct;
                refreshUpdateBanner();
                if (themeUpdateStatus != null) {
                    themeUpdateStatus.setText("Mengunduh update... " + pct + "%");
                }
            });
        }), () -> {
            updateDownloading = false;
            updateDone = true;
            updatePercent = 100;
            refreshUpdateBanner();
            if (page == PAGE_THEME) showTheme();
            Bridge.installApk(this, dest.getAbsolutePath());
        }, e -> {
            updateDownloading = false;
            updatePercent = 0;
            updateError = e;
            refreshUpdateBanner();
            toast("Gagal mengunduh update: " + e);
            if (page == PAGE_THEME) showTheme();
        });
    }

    private String fmtSec(double sec) {
        int total = (int) Math.max(0, sec);
        int h = total / 3600;
        int m = (total % 3600) / 60;
        int s = total % 60;
        if (h > 0) return String.format(Locale.US, "%d:%02d:%02d", h, m, s);
        return String.format(Locale.US, "%02d:%02d", m, s);
    }
}
