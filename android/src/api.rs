//! MovieCine API client, crypto, progress store and subtitle data.
//! Ported from native/moviecine.py.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::{Mutex, OnceLock};
use std::time::{Duration, SystemTime, UNIX_EPOCH};

use aes::Aes128;
use base64::Engine;
use cbc::cipher::{block_padding::NoPadding, BlockDecryptMut, KeyIvInit};
use hmac::{Hmac, Mac};
use md5::Md5;
use serde::{Deserialize, Serialize};
use serde_json::{json, Value};
use sha2::{Digest, Sha256};

use crate::http;

type Aes128CbcDec = cbc::Decryptor<Aes128>;
type HmacSha256 = Hmac<Sha256>;

pub const BOOTSTRAP_BASE: &str = "https://ssh2.ie2y.com/";
pub const AES_KEY: &[u8; 16] = b"0123456789123456";
pub const AES_IV: &[u8; 16] = b"2015030120123456";
pub const SIGN_SECRET: &str = "47Q8tBqO4YqrMHf4";
pub const DEVICE_ENCRYPT_KEY: &str = "Zox882LYjEn4Rqpa";
pub const STREAM_CK: &str = "92b991dfcf878f362f6044f3d6e013255c0726617e4d17858890ecdab1d291c7";
pub const STREAM_CK_P: usize = 0;
pub const APP_ID: &str = "movieid";
pub const PACKAGE: &str = "com.moviecine.movie_id";
pub const VERSION: &str = "30003";
pub const CHANNEL: &str = "movieid_sh_1000";

const WS_KEY_TABLE: &str = "b81ae4c812cfec66b27d503a6d8bffb5 0197c28a07355e2947af5159445f1814 da231a790e4c0acd27f96addea705af8 24e36876e1694c638f674448752fab50 dd28733335123d986ef15f9cb34c5be1 ada064515a0e838c6aff3a2b8d442945 6802d78642ec37e88f23415c8612ccc7 00cd268e7a5096c47278bc0436e97173 c1337d3265888f78ed63ad220b30761b 8f5cc5079cbe19de656e627a7521b68d 4ac8ce4c1133afa0b0f08e25d41e7fb5 7b3b9467ee1dbd9ec3fca4415a9e9f51 5ae67d1184069b5aaadc2eaaa1429927 374a89cfc4b82d1cfc9ffedc204ccd13 03206b271cb97876283cf17d63ad99d4 ac13b7ec6fbc3458b1f05c8f88f1d3a8 4a8d980adc1fad167fb53beb3d17aa14 85d6b9fe6c61604d9aadebb8c6e0b3df 436b52c6a7605fb76dda84583370d65e 7be33a26479cbda09782ef2cfc94a6f3 620382e94c5129a23bba4aa35eeba8a0 ecbca2e4cf315288ca531943dfd673e2 e11596204cc4929db84c0fb64af546a7 dc52885983159e98c9862095c43412ef 2e7aa563136753979e09d68a07fac795 f6fea558e1c930b274aa7ff8122cbec7 a5b089b560005225df705142367fbb80 4a6a499dc81d440cc3d510c2411603d1 bff828f72dadb6305f31b8c1b68ed321 9f765a58095b199d75b77e1fb34fa42d 52e6a37bb1f2f06e0a1ab0efaa0def35 4266b51b8769aaa14c87acdf85840996 508e26c156b16fbceaa07d13494db06d c4f383454aa24a23c2a469c528d5d718 213ad579aa253db33b18918587a6277b f820d8dc7241d610660bab648d0b2aaa 7da175b43e3ebc570587eb50edd88709 592adef639a8de9ac9814d2a5b5e7d1c 909d976552c361881f327e00c10c17ec f9e79a1abceb8f24491910f2d58a3ada 277731d9a763071a5ff39b58a4ede39e 233b72057a91054ea6abec07cdb56c21 3d92a68c8ef074f57e31979a28f01abc 8c48cc2aa0359fba715a6b1d1b67c2ad b0c3d7bbdc20b582873af41740a44edb 7333d7c8ba4ad86aa8ad3bfb817b888c 0574b2aec39e0eb6de17ecae8100641c 2bc698c1646545055f7b4988491101a0 d78e64b85fe8bd86d94fba82680140c8 8ac770d91fd04c262f7ee4caa028a74a 5d3aba52931975ac6fbf8eef0c57768c fef131be5c2494fc76f1a3f8b7c01657 6102bb4785e43d5748787fa33ff64997 135af72c38a82ac9c17cd903605e0ca7 be653db7884ba111fa9240a1bc5cfc62 d4659138b6856db6aecc219574bfff11 77f71bc1a4e496e53cd435f5de451074 4cef246b4ffb4d8adbd050c0415d069f b4330e0ed8cc8d50e6708a20509192a0 0499d1c9795aedbcd3282f1a8076b927 17ce95e3d2a0862a42e4f55100c89154 9dfc5415d2e988670aaac0a7c37cb8d6 7a63e9e5d68a274fccf929049b351cb9 e8ddf1933c5e2c4fd74d90f9312311d9";

pub fn now_ms() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_millis() as u64)
        .unwrap_or(0)
}

pub fn md5_hex_upper(data: &[u8]) -> String {
    hex::encode_upper(Md5::digest(data))
}

pub fn md5_hex(data: &[u8]) -> String {
    hex::encode(Md5::digest(data))
}

// ---------------------------------------------------------------------------
// Stream URL signing
// ---------------------------------------------------------------------------
fn rc4(key: &[u8], data: &[u8]) -> Vec<u8> {
    let mut state = [0u8; 256];
    for (i, s) in state.iter_mut().enumerate() {
        *s = i as u8;
    }
    let mut j: u8 = 0;
    for i in 0..256 {
        j = j.wrapping_add(state[i]).wrapping_add(key[i % key.len()]);
        state.swap(i, j as usize);
    }
    let mut out = Vec::with_capacity(data.len());
    let (mut i, mut j): (u8, u8) = (0, 0);
    for &byte in data {
        i = i.wrapping_add(1);
        j = j.wrapping_add(state[i as usize]);
        state.swap(i as usize, j as usize);
        let k = state[(state[i as usize].wrapping_add(state[j as usize])) as usize];
        out.push(byte ^ k);
    }
    out
}

pub fn derive_ws_key() -> String {
    let raw = hex::decode(STREAM_CK).unwrap_or_default();
    let tokens: Vec<&str> = WS_KEY_TABLE.split_whitespace().collect();
    let table_key = tokens[STREAM_CK_P % tokens.len()].as_bytes();
    let out = rc4(table_key, &raw);
    // WS key is ASCII; use from_utf8_lossy just in case.
    String::from_utf8_lossy(&out).into_owned()
}

pub fn sign_stream_url(url: &str, key: &str) -> String {
    let base = url.split('?').next().unwrap_or(url);
    let path = if let Some((_, rest)) = base.split_once("://") {
        match rest.split_once('/') {
            Some((_, p)) => format!("/{p}"),
            None => "/".to_string(),
        }
    } else {
        base.to_string()
    };
    let ws_time = format!("{:x}", SystemTime::now().duration_since(UNIX_EPOCH).map(|d| d.as_secs()).unwrap_or(0));
    let secret = md5_hex(format!("{key}{path}{ws_time}").as_bytes());
    let sep = if url.contains('?') { '&' } else { '?' };
    format!("{url}{sep}wsSecret={secret}&wsTime={ws_time}")
}

pub fn hmac_hex(key: &str, data: &str) -> String {
    let mut mac = HmacSha256::new_from_slice(key.as_bytes()).expect("hmac key");
    mac.update(data.as_bytes());
    hex::encode(mac.finalize().into_bytes())
}

// ---------------------------------------------------------------------------
// Models
// ---------------------------------------------------------------------------
#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct VideoItem {
    pub id: String,
    pub name: String,
    pub year: String,
    pub pic: String,
}

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Channel {
    pub id: String,
    pub name: String,
}

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Episode {
    pub episode: u32,
    pub title: String,
    pub duration: String,
    pub duration_seconds: i64,
    #[serde(skip)]
    pub url: String,
    pub subtitle: bool,
    pub progress: Option<ProgressRecord>,
}

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Series {
    pub id: String,
    pub name: String,
    pub default: bool,
}

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Detail {
    pub id: String,
    pub name: String,
    pub pic: String,
    pub year: String,
    pub rating: String,
    pub tag: String,
    pub blurb: String,
    pub actor: String,
    pub director: String,
    pub area: String,
    pub series: Vec<Series>,
    pub episodes: Vec<Episode>,
}

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct HomeData {
    pub featured: Option<VideoItem>,
    pub hot: Vec<VideoItem>,
    pub channels: Vec<Channel>,
    #[serde(rename = "continue")]
    pub continue_list: Vec<ProgressRecord>,
}

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct ProgressRecord {
    pub vod_id: String,
    pub episode: u32,
    pub position: f64,
    pub duration: f64,
    pub completed: bool,
    pub updated: i64,
    #[serde(default)]
    pub vod_name: String,
    #[serde(default)]
    pub pic: String,
    #[serde(default)]
    pub episode_title: String,
}

#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct UpdateInfo {
    pub version: String,
    pub tag: String,
    pub notes: String,
    pub url: String,
    pub size: u64,
    pub name: String,
}

// ---------------------------------------------------------------------------
// Progress store (global, shared with the Java player callback)
// ---------------------------------------------------------------------------
struct ProgressStore {
    path: PathBuf,
    data: HashMap<String, Value>,
}

static PROGRESS: OnceLock<Mutex<ProgressStore>> = OnceLock::new();

pub fn init_progress(dir: &Path) {
    let path = dir.join("progress.json");
    let data = match std::fs::read(&path) {
        Ok(bytes) => serde_json::from_slice::<Value>(&bytes)
            .ok()
            .and_then(|v| v.as_object().cloned())
            .map(|m| m.into_iter().collect())
            .unwrap_or_default(),
        Err(_) => HashMap::new(),
    };
    let _ = PROGRESS.set(Mutex::new(ProgressStore { path, data }));
}

fn store() -> Option<&'static Mutex<ProgressStore>> {
    PROGRESS.get()
}

impl ProgressStore {
    fn save(&self) {
        if let Some(parent) = self.path.parent() {
            let _ = std::fs::create_dir_all(parent);
        }
        let obj: serde_json::Map<String, Value> = self
            .data
            .iter()
            .map(|(k, v)| (k.clone(), v.clone()))
            .collect();
        let text = serde_json::to_string_pretty(&Value::Object(obj)).unwrap_or_else(|_| "{}".into());
        let tmp = self.path.with_extension("tmp");
        if std::fs::write(&tmp, text).is_ok() {
            let _ = std::fs::rename(&tmp, &self.path);
        }
    }

    fn update(&mut self, payload: &Value) -> Result<ProgressRecord, String> {
        let vod_id = value_str(payload.get("vod_id")).trim().to_string();
        let episode = payload
            .get("episode")
            .and_then(|v| v.as_u64().or_else(|| v.as_str().and_then(|s| s.parse().ok())))
            .unwrap_or(0) as u32;
        let num = |key: &str| -> f64 {
            payload
                .get(key)
                .and_then(|v| v.as_f64().or_else(|| v.as_str().and_then(|s| s.parse().ok())))
                .unwrap_or(0.0)
                .max(0.0)
        };
        let mut position = num("position");
        let mut duration = num("duration");
        if vod_id.is_empty() || episode < 1 {
            return Err("vod_id and episode are required".into());
        }
        let key = format!("{vod_id}:{episode}");
        let old = self.data.get(&key).cloned().unwrap_or_else(|| json!({}));
        if duration <= 0.0 {
            duration = old.get("duration").and_then(|v| v.as_f64()).unwrap_or(0.0);
        }
        if position > duration && duration > 0.0 {
            position = duration;
        }
        let flag = payload
            .get("completed")
            .and_then(|v| v.as_bool())
            .unwrap_or(false);
        let ended = flag || (duration > 0.0 && position >= (duration - 20.0).max(0.0));
        let mut rec = old.as_object().cloned().unwrap_or_default();
        rec.insert("vod_id".into(), json!(vod_id));
        rec.insert("episode".into(), json!(episode));
        rec.insert("position".into(), json!((position * 100.0).round() / 100.0));
        rec.insert("duration".into(), json!((duration * 100.0).round() / 100.0));
        rec.insert("completed".into(), json!(ended));
        rec.insert(
            "updated".into(),
            json!(SystemTime::now().duration_since(UNIX_EPOCH).map(|d| d.as_secs()).unwrap_or(0)),
        );
        for field in ["vod_name", "pic", "episode_title"] {
            if let Some(v) = payload.get(field) {
                if !v.is_null() {
                    rec.insert(field.into(), json!(value_str(Some(v))));
                }
            }
        }
        let val = Value::Object(rec);
        self.data.insert(key, val.clone());
        self.save();
        serde_json::from_value(val).map_err(|e| e.to_string())
    }
}

fn progress_all_raw() -> Vec<ProgressRecord> {
    let Some(m) = store() else {
        return Vec::new();
    };
    let guard = m.lock().unwrap();
    let mut out: Vec<ProgressRecord> = guard
        .data
        .values()
        .filter_map(|v| serde_json::from_value::<ProgressRecord>(v.clone()).ok())
        .collect();
    out.sort_by(|a, b| b.updated.cmp(&a.updated));
    out
}

pub fn progress_all() -> Vec<ProgressRecord> {
    progress_all_raw()
}

pub fn progress_get(vod_id: &str, episode: u32) -> Option<ProgressRecord> {
    let m = store()?;
    let guard = m.lock().ok()?;
    let v = guard.data.get(&format!("{vod_id}:{episode}"))?;
    serde_json::from_value(v.clone()).ok()
}

pub fn progress_update_payload(payload: Value) -> Result<ProgressRecord, String> {
    let m = store().ok_or("progress store not ready")?;
    let mut guard = m.lock().unwrap();
    guard.update(&payload)
}

impl ProgressStore {
    fn update_payload(&mut self, payload: &Value) -> Result<ProgressRecord, String> {
        self.update(payload)
    }
}

pub fn progress_update(
    vod_id: &str,
    episode: u32,
    position: f64,
    duration: f64,
    completed: bool,
    vod_name: Option<&str>,
    pic: Option<&str>,
    episode_title: Option<&str>,
) -> Result<ProgressRecord, String> {
    let mut payload = json!({
        "vod_id": vod_id,
        "episode": episode,
        "position": position,
        "duration": duration,
        "completed": completed,
    });
    if let Some(obj) = payload.as_object_mut() {
        if let Some(v) = vod_name {
            obj.insert("vod_name".into(), json!(v));
        }
        if let Some(v) = pic {
            obj.insert("pic".into(), json!(v));
        }
        if let Some(v) = episode_title {
            obj.insert("episode_title".into(), json!(v));
        }
    }
    let m = store().ok_or("progress store not ready")?;
    let mut guard = m.lock().unwrap();
    guard.update_payload(&payload)
}

// ---------------------------------------------------------------------------
// JSON helpers
// ---------------------------------------------------------------------------
fn value_str(v: Option<&Value>) -> String {
    match v {
        Some(Value::String(s)) => s.clone(),
        Some(Value::Number(n)) => n.to_string(),
        Some(Value::Bool(b)) => b.to_string(),
        _ => String::new(),
    }
}

fn pick_str(v: &Value, keys: &[&str]) -> String {
    for k in keys {
        let s = value_str(v.get(*k));
        if !s.is_empty() {
            return s;
        }
    }
    String::new()
}

// ---------------------------------------------------------------------------
// Client
// ---------------------------------------------------------------------------
#[derive(Clone, Debug, Default, Serialize, Deserialize)]
struct Config {
    #[serde(default)]
    device_id: String,
    #[serde(default)]
    base: String,
    #[serde(default)]
    token: String,
    #[serde(default)]
    inited: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    androidid: Option<String>,
}

pub struct Client {
    cfg: Config,
    cfg_path: PathBuf,
    base: String,
    token: String,
    device_id: String,
    androidid: String,
}

fn random_device_id() -> String {
    if let Ok(mut f) = std::fs::File::open("/dev/urandom") {
        use std::io::Read;
        let mut buf = [0u8; 8];
        if f.read_exact(&mut buf).is_ok() {
            return hex::encode(buf);
        }
    }
    format!("{:016x}", now_ms())
}

impl Client {
    pub fn new(dir: &Path) -> Self {
        let cfg_path = dir.join("config.json");
        let mut cfg = std::fs::read(&cfg_path)
            .ok()
            .and_then(|b| serde_json::from_slice::<Config>(&b).ok())
            .unwrap_or_default();
        if cfg.device_id.is_empty() {
            cfg.device_id = random_device_id();
        }
        let base = if cfg.base.is_empty() {
            BOOTSTRAP_BASE.to_string()
        } else {
            cfg.base.clone()
        };
        let token = cfg.token.clone();
        let device_id = cfg.device_id.clone();
        let androidid = cfg
            .androidid
            .clone()
            .unwrap_or_else(|| device_id.clone());
        let mut c = Client {
            cfg,
            cfg_path,
            base,
            token,
            device_id,
            androidid,
        };
        c.save();
        c
    }

    fn save(&mut self) {
        self.cfg.device_id = self.device_id.clone();
        self.cfg.base = self.base.clone();
        self.cfg.token = self.token.clone();
        if let Some(p) = self.cfg_path.parent() {
            let _ = std::fs::create_dir_all(p);
        }
        if let Ok(text) = serde_json::to_string_pretty(&self.cfg) {
            let _ = std::fs::write(&self.cfg_path, text);
        }
    }

    fn headers(&self) -> Vec<(String, String)> {
        let cur_time = now_ms().to_string();
        let sign = md5_hex_upper(
            format!("{SIGN_SECRET}{}{cur_time}", self.device_id).as_bytes(),
        );
        vec![
            ("User-Agent".into(), "okhttp/3.10.0".into()),
            ("Content-Type".into(), "application/x-www-form-urlencoded".into()),
            ("app_id".into(), APP_ID.into()),
            ("package_name".into(), PACKAGE.into()),
            ("version".into(), VERSION.into()),
            ("sys_platform".into(), "2".into()),
            ("mob_mfr".into(), "linux".into()),
            ("mobmodel".into(), "linux".into()),
            ("sysrelease".into(), "6.1".into()),
            ("device_id".into(), self.device_id.clone()),
            ("gaid".into(), String::new()),
            ("channel_code".into(), CHANNEL.into()),
            ("androidid".into(), self.androidid.clone()),
            ("cur_time".into(), cur_time),
            ("token".into(), self.token.clone()),
            ("sign".into(), sign),
            ("is_vvv".into(), "0".into()),
            ("is_language".into(), "0".into()),
            ("is_display".into(), "0".into()),
            ("app_language".into(), "en".into()),
            ("en_al".into(), "0".into()),
        ]
    }

    fn decode(body: &[u8]) -> Result<Value, String> {
        let text = String::from_utf8_lossy(body);
        let trimmed = text.trim();
        if trimmed.starts_with('{') || trimmed.starts_with('[') {
            return serde_json::from_str(trimmed).map_err(|e| format!("bad json: {e}"));
        }
        if trimmed.starts_with("error") || trimmed.starts_with("system") {
            return Err(trimmed.to_string());
        }
        let cleaned: String = trimmed.chars().filter(|c| !c.is_whitespace()).collect();
        let raw = base64::engine::general_purpose::STANDARD
            .decode(cleaned.as_bytes())
            .map_err(|e| format!("bad base64: {e}"))?;
        if raw.len() % 16 != 0 || raw.is_empty() {
            return Err("bad cipher length".into());
        }
        let mut buf = raw;
        let dec = Aes128CbcDec::new_from_slices(AES_KEY, AES_IV).map_err(|e| e.to_string())?;
        let plain = dec
            .decrypt_padded_mut::<NoPadding>(&mut buf)
            .map_err(|e| format!("decrypt: {e}"))?;
        let pad = plain.last().copied().unwrap_or(0) as usize;
        let plain = if pad > 0 && pad <= 16 && pad <= plain.len() {
            &plain[..plain.len() - pad]
        } else {
            plain
        };
        serde_json::from_slice(plain).map_err(|e| format!("bad payload json: {e}"))
    }

    fn post(&self, path: &str, pairs: &[(&str, String)], base_override: Option<&str>) -> Result<Value, String> {
        let base = base_override.unwrap_or(&self.base);
        let url = format!("{}{}", base.trim_end_matches('/'), path);
        let owned: Vec<(String, String)> = pairs
            .iter()
            .map(|(k, v)| (k.to_string(), v.clone()))
            .collect();
        let body = http::form_encode(&owned);
        let hdrs = self.headers();
        let hdr_refs: Vec<(&str, &str)> = hdrs
            .iter()
            .map(|(k, v)| (k.as_str(), v.as_str()))
            .collect();
        let resp = http::request(
            "POST",
            &url,
            &hdr_refs,
            Some(body.as_bytes()),
            Duration::from_secs(25),
        )?;
        if resp.status >= 400 {
            return Err(format!("HTTP {} from {path}", resp.status));
        }
        Self::decode(&resp.body)
    }

    pub fn init(&mut self) -> Result<(), String> {
        let data = self.post(
            "/api/public/init",
            &[("is_install", "0".to_string())],
            Some(BOOTSTRAP_BASE),
        )?;
        let code = data.get("code").and_then(|v| v.as_i64()).unwrap_or(0);
        if code != 10000 {
            return Err(format!("init failed: code {code}"));
        }
        let res = data.get("result").cloned().unwrap_or_else(|| json!({}));
        let new_base = {
            let sys = res.get("sys_conf").cloned().unwrap_or_else(|| json!({}));
            let v = pick_str(&sys, &["api_url2", "api_url"]);
            if v.is_empty() {
                self.base.clone()
            } else {
                v
            }
        };
        let token = res
            .get("user_info")
            .and_then(|u| u.get("token"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let changed = new_base != self.base || (!token.is_empty() && token != self.token);
        self.base = new_base;
        if !token.is_empty() {
            self.token = token;
        }
        if changed {
            self.save();
        }
        Ok(())
    }

    fn ensure_init(&mut self) -> Result<(), String> {
        if self.token.is_empty() || !self.cfg.inited {
            self.init()?;
            self.cfg.inited = true;
            self.save();
        }
        Ok(())
    }

    fn norm_items(items: &[Value]) -> Vec<VideoItem> {
        let mut out = Vec::new();
        for it in items {
            let id = pick_str(it, &["id", "vod_id"]);
            let name = pick_str(it, &["name", "vod_name"]);
            if id.is_empty() || name.is_empty() {
                continue;
            }
            let year = pick_str(it, &["year", "vod_year"]);
            let pic = pick_str(it, &["vod_pic", "pic"]);
            out.push(VideoItem {
                id,
                name: if name.is_empty() { "?".into() } else { name },
                year,
                pic,
            });
        }
        out
    }

    fn videos_from_modules(modules: &[Value]) -> Vec<VideoItem> {
        let mut out: Vec<VideoItem> = Vec::new();
        for m in modules {
            let blocks = m
                .get("block_list")
                .and_then(|v| v.as_array())
                .cloned()
                .unwrap_or_default();
            for b in blocks {
                let info = b.get("vod_info").cloned().unwrap_or_else(|| json!({}));
                let mut name = pick_str(&b, &["vod_name"]);
                if name.is_empty() {
                    name = pick_str(&info, &["vod_name"]);
                }
                let mut id = pick_str(&info, &["id"]);
                if id.is_empty() {
                    id = pick_str(&b, &["data_id"]);
                }
                if id.is_empty() || name.is_empty() {
                    continue;
                }
                let mut pic = pick_str(&info, &["vod_pic"]);
                if pic.is_empty() {
                    pic = pick_str(&b, &["banner_pic"]);
                }
                let year = pick_str(&info, &["vod_year"]);
                out.push(VideoItem { id, name, year, pic });
            }
        }
        let mut seen = std::collections::HashSet::new();
        out.retain(|v| seen.insert(v.id.clone()));
        out
    }

    pub fn home(&mut self) -> Result<HomeData, String> {
        let hot = self.hot_search()?;
        let channels = self.channels().unwrap_or_default();
        let continue_list = progress_all();
        Ok(HomeData {
            featured: hot.first().cloned(),
            hot,
            channels,
            continue_list,
        })
    }

    pub fn hot_search(&mut self) -> Result<Vec<VideoItem>, String> {
        self.ensure_init()?;
        let r = self.post("/api/search/hot_search", &[], None)?;
        let items = r
            .get("result")
            .and_then(|v| v.as_array())
            .cloned()
            .unwrap_or_default();
        Ok(Self::norm_items(&items))
    }

    pub fn channels(&mut self) -> Result<Vec<Channel>, String> {
        self.ensure_init()?;
        let r = self.post("/api/channel/get_list", &[], None)?;
        let items = r
            .get("result")
            .and_then(|v| v.as_array())
            .cloned()
            .unwrap_or_default();
        let mut out = Vec::new();
        for ch in items {
            let id = pick_str(&ch, &["id"]);
            let mut name = pick_str(&ch, &["channel_name"]);
            if name.is_empty() {
                name = id.clone();
            }
            if !id.is_empty() {
                out.push(Channel { id, name });
            }
        }
        Ok(out)
    }

    pub fn channel_info(&mut self, channel_id: &str, page: u32) -> Result<Vec<VideoItem>, String> {
        self.ensure_init()?;
        let r = self.post(
            "/api/channel/get_info",
            &[
                ("channel_id", channel_id.to_string()),
                ("curPage", page.to_string()),
                ("pageSize", "24".to_string()),
            ],
            None,
        )?;
        let code = r.get("code").and_then(|v| v.as_i64()).unwrap_or(0);
        if code != 10000 {
            return Err(format!("channel failed: {code}"));
        }
        let modules = r
            .get("result")
            .and_then(|v| v.as_array())
            .cloned()
            .unwrap_or_default();
        Ok(Self::videos_from_modules(&modules))
    }

    pub fn search(&mut self, keyword: &str, page: u32) -> Result<Vec<VideoItem>, String> {
        self.ensure_init()?;
        let r = self.post(
            "/api/search/result",
            &[
                ("kw", keyword.to_string()),
                ("pn", page.to_string()),
            ],
            None,
        )?;
        let code = r.get("code").and_then(|v| v.as_i64()).unwrap_or(0);
        if code != 10000 {
            return Err(format!("search failed: {code}"));
        }
        let items = r
            .get("result")
            .and_then(|v| v.as_array())
            .cloned()
            .unwrap_or_default();
        Ok(Self::norm_items(&items))
    }

    pub fn detail(&mut self, vod_id: &str) -> Result<Detail, String> {
        self.ensure_init()?;
        let cur_time = now_ms().to_string();
        let sign = md5_hex_upper(
            format!("{DEVICE_ENCRYPT_KEY}{}{vod_id}{cur_time}", self.androidid).as_bytes(),
        );
        let r = self.post(
            "/api/vod/info_new",
            &[
                ("vod_id", vod_id.to_string()),
                ("cur_time", cur_time),
                ("sign", sign),
                ("audio_type", "0".to_string()),
            ],
            None,
        )?;
        let code = r.get("code").and_then(|v| v.as_i64()).unwrap_or(0);
        if code != 10000 {
            let msg = pick_str(&r, &["message"]);
            return Err(if msg.is_empty() {
                format!("detail failed: {code}")
            } else {
                msg
            });
        }
        let d = r.get("result").cloned().unwrap_or_else(|| json!({}));
        let vid = {
            let v = pick_str(&d, &["id"]);
            if v.is_empty() {
                vod_id.to_string()
            } else {
                v
            }
        };
        let mut eps = Vec::new();
        let collections = d
            .get("vod_collection")
            .and_then(|v| v.as_array())
            .cloned()
            .unwrap_or_default();
        for ep in collections {
            let url = pick_str(&ep, &["vod_url"]);
            if url.is_empty() {
                continue;
            }
            let number = eps.len() as u32 + 1;
            let mut title = pick_str(&ep, &["title"]);
            if title.is_empty() {
                title = number.to_string();
            }
            let duration_seconds = ep
                .get("vod_duration")
                .and_then(|v| {
                    v.as_i64()
                        .or_else(|| v.as_str().and_then(|s| s.parse().ok()))
                })
                .unwrap_or(0);
            eps.push(Episode {
                episode: number,
                title,
                duration: pick_str(&ep, &["duration"]),
                duration_seconds,
                subtitle: has_subtitle(&vid, number),
                url,
                progress: progress_get(&vid, number),
            });
        }
        let mut series = Vec::new();
        for item in d
            .get("series_info")
            .and_then(|v| v.as_array())
            .cloned()
            .unwrap_or_default()
        {
            let id = pick_str(&item, &["vod_id"]);
            if id.is_empty() {
                continue;
            }
            series.push(Series {
                id,
                name: pick_str(&item, &["series"]),
                default: item.get("default").and_then(|v| v.as_bool()).unwrap_or(false),
            });
        }
        Ok(Detail {
            id: vid,
            name: {
                let n = pick_str(&d, &["vod_name"]);
                if n.is_empty() { "?".into() } else { n }
            },
            pic: pick_str(&d, &["vod_pic"]),
            year: pick_str(&d, &["vod_year"]),
            rating: pick_str(&d, &["vod_douban_score"]),
            tag: pick_str(&d, &["vod_tag"]),
            blurb: pick_str(&d, &["vod_blurb"]),
            actor: pick_str(&d, &["vod_actor"]),
            director: pick_str(&d, &["vod_director"]),
            area: pick_str(&d, &["vod_area"]),
            series,
            episodes: eps,
        })
    }
}

// ---------------------------------------------------------------------------
// Subtitles (bundled SRT files)
// ---------------------------------------------------------------------------
pub fn has_subtitle(vod_id: &str, episode: u32) -> bool {
    vod_id == "659701755" && (1..=10).contains(&episode)
}

pub fn subtitle_srt(vod_id: &str, episode: u32) -> Option<&'static str> {
    if vod_id != "659701755" {
        return None;
    }
    let s = match episode {
        1 => include_str!("../../native/subtitles/mr-robot-s01/S01E01.srt"),
        2 => include_str!("../../native/subtitles/mr-robot-s01/S01E02.srt"),
        3 => include_str!("../../native/subtitles/mr-robot-s01/S01E03.srt"),
        4 => include_str!("../../native/subtitles/mr-robot-s01/S01E04.srt"),
        5 => include_str!("../../native/subtitles/mr-robot-s01/S01E05.srt"),
        6 => include_str!("../../native/subtitles/mr-robot-s01/S01E06.srt"),
        7 => include_str!("../../native/subtitles/mr-robot-s01/S01E07.srt"),
        8 => include_str!("../../native/subtitles/mr-robot-s01/S01E08.srt"),
        9 => include_str!("../../native/subtitles/mr-robot-s01/S01E09.srt"),
        10 => include_str!("../../native/subtitles/mr-robot-s01/S01E10.srt"),
        _ => return None,
    };
    Some(s)
}

pub fn srt_to_vtt(data: &str) -> String {
    let text = data.trim_start_matches('\u{feff}').replace("\r\n", "\n").replace('\r', "\n");
    let mut out = String::new();
    for line in text.lines() {
        let mut cleaned = String::new();
        // Remove <font ...> / </font> tags and {\anN} tags.
        let bytes = line.as_bytes();
        let mut i = 0;
        while i < bytes.len() {
            let rest = &line[i..];
            if rest.starts_with("<font") {
                if let Some(end) = rest.find('>') {
                    i += end + 1;
                    continue;
                }
            }
            if rest.starts_with("</font>") {
                i += 7;
                continue;
            }
            if rest.starts_with("{\\an") {
                if let Some(end) = rest.find('}') {
                    i += end + 1;
                    continue;
                }
            }
            let ch = rest.chars().next().unwrap();
            cleaned.push(ch);
            i += ch.len_utf8();
        }
        let cleaned = if cleaned.contains("-->") {
            cleaned.replace(',', ".")
        } else {
            cleaned
        };
        out.push_str(&cleaned);
        out.push('\n');
    }
    format!("WEBVTT\n\n{}\n", out.trim())
}

// ---------------------------------------------------------------------------
// GitHub Releases update check
// ---------------------------------------------------------------------------
fn parse_version(tag: &str) -> Vec<u64> {
    let bytes: Vec<char> = tag.chars().collect();
    let mut i = 0;
    while i < bytes.len() && !bytes[i].is_ascii_digit() {
        i += 1;
    }
    let mut out = Vec::new();
    let mut cur = String::new();
    while i < bytes.len() {
        let c = bytes[i];
        if c.is_ascii_digit() {
            cur.push(c);
        } else if c == '.' {
            if cur.is_empty() {
                break;
            }
            out.push(cur.parse().unwrap_or(0));
            cur.clear();
        } else {
            break;
        }
        i += 1;
    }
    if !cur.is_empty() {
        out.push(cur.parse().unwrap_or(0));
    }
    out
}

fn version_gt(a: &[u64], b: &[u64]) -> bool {
    let n = a.len().max(b.len());
    for i in 0..n {
        let x = a.get(i).copied().unwrap_or(0);
        let y = b.get(i).copied().unwrap_or(0);
        if x != y {
            return x > y;
        }
    }
    false
}

pub fn check_update() -> Result<Option<UpdateInfo>, String> {
    let resp = http::get(
        "https://api.github.com/repos/mr-nicky-dev/movie-port/releases/latest",
        &[
            ("Accept", "application/vnd.github+json"),
            ("User-Agent", "MovieCine-Android"),
        ],
    )?;
    if resp.status == 404 {
        return Ok(None);
    }
    if resp.status != 200 {
        return Err(format!("GitHub API HTTP {}", resp.status));
    }
    let v: Value = serde_json::from_slice(&resp.body).map_err(|e| e.to_string())?;
    let tag = pick_str(&v, &["tag_name"]);
    if tag.is_empty() {
        return Ok(None);
    }
    let new_ver = parse_version(&tag);
    let cur_ver = parse_version(env!("CARGO_PKG_VERSION"));
    if !version_gt(&new_ver, &cur_ver) {
        return Ok(None);
    }
    let mut chosen: Option<(String, String, u64)> = None;
    for asset in v
        .get("assets")
        .and_then(|a| a.as_array())
        .cloned()
        .unwrap_or_default()
    {
        let name = pick_str(&asset, &["name"]);
        if name.to_ascii_lowercase().ends_with(".apk") {
            let url = pick_str(&asset, &["browser_download_url"]);
            let size = asset.get("size").and_then(|s| s.as_u64()).unwrap_or(0);
            if !url.is_empty() {
                chosen = Some((name, url, size));
                break;
            }
        }
    }
    let Some((name, url, size)) = chosen else {
        return Ok(None);
    };
    Ok(Some(UpdateInfo {
        version: new_ver
            .iter()
            .map(|n| n.to_string())
            .collect::<Vec<_>>()
            .join("."),
        tag,
        notes: pick_str(&v, &["body"]),
        url,
        size,
        name,
    }))
}
