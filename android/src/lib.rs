//! MovieCine Android - native Rust app (egui/glow) + small Java bridge.
//! No WebView: all UI is rendered natively by egui, video plays via Android MediaPlayer,
//! updates come from GitHub Releases.

mod api;
mod http;
mod proxy;

use std::collections::{HashMap, HashSet};
use std::path::PathBuf;
use std::sync::mpsc::{self, Receiver, Sender};
use std::sync::{Arc, Mutex, OnceLock};

use eframe::egui;
use eframe::egui::{Align, Color32, CornerRadius, FontId, Layout, RichText, Sense, Stroke, Vec2};
use jni::objects::{JClass, JObject, JString, JValue};
use jni::sys::{jboolean, jint, jobject, jlong};
use jni::{JNIEnv, JavaVM};

// ---------------------------------------------------------------------------
// JNI bridge to Java helpers
// ---------------------------------------------------------------------------
struct AppEnv {
    vm: JavaVM,
    activity: usize, // leaked global jobject ref as raw pointer
}
unsafe impl Send for AppEnv {}
unsafe impl Sync for AppEnv {}

static APP_ENV: OnceLock<AppEnv> = OnceLock::new();

fn bridge_class<'local>(env: &mut JNIEnv<'local>, activity_ptr: usize) -> Result<JClass<'local>, String> {
    let activity = unsafe { JObject::from_raw(activity_ptr as jobject) };
    let loader = env
        .call_method(&activity, "getClassLoader", "()Ljava/lang/ClassLoader;", &[])
        .map_err(|e| e.to_string())?
        .l()
        .map_err(|e| e.to_string())?;
    let name = env
        .new_string("com.mrnickydev.moviecine.Bridge")
        .map_err(|e| e.to_string())?;
    let cls = env
        .call_method(
            &loader,
            "loadClass",
            "(Ljava/lang/String;)Ljava/lang/Class;",
            &[JValue::Object(&name)],
        )
        .map_err(|e| e.to_string())?
        .l()
        .map_err(|e| e.to_string())?;
    Ok(JClass::from(cls))
}

fn bridge_play(
    url: &str,
    title: &str,
    vod_id: &str,
    episode: i32,
    subtitle: Option<&str>,
    start_ms: i64,
) -> Result<(), String> {
    let info = APP_ENV.get().ok_or("JNI environment belum siap")?;
    let mut env = info
        .vm
        .attach_current_thread()
        .map_err(|e| format!("attach thread: {e}"))?;
    let env: &mut JNIEnv = &mut env;
    let class = bridge_class(env, info.activity)?;
    let url_j = env.new_string(url).map_err(|e| e.to_string())?;
    let title_j = env.new_string(title).map_err(|e| e.to_string())?;
    let vod_j = env.new_string(vod_id).map_err(|e| e.to_string())?;
    let sub_j = env
        .new_string(subtitle.unwrap_or(""))
        .map_err(|e| e.to_string())?;
    let activity = unsafe { JObject::from_raw(info.activity as jobject) };
    env.call_static_method(
        &class,
        "play",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)V",
        &[
            JValue::Object(&activity),
            JValue::Object(&url_j),
            JValue::Object(&title_j),
            JValue::Object(&vod_j),
            JValue::Int(episode),
            JValue::Object(&sub_j),
            JValue::Long(start_ms),
        ],
    )
    .map_err(|e| {
        let _ = env.exception_clear();
        e.to_string()
    })?;
    Ok(())
}

fn bridge_install_apk(path: &str) -> Result<(), String> {
    let info = APP_ENV.get().ok_or("JNI environment belum siap")?;
    let mut env = info
        .vm
        .attach_current_thread()
        .map_err(|e| format!("attach thread: {e}"))?;
    let env: &mut JNIEnv = &mut env;
    let class = bridge_class(env, info.activity)?;
    let path_j = env.new_string(path).map_err(|e| e.to_string())?;
    let activity = unsafe { JObject::from_raw(info.activity as jobject) };
    env.call_static_method(
        &class,
        "installApk",
        "(Landroid/content/Context;Ljava/lang/String;)V",
        &[JValue::Object(&activity), JValue::Object(&path_j)],
    )
    .map_err(|e| {
        let _ = env.exception_clear();
        e.to_string()
    })?;
    Ok(())
}

/// Called from Java PlayerActivity through Bridge.onProgress.
#[no_mangle]
pub extern "system" fn Java_com_mrnickydev_moviecine_Bridge_onProgress(
    mut env: JNIEnv,
    _class: JClass,
    vod_id: JString,
    episode: jint,
    position_ms: jlong,
    duration_ms: jlong,
    completed: jboolean,
) {
    let vod: String = env
        .get_string(&vod_id)
        .map(|s| s.into())
        .unwrap_or_default();
    if vod.is_empty() {
        return;
    }
    let pos = position_ms as f64 / 1000.0;
    let dur = duration_ms as f64 / 1000.0;
    let _ = api::progress_update(
        &vod,
        episode.max(1) as u32,
        pos,
        dur,
        completed != 0,
        None,
        None,
        None,
    );
}

// ---------------------------------------------------------------------------
// Background work
// ---------------------------------------------------------------------------
enum Cmd {
    Home,
    Search(String),
    Channel(String),
    Detail { id: String, auto_ep: Option<u32> },
}

enum AppEvent {
    Home(Result<api::HomeData, String>),
    Search(Result<Vec<api::VideoItem>, String>),
    Channel {
        name: String,
        result: Result<Vec<api::VideoItem>, String>,
    },
    Detail {
        auto_ep: Option<u32>,
        result: Result<api::Detail, String>,
    },
    UpdateCheck(Result<Option<api::UpdateInfo>, String>),
    UpdateProgress(u64, u64),
    UpdateReady(Result<String, String>),
    Image {
        url: String,
        result: Result<egui::ColorImage, String>,
    },
}

struct ImageJob {
    url: String,
}

fn spawn_api_worker(dir: PathBuf, evt_tx: Sender<AppEvent>, ctx: egui::Context) -> Sender<Cmd> {
    let (tx, rx) = mpsc::channel::<Cmd>();
    std::thread::Builder::new()
        .name("api".into())
        .spawn(move || {
            let mut client = api::Client::new(&dir);
            while let Ok(cmd) = rx.recv() {
                let evt = match cmd {
                    Cmd::Home => AppEvent::Home(client.home()),
                    Cmd::Search(q) => AppEvent::Search(client.search(&q, 1)),
                    Cmd::Channel(id) => {
                        let name = id.clone();
                        AppEvent::Channel {
                            name,
                            result: client.channel_info(&id, 1),
                        }
                    }
                    Cmd::Detail { id, auto_ep } => AppEvent::Detail {
                        auto_ep,
                        result: client.detail(&id),
                    },
                };
                let _ = evt_tx.send(evt);
                ctx.request_repaint();
            }
        })
        .ok();
    tx
}

fn spawn_image_workers(evt_tx: Sender<AppEvent>, ctx: egui::Context) -> Sender<ImageJob> {
    let (tx, rx) = mpsc::channel::<ImageJob>();
    let rx = Arc::new(Mutex::new(rx));
    for _ in 0..2 {
        let rx = rx.clone();
        let evt_tx = evt_tx.clone();
        let ctx = ctx.clone();
        std::thread::Builder::new()
            .name("img".into())
            .spawn(move || loop {
                let job = {
                    let guard = rx.lock().unwrap();
                    guard.recv()
                };
                let Ok(job) = job else { break };
                let result = load_image(&job.url);
                let _ = evt_tx.send(AppEvent::Image {
                    url: job.url,
                    result,
                });
                ctx.request_repaint();
            })
            .ok();
    }
    tx
}

fn load_image(url: &str) -> Result<egui::ColorImage, String> {
    let resp = http::get(url, &[("User-Agent", "Mozi")])?;
    if resp.status != 200 {
        return Err(format!("HTTP {}", resp.status));
    }
    let img = image::load_from_memory(&resp.body).map_err(|e| e.to_string())?;
    let thumb = img.thumbnail(220, 330).to_rgba8();
    let size = [thumb.width() as usize, thumb.height() as usize];
    Ok(egui::ColorImage::from_rgba_unmultiplied(size, thumb.as_raw()))
}

fn spawn_update_check(evt_tx: Sender<AppEvent>, ctx: egui::Context) {
    std::thread::Builder::new()
        .name("update-check".into())
        .spawn(move || {
            let res = api::check_update();
            let _ = evt_tx.send(AppEvent::UpdateCheck(res));
            ctx.request_repaint();
        })
        .ok();
}

fn spawn_update_download(url: String, dest: PathBuf, evt_tx: Sender<AppEvent>, ctx: egui::Context) {
    std::thread::Builder::new()
        .name("update-dl".into())
        .spawn(move || {
            let _ = std::fs::remove_file(&dest);
            let mut last_emit: u64 = 0;
            let tx2 = evt_tx.clone();
            let ctx2 = ctx.clone();
            let mut cb = move |done: u64, total: u64| {
                if done.saturating_sub(last_emit) >= 150_000 || done == total {
                    last_emit = done;
                    let _ = tx2.send(AppEvent::UpdateProgress(done, total));
                    ctx2.request_repaint();
                }
            };
            let res = http::download(
                &url,
                &dest,
                &[("User-Agent", "MovieCine-Android")],
                &mut cb,
            )
            .map(|_| dest.to_string_lossy().into_owned());
            let _ = evt_tx.send(AppEvent::UpdateReady(res));
            ctx.request_repaint();
        })
        .ok();
}

// ---------------------------------------------------------------------------
// App
// ---------------------------------------------------------------------------
#[derive(Clone, Copy, PartialEq, Eq)]
enum Page {
    Home,
    Search,
    Channel,
    Detail,
    Continue,
    Theme,
}

const THEMES: [(&str, Color32); 5] = [
    ("Merah", Color32::from_rgb(229, 9, 20)),
    ("Biru", Color32::from_rgb(37, 99, 235)),
    ("Hijau", Color32::from_rgb(16, 185, 129)),
    ("Ungu", Color32::from_rgb(139, 92, 246)),
    ("Amber", Color32::from_rgb(245, 158, 11)),
];

struct MovieApp {
    dir: PathBuf,
    cmd_tx: Sender<Cmd>,
    evt_rx: Receiver<AppEvent>,
    img_tx: Sender<ImageJob>,
    textures: HashMap<String, egui::TextureHandle>,
    img_requested: HashSet<String>,
    img_failed: HashSet<String>,
    evt_tx: Sender<AppEvent>,
    ctx: egui::Context,

    page: Page,
    loading: bool,
    status: Option<String>,
    query: String,

    home: Option<api::HomeData>,
    search_items: Option<Vec<api::VideoItem>>,
    channel_name: String,
    channel_items: Option<Vec<api::VideoItem>>,
    detail: Option<api::Detail>,
    pending_auto_ep: Option<u32>,

    theme_idx: usize,
    update_info: Option<api::UpdateInfo>,
    update_checking: bool,
    update_checked: bool,
    update_error: Option<String>,
    update_downloading: bool,
    update_done: bool,
    update_progress: (u64, u64),
}

fn apply_theme(ctx: &egui::Context, idx: usize) {
    let accent = THEMES[idx % THEMES.len()].1;
    let mut v = egui::Visuals::dark();
    v.panel_fill = Color32::from_rgb(9, 9, 12);
    v.window_fill = Color32::from_rgb(14, 14, 18);
    v.extreme_bg_color = Color32::from_rgb(18, 18, 24);
    v.faint_bg_color = Color32::from_rgb(18, 18, 24);
    v.selection.bg_fill = accent;
    v.selection.stroke = Stroke::new(1.0, Color32::WHITE);
    v.hyperlink_color = accent;
    v.widgets.hovered.bg_fill = accent.gamma_multiply(0.55);
    v.widgets.active.bg_fill = accent;
    ctx.set_visuals(v);
}

impl MovieApp {
    fn new(cc: &eframe::CreationContext<'_>, dir: PathBuf) -> Self {
        let ctx = cc.egui_ctx.clone();
        apply_theme(&ctx, 0);
        let (evt_tx, evt_rx) = mpsc::channel::<AppEvent>();
        let img_tx = spawn_image_workers(evt_tx.clone(), ctx.clone());
        let cmd_tx = spawn_api_worker(dir.clone(), evt_tx.clone(), ctx.clone());
        let _ = cmd_tx.send(Cmd::Home);
        spawn_update_check(evt_tx.clone(), ctx.clone());
        Self {
            dir,
            cmd_tx,
            evt_rx,
            img_tx,
            textures: HashMap::new(),
            img_requested: HashSet::new(),
            img_failed: HashSet::new(),
            evt_tx,
            ctx,
            page: Page::Home,
            loading: true,
            status: None,
            query: String::new(),
            home: None,
            search_items: None,
            channel_name: String::new(),
            channel_items: None,
            detail: None,
            pending_auto_ep: None,
            theme_idx: 0,
            update_info: None,
            update_checking: true,
            update_checked: false,
            update_error: None,
            update_downloading: false,
            update_done: false,
            update_progress: (0, 0),
        }
    }

    fn accent(&self) -> Color32 {
        THEMES[self.theme_idx % THEMES.len()].1
    }

    fn request_image(&mut self, url: &str) {
        if url.is_empty()
            || self.textures.contains_key(url)
            || self.img_requested.contains(url)
            || self.img_failed.contains(url)
        {
            return;
        }
        self.img_requested.insert(url.to_string());
        let _ = self.img_tx.send(ImageJob {
            url: url.to_string(),
        });
    }

    fn handle_event(&mut self, evt: AppEvent) {
        match evt {
            AppEvent::Home(res) => {
                self.loading = false;
                match res {
                    Ok(h) => {
                        self.home = Some(h);
                        self.status = None;
                    }
                    Err(e) => self.status = Some(format!("Gagal memuat beranda: {e}")),
                }
            }
            AppEvent::Search(res) => {
                self.loading = false;
                match res {
                    Ok(items) => {
                        self.search_items = Some(items);
                        self.status = None;
                    }
                    Err(e) => self.status = Some(format!("Pencarian gagal: {e}")),
                }
            }
            AppEvent::Channel { name, result } => {
                self.loading = false;
                self.channel_name = name;
                match result {
                    Ok(items) => {
                        self.channel_items = Some(items);
                        self.status = None;
                    }
                    Err(e) => self.status = Some(format!("Gagal memuat channel: {e}")),
                }
            }
            AppEvent::Detail { auto_ep, result } => {
                self.loading = false;
                match result {
                    Ok(d) => {
                        let auto = auto_ep.filter(|ep| {
                            d.episodes.iter().any(|e| e.episode == *ep)
                        });
                        self.detail = Some(d);
                        self.status = None;
                        if let Some(ep) = auto {
                            let detail = self.detail.clone().unwrap();
                            if let Some(episode) =
                                detail.episodes.iter().find(|e| e.episode == ep).cloned()
                            {
                                self.play_episode(&detail, &episode);
                            }
                        }
                    }
                    Err(e) => self.status = Some(format!("Gagal memuat detail: {e}")),
                }
            }
            AppEvent::UpdateCheck(res) => {
                self.update_checking = false;
                self.update_checked = true;
                match res {
                    Ok(Some(info)) => {
                        self.update_error = None;
                        self.update_info = Some(info);
                    }
                    Ok(None) => {}
                    Err(e) => self.update_error = Some(e),
                }
            }
            AppEvent::UpdateProgress(done, total) => {
                self.update_progress = (done, total);
            }
            AppEvent::UpdateReady(res) => {
                self.update_downloading = false;
                match res {
                    Ok(path) => {
                        self.update_done = true;
                        self.status = Some("Membuka pemasang update...".into());
                        if let Err(e) = bridge_install_apk(&path) {
                            self.status = Some(format!("Gagal memasang update: {e}"));
                        }
                    }
                    Err(e) => {
                        self.status = Some(format!("Gagal mengunduh update: {e}"));
                    }
                }
            }
            AppEvent::Image { url, result } => {
                self.img_requested.remove(&url);
                match result {
                    Ok(color) => {
                        let tex = self
                            .ctx
                            .load_texture(&url, color, egui::TextureOptions::LINEAR);
                        self.textures.insert(url, tex);
                    }
                    Err(_) => {
                        self.img_failed.insert(url);
                    }
                }
            }
        }
    }

    fn play_episode(&mut self, detail: &api::Detail, ep: &api::Episode) {
        let playlist = proxy::playlist_url(&ep.url);
        let sub = proxy::subtitle_url(&detail.id, ep.episode);
        let start_secs = ep
            .progress
            .as_ref()
            .map(|p| if p.completed { 0.0 } else { p.position })
            .unwrap_or(0.0);
        let dur = ep
            .progress
            .as_ref()
            .map(|p| p.duration)
            .filter(|d| *d > 0.0)
            .unwrap_or(ep.duration_seconds as f64);
        let _ = api::progress_update(
            &detail.id,
            ep.episode,
            start_secs,
            dur,
            false,
            Some(&detail.name),
            Some(&detail.pic),
            Some(&ep.title),
        );
        let title = format!("{} - {}", detail.name, ep.title);
        if let Err(e) = bridge_play(
            &playlist,
            &title,
            &detail.id,
            ep.episode as i32,
            sub.as_deref(),
            (start_secs * 1000.0) as i64,
        ) {
            self.status = Some(format!("Gagal membuka pemutar: {e}"));
        }
    }

    fn open_detail(&mut self, id: &str, auto_ep: Option<u32>) {
        self.page = Page::Detail;
        self.detail = None;
        self.pending_auto_ep = auto_ep;
        self.loading = true;
        self.status = None;
        let _ = self.cmd_tx.send(Cmd::Detail {
            id: id.to_string(),
            auto_ep,
        });
    }

    fn start_update(&mut self) {
        let Some(info) = self.update_info.clone() else {
            return;
        };
        if self.update_downloading || self.update_done {
            return;
        }
        self.update_downloading = true;
        self.update_progress = (0, 0);
        self.status = Some(format!("Mengunduh update v{}...", info.version));
        let dest = self.dir.join("update.apk");
        spawn_update_download(
            info.url.clone(),
            dest,
            self.evt_tx.clone(),
            self.ctx.clone(),
        );
    }

    // -- UI -----------------------------------------------------------------
    fn top_bar(&mut self, ui: &mut egui::Ui) {
        let accent = self.accent();
        ui.add_space(6.0);
        ui.horizontal(|ui| {
            ui.label(
                RichText::new("MOVIE")
                    .size(21.0)
                    .strong()
                    .color(Color32::WHITE),
            );
            ui.label(RichText::new("CINE").size(21.0).strong().color(accent));
            ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
                if ui.button("Tema").clicked() {
                    self.page = Page::Theme;
                }
            });
        });
        ui.horizontal(|ui| {
            let width = (ui.available_width() - 74.0).max(120.0);
            let resp = ui.add(
                egui::TextEdit::singleline(&mut self.query)
                    .hint_text("Cari film atau serial...")
                    .desired_width(width),
            );
            let enter = resp.lost_focus() && ui.input(|i| i.key_pressed(egui::Key::Enter));
            let clicked = ui.button("Cari").clicked();
            if (enter || clicked) && !self.query.trim().is_empty() {
                let q = self.query.trim().to_string();
                self.page = Page::Search;
                self.search_items = None;
                self.loading = true;
                self.status = None;
                let _ = self.cmd_tx.send(Cmd::Search(q));
            }
        });

        if let Some(info) = self.update_info.clone() {
            ui.add_space(4.0);
            egui::Frame::new()
                .fill(Color32::from_rgb(24, 24, 32))
                .corner_radius(CornerRadius::same(8))
                .inner_margin(egui::Margin::symmetric(10, 8))
                .show(ui, |ui| {
                    ui.horizontal_wrapped(|ui| {
                        ui.label(
                            RichText::new(format!("Update v{} tersedia", info.version))
                                .strong()
                                .color(Color32::WHITE),
                        );
                        if self.update_downloading {
                            let (done, total) = self.update_progress;
                            if total > 0 {
                                let frac = (done as f32 / total as f32).clamp(0.0, 1.0);
                                ui.add(
                                    egui::ProgressBar::new(frac)
                                        .desired_width(120.0)
                                        .show_percentage(),
                                );
                            } else {
                                ui.spinner();
                            }
                        } else if self.update_done {
                            ui.label(RichText::new("Terunduh").color(Color32::LIGHT_GREEN));
                        } else if ui
                            .add(egui::Button::new(RichText::new("Update").strong()))
                            .clicked()
                        {
                            self.start_update();
                        }
                    });
                });
        }
        ui.add_space(4.0);
    }

    fn bottom_nav(&mut self, ui: &mut egui::Ui) {
        let accent = self.accent();
        ui.add_space(4.0);
        ui.horizontal(|ui| {
            let w = (ui.available_width() - 16.0) / 3.0;
            let items = [
                ("Beranda", Page::Home),
                ("Lanjut", Page::Continue),
                ("Tema", Page::Theme),
            ];
            for (label, page) in items {
                let selected = self.page == page
                    || (page == Page::Home
                        && matches!(self.page, Page::Search | Page::Channel | Page::Detail));
                let text = if selected {
                    RichText::new(label).color(accent).strong()
                } else {
                    RichText::new(label).color(Color32::from_gray(190))
                };
                if ui
                    .add_sized([w, 38.0], egui::Button::new(text).frame(selected))
                    .clicked()
                {
                    self.page = page;
                }
            }
        });
        ui.add_space(4.0);
    }

    fn back_button(&mut self, ui: &mut egui::Ui) {
        if ui.button("← Kembali").clicked() {
            self.page = Page::Home;
        }
    }

    fn paint_poster(
        textures: &HashMap<String, egui::TextureHandle>,
        ui: &egui::Ui,
        rect: egui::Rect,
        url: &str,
        accent: Color32,
    ) {
        if let Some(tex) = textures.get(url) {
            ui.painter().image(
                tex.id(),
                rect,
                egui::Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                Color32::WHITE,
            );
        } else {
            ui.painter()
                .rect_filled(rect, CornerRadius::same(6), Color32::from_rgb(24, 24, 32));
            ui.painter().text(
                rect.center(),
                egui::Align2::CENTER_CENTER,
                "MovieCine",
                FontId::proportional(11.0),
                Color32::from_gray(115),
            );
            ui.painter().rect_stroke(
                rect,
                CornerRadius::same(6),
                Stroke::new(1.0, accent.gamma_multiply(0.6)),
                egui::StrokeKind::Inside,
            );
        }
    }

    fn video_grid(&mut self, ui: &mut egui::Ui, items: &[api::VideoItem]) {
        if items.is_empty() {
            ui.label("Tidak ada hasil.");
            return;
        }
        for it in items {
            self.request_image(&it.pic);
        }
        let accent = self.accent();
        let textures = &self.textures;
        let avail = ui.available_width();
        let cols = ((avail / 118.0).floor() as usize).max(2);
        let cell_w = ((avail - (cols as f32 - 1.0) * 8.0) / cols as f32).max(60.0);
        let poster_h = cell_w * 1.45;
        let mut clicked: Option<String> = None;
        egui::Grid::new("vgrid")
            .num_columns(cols)
            .spacing([8.0, 14.0])
            .show(ui, |ui| {
                for (i, it) in items.iter().enumerate() {
                    ui.vertical(|ui| {
                        ui.set_width(cell_w);
                        let (rect, resp) =
                            ui.allocate_exact_size(Vec2::new(cell_w, poster_h), Sense::click());
                        Self::paint_poster(textures, ui, rect, &it.pic, accent);
                        if resp.clicked() {
                            clicked = Some(it.id.clone());
                        }
                        ui.add(
                            egui::Label::new(
                                RichText::new(&it.name).size(12.0).color(Color32::from_gray(225)),
                            )
                            .truncate(),
                        );
                    });
                    if (i + 1) % cols == 0 {
                        ui.end_row();
                    }
                }
            });
        if let Some(id) = clicked {
            self.open_detail(&id, None);
        }
    }

    fn central(&mut self, ui: &mut egui::Ui) {
        if let Some(status) = self.status.clone() {
            ui.add_space(4.0);
            ui.label(RichText::new(status).color(Color32::from_rgb(255, 190, 120)));
            ui.add_space(4.0);
        }
        if ui.ctx().input(|i| i.pointer.any_click()) {
            // no-op; keeps input active
        }
        match self.page {
            Page::Home => self.page_home(ui),
            Page::Search => self.page_search(ui),
            Page::Channel => self.page_channel(ui),
            Page::Detail => self.page_detail(ui),
            Page::Continue => self.page_continue(ui),
            Page::Theme => self.page_theme(ui),
        }
    }

    fn page_home(&mut self, ui: &mut egui::Ui) {
        if self.loading && self.home.is_none() {
            ui.add_space(40.0);
            ui.vertical_centered(|ui| {
                ui.spinner();
                ui.label("Memuat beranda...");
            });
            return;
        }
        let Some(home) = self.home.clone() else {
            ui.add_space(20.0);
            ui.label("Belum ada data.");
            if ui.button("Coba lagi").clicked() {
                self.loading = true;
                self.status = None;
                let _ = self.cmd_tx.send(Cmd::Home);
            }
            return;
        };
        let mut clicked_channel: Option<(String, String)> = None;
        let mut retry = false;
        egui::ScrollArea::vertical().show(ui, |ui| {
            ui.add_space(4.0);
            if !home.channels.is_empty() {
                ui.label(
                    RichText::new("Channel")
                        .strong()
                        .color(Color32::from_gray(190)),
                );
                ui.horizontal_wrapped(|ui| {
                    for ch in &home.channels {
                        if ui.button(&ch.name).clicked() {
                            clicked_channel = Some((ch.id.clone(), ch.name.clone()));
                        }
                    }
                });
                ui.add_space(6.0);
            }
            ui.label(RichText::new("Populer").strong().size(16.0));
            ui.add_space(4.0);
            self.video_grid(ui, &home.hot);
            ui.add_space(10.0);
            if home.hot.is_empty() {
                if ui.button("Muat ulang").clicked() {
                    retry = true;
                }
            }
        });
        if retry {
            self.loading = true;
            let _ = self.cmd_tx.send(Cmd::Home);
        }
        if let Some((id, name)) = clicked_channel {
            self.page = Page::Channel;
            self.channel_name = name;
            self.channel_items = None;
            self.loading = true;
            self.status = None;
            let _ = self.cmd_tx.send(Cmd::Channel(id));
        }
    }

    fn page_search(&mut self, ui: &mut egui::Ui) {
        if self.loading {
            ui.add_space(30.0);
            ui.vertical_centered(|ui| {
                ui.spinner();
                ui.label("Mencari...");
            });
            return;
        }
        if let Some(items) = self.search_items.clone() {
            ui.label(
                RichText::new(format!("Hasil untuk \"{}\"", self.query.trim()))
                    .strong()
                    .size(15.0),
            );
            ui.add_space(4.0);
            egui::ScrollArea::vertical().show(ui, |ui| {
                self.video_grid(ui, &items);
            });
        }
    }

    fn page_channel(&mut self, ui: &mut egui::Ui) {
        self.back_button(ui);
        ui.label(
            RichText::new(&self.channel_name)
                .strong()
                .size(16.0),
        );
        ui.add_space(4.0);
        if self.loading {
            ui.add_space(20.0);
            ui.vertical_centered(|ui| ui.spinner());
            return;
        }
        if let Some(items) = self.channel_items.clone() {
            egui::ScrollArea::vertical().show(ui, |ui| {
                self.video_grid(ui, &items);
            });
        }
    }

    fn page_detail(&mut self, ui: &mut egui::Ui) {
        if self.loading && self.detail.is_none() {
            self.back_button(ui);
            ui.add_space(30.0);
            ui.vertical_centered(|ui| {
                ui.spinner();
                ui.label("Memuat detail...");
            });
            return;
        }
        let Some(detail) = self.detail.clone() else {
            self.back_button(ui);
            ui.label("Detail tidak tersedia.");
            return;
        };
        self.request_image(&detail.pic);
        let accent = self.accent();
        let textures = &self.textures;
        let mut play: Option<api::Episode> = None;
        let mut back = false;
        egui::ScrollArea::vertical().show(ui, |ui| {
            if ui.button("← Kembali").clicked() {
                back = true;
            }
            ui.add_space(4.0);
            ui.horizontal_top(|ui| {
                let (rect, _) = ui.allocate_exact_size(Vec2::new(108.0, 158.0), Sense::hover());
                Self::paint_poster(textures, ui, rect, &detail.pic, accent);
                ui.vertical(|ui| {
                    ui.label(RichText::new(&detail.name).strong().size(18.0));
                    let mut meta = Vec::new();
                    if !detail.year.is_empty() {
                        meta.push(detail.year.clone());
                    }
                    if !detail.rating.is_empty() {
                        meta.push(format!("Rating {}", detail.rating));
                    }
                    if !detail.area.is_empty() {
                        meta.push(detail.area.clone());
                    }
                    if !meta.is_empty() {
                        ui.label(
                            RichText::new(meta.join(" • "))
                                .size(12.0)
                                .color(Color32::from_gray(170)),
                        );
                    }
                    if !detail.tag.is_empty() {
                        ui.label(
                            RichText::new(&detail.tag)
                                .size(12.0)
                                .color(Color32::from_gray(150)),
                        );
                    }
                    if !detail.blurb.is_empty() {
                        ui.add_space(2.0);
                        ui.label(RichText::new(&detail.blurb).size(12.0));
                    }
                });
            });
            if !detail.actor.is_empty() {
                ui.add_space(4.0);
                ui.label(
                    RichText::new(format!("Pemain: {}", detail.actor))
                        .size(11.0)
                        .color(Color32::from_gray(160)),
                );
            }
            if !detail.director.is_empty() {
                ui.label(
                    RichText::new(format!("Sutradara: {}", detail.director))
                        .size(11.0)
                        .color(Color32::from_gray(160)),
                );
            }
            ui.add_space(8.0);
            ui.separator();
            ui.label(RichText::new("Episode").strong().size(16.0));
            ui.add_space(2.0);
            for ep in &detail.episodes {
                ui.horizontal(|ui| {
                    let label = format!("E{}  {}", ep.episode, ep.title);
                    if ui.button(label).clicked() {
                        play = Some(ep.clone());
                    }
                });
                if let Some(p) = &ep.progress {
                    if p.duration > 0.0 && !p.completed {
                        let frac = (p.position / p.duration).clamp(0.0, 1.0) as f32;
                        ui.add(
                            egui::ProgressBar::new(frac)
                                .desired_width(ui.available_width() * 0.6)
                                .desired_height(4.0),
                        );
                    }
                }
                ui.add_space(2.0);
            }
        });
        if back {
            self.page = Page::Home;
        }
        if let Some(ep) = play {
            self.play_episode(&detail, &ep);
        }
    }

    fn page_continue(&mut self, ui: &mut egui::Ui) {
        let items = api::progress_all();
        if items.is_empty() {
            ui.add_space(30.0);
            ui.vertical_centered(|ui| {
                ui.label("Belum ada riwayat tontonan.");
            });
            return;
        }
        let mut open: Option<(String, u32)> = None;
        egui::ScrollArea::vertical().show(ui, |ui| {
            ui.label(RichText::new("Lanjut Tonton").strong().size(16.0));
            ui.add_space(4.0);
            for rec in &items {
                egui::Frame::new()
                    .fill(Color32::from_rgb(18, 18, 24))
                    .corner_radius(CornerRadius::same(8))
                    .inner_margin(egui::Margin::symmetric(10, 8))
                    .show(ui, |ui| {
                        let name = if rec.vod_name.is_empty() {
                            format!("Video {}", rec.vod_id)
                        } else {
                            rec.vod_name.clone()
                        };
                        ui.label(RichText::new(&name).strong());
                        let sub = if rec.episode_title.is_empty() {
                            format!("Episode {}", rec.episode)
                        } else {
                            format!("E{} • {}", rec.episode, rec.episode_title)
                        };
                        ui.label(
                            RichText::new(sub)
                                .size(12.0)
                                .color(Color32::from_gray(170)),
                        );
                        if rec.duration > 0.0 {
                            let frac = if rec.completed {
                                1.0
                            } else {
                                (rec.position / rec.duration).clamp(0.0, 1.0) as f32
                            };
                            ui.add(
                                egui::ProgressBar::new(frac)
                                    .desired_width(ui.available_width() * 0.7)
                                    .desired_height(4.0),
                            );
                        }
                        if ui
                            .add(egui::Button::new(if rec.completed {
                                "Putar ulang"
                            } else {
                                "Lanjut"
                            }))
                            .clicked()
                        {
                            open = Some((rec.vod_id.clone(), rec.episode));
                        }
                    });
                ui.add_space(6.0);
            }
        });
        if let Some((id, ep)) = open {
            self.open_detail(&id, Some(ep));
        }
    }

    fn page_theme(&mut self, ui: &mut egui::Ui) {
        ui.label(RichText::new("Tema").strong().size(16.0));
        ui.add_space(4.0);
        let current = self.theme_idx;
        ui.horizontal_wrapped(|ui| {
            for (i, (name, color)) in THEMES.iter().enumerate() {
                let text = RichText::new(*name).color(if i == current {
                    *color
                } else {
                    Color32::from_gray(200)
                });
                if ui
                    .add(egui::Button::new(text).frame(i == current))
                    .clicked()
                {
                    self.theme_idx = i;
                    apply_theme(&self.ctx, i);
                }
            }
        });
        ui.add_space(14.0);
        ui.separator();
        ui.add_space(8.0);
        ui.label(RichText::new("Pembaruan").strong().size(16.0));
        ui.add_space(4.0);
        if let Some(info) = self.update_info.clone() {
            ui.label(format!("Versi baru v{} tersedia.", info.version));
            if !info.notes.is_empty() {
                ui.label(
                    RichText::new(info.notes.chars().take(400).collect::<String>())
                        .size(12.0)
                        .color(Color32::from_gray(170)),
                );
            }
            if self.update_downloading {
                let (done, total) = self.update_progress;
                let frac = if total > 0 {
                    (done as f32 / total as f32).clamp(0.0, 1.0)
                } else {
                    0.0
                };
                ui.add(egui::ProgressBar::new(frac).show_percentage());
            } else if self.update_done {
                ui.label("Update sudah terunduh. Pasang lewat dialog sistem.");
            } else if ui.button("Update sekarang").clicked() {
                self.start_update();
            }
        } else if self.update_checking {
            ui.horizontal(|ui| {
                ui.spinner();
                ui.label("Memeriksa update...");
            });
        } else if self.update_checked {
            ui.label("Aplikasi versi terbaru.");
        }
        if let Some(err) = &self.update_error {
            ui.label(
                RichText::new(format!("Gagal cek update: {err}"))
                    .size(12.0)
                    .color(Color32::from_gray(170)),
            );
        }
        if ui.button("Cek update").clicked() {
            self.update_checking = true;
            self.update_checked = false;
            self.update_error = None;
            spawn_update_check(self.evt_tx.clone(), self.ctx.clone());
        }
        ui.add_space(14.0);
        ui.separator();
        ui.add_space(8.0);
        ui.label(
            RichText::new(format!(
                "MovieCine Android v{} • Rust + egui + MediaPlayer",
                env!("CARGO_PKG_VERSION")
            ))
            .size(12.0)
            .color(Color32::from_gray(150)),
        );
        ui.label(
            RichText::new("Update diambil dari GitHub Releases (mr-nicky-dev/movie-port).")
                .size(12.0)
                .color(Color32::from_gray(150)),
        );
        let _ = &self.dir;
    }
}

impl eframe::App for MovieApp {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        let ctx = ui.ctx().clone();
        while let Ok(evt) = self.evt_rx.try_recv() {
            self.handle_event(evt);
        }
        egui::Panel::top("top_bar")
            .frame(egui::Frame::new().inner_margin(egui::Margin::symmetric(10, 6)))
            .show(ui, |ui| self.top_bar(ui));
        egui::Panel::bottom("bottom_nav")
            .frame(egui::Frame::new().inner_margin(egui::Margin::symmetric(8, 4)))
            .show(ui, |ui| self.bottom_nav(ui));
        egui::CentralPanel::default()
            .frame(egui::Frame::new().inner_margin(egui::Margin::symmetric(10, 4)))
            .show(ui, |ui| self.central(ui));
        let _ = ctx;
    }
}

// ---------------------------------------------------------------------------
// Android entry point
// ---------------------------------------------------------------------------
#[no_mangle]
fn android_main(app: winit::platform::android::activity::AndroidApp) {
    android_logger::init_once(
        android_logger::Config::default()
            .with_max_level(log::LevelFilter::Info)
            .with_tag("MovieCine"),
    );
    let Some(dir) = app.internal_data_path() else {
        log::error!("internal data path not available");
        return;
    };
    let _ = std::fs::create_dir_all(&dir);
    log::info!("starting MovieCine Android, data dir: {}", dir.display());
    api::init_progress(&dir);
    let port = proxy::start();
    log::info!("local proxy on port {port}");

    let vm_ptr = app.vm_as_ptr() as *mut jni::sys::JavaVM;
    if let Ok(vm) = unsafe { JavaVM::from_raw(vm_ptr) } {
        let mut activity_raw: usize = 0;
        {
            if let Ok(mut guard) = vm.attach_current_thread() {
                let env: &mut JNIEnv = &mut guard;
                let activity = unsafe { JObject::from_raw(app.activity_as_ptr() as jobject) };
                if let Ok(global) = env.new_global_ref(&activity) {
                    let raw = global.as_raw();
                    std::mem::forget(global);
                    activity_raw = raw as usize;
                }
            }
        }
        if activity_raw != 0 {
            let _ = APP_ENV.set(AppEnv {
                vm,
                activity: activity_raw,
            });
        }
    }

    let options = eframe::NativeOptions {
        android_app: Some(app),
        ..Default::default()
    };
    let data_dir = dir.clone();
    if let Err(e) = eframe::run_native(
        "MovieCine",
        options,
        Box::new(move |cc| Ok(Box::new(MovieApp::new(cc, data_dir.clone())))),
    ) {
        log::error!("run_native failed: {e}");
    }
}
