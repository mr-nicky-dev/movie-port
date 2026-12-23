/* MovieCine streaming UI: catalog, watch progress, HLS player, Indonesian subtitles. */
const app = document.getElementById("app");
const toastEl = document.getElementById("toast");
const searchForm = document.getElementById("search-form");
const searchInput = document.getElementById("search-input");

const state = {
  home: null,
  sections: [],
  animeItems: [],
  animeShown: 30,
  moviesItems: [],
  moviesShown: 30,
  detail: null,
  current: null,
  hls: null,
  lastPayload: null,
};

/* hls.js is large (~625 KB), so load it only when a player opens. */
let hlsScriptPromise = null;
function ensureHls() {
  if (window.Hls) return Promise.resolve(window.Hls);
  if (hlsScriptPromise) return hlsScriptPromise;
  hlsScriptPromise = new Promise((resolve, reject) => {
    const script = document.createElement("script");
    script.src = "/hls.min.js";
    script.async = true;
    script.onload = () => resolve(window.Hls);
    script.onerror = () => {
      hlsScriptPromise = null;
      reject(new Error("Gagal memuat pemutar HLS"));
    };
    document.head.appendChild(script);
  });
  return hlsScriptPromise;
}

const THEMES = [
  { id: "default", name: "Merah" },
  { id: "ocean", name: "Biru" },
  { id: "emerald", name: "Hijau" },
  { id: "violet", name: "Ungu" },
  { id: "amber", name: "Amber" },
];

function applyTheme(id) {
  if (!THEMES.some((t) => t.id === id)) id = "default";
  document.documentElement.setAttribute("data-theme", id);
  try { localStorage.setItem("moviecine-theme", id); } catch (_) { /* ignore */ }
  document.querySelectorAll("[data-theme-pick]").forEach((btn) => {
    btn.classList.toggle("active", btn.getAttribute("data-theme-pick") === id);
  });
}

function themeName(id) {
  const item = THEMES.find((t) => t.id === id);
  return item ? item.name : "Merah";
}

function cycleTheme() {
  const current = document.documentElement.getAttribute("data-theme") || "default";
  const idx = THEMES.findIndex((t) => t.id === current);
  const next = THEMES[(idx + 1) % THEMES.length];
  applyTheme(next.id);
  toast(`Tema: ${next.name}`);
}

let toastTimer = null;
function toast(message) {
  toastEl.textContent = message;
  toastEl.classList.add("show");
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toastEl.classList.remove("show"), 3200);
}

function setBottomActive(tab) {
  document.querySelectorAll(".bottom-item").forEach((btn) => {
    btn.classList.toggle("active", btn.getAttribute("data-bottom") === tab);
  });
}

function esc(value) {
  return String(value == null ? "" : value)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");
}

/* Safe inline background-image value; blocks CSS injection via image URLs. */
function cssBg(url) {
  const value = String(url || "").trim();
  if (!/^(https?:\/\/|\/)/i.test(value)) return "";
  const escaped = value.replace(/\\/g, "\\\\").replace(/'/g, "\\'").replace(/[\r\n]/g, "");
  return `background-image:url('${esc(escaped)}')`;
}

function fmtTime(seconds) {
  const s = Math.max(0, Math.floor(Number(seconds) || 0));
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  const sec = s % 60;
  if (h > 0) {
    return `${h}:${String(m).padStart(2, "0")}:${String(sec).padStart(2, "0")}`;
  }
  return `${m}:${String(sec).padStart(2, "0")}`;
}

async function api(url, options) {
  const res = await fetch(url, options);
  let data = {};
  try {
    data = await res.json();
  } catch (_) {
    data = {};
  }
  if (!res.ok) {
    const error = new Error(data.error || `Permintaan gagal (${res.status})`);
    error.status = res.status;
    throw error;
  }
  return data;
}

function loadingHtml(text) {
  return `<div class="loading">${esc(text)}</div>`;
}

function errorHtml(message) {
  return `<div class="error-box"><strong>Terjadi kesalahan</strong>${esc(message)}</div>`;
}

/* ------------------------------------------------------------------ */
/* Progress helpers                                                    */
/* ------------------------------------------------------------------ */
function progressPct(progress) {
  if (!progress || !progress.duration || progress.duration <= 0) return 0;
  return Math.max(0, Math.min(100, (progress.position / progress.duration) * 100));
}

function buildProgressPayload(completed) {
  const cur = state.current;
  if (!cur) return null;
  const video = cur.video;
  const duration =
    video && isFinite(video.duration) && video.duration > 0
      ? video.duration
      : cur.ep.duration_seconds || (cur.ep.progress && cur.ep.progress.duration) || 0;
  const position = video ? Number(video.currentTime) || 0 : 0;
  return {
    vod_id: cur.detail.id,
    episode: cur.ep.episode,
    position,
    duration,
    completed: Boolean(completed),
    vod_name: cur.detail.name,
    pic: cur.detail.pic,
    episode_title: cur.ep.title,
  };
}

const PROGRESS_STORE_KEY = "moviecine-progress";
const AUTH_KEY = "moviecine-auth";
const DEVICE_KEY = "moviecine-device-id";
const CLOUD_RECORD_DEVICE = "__cloud__";

function loadDeviceId() {
  try {
    let id = localStorage.getItem(DEVICE_KEY);
    if (!id) {
      const rand = Math.random().toString(36).slice(2) + Date.now().toString(36);
      id = "dev-" + rand;
      localStorage.setItem(DEVICE_KEY, id);
    }
    return id;
  } catch (_) {
    return "dev-local";
  }
}
const DEVICE_ID = loadDeviceId();
/* APK WebView sekarang memuat situs langsung, jadi API cukup pakai URL relatif. */
const CLOUD_BASE = "";
let auth = loadAuth();
let cloudProgress = [];
let authMode = "login";

function loadAuth() {
  try {
    const data = JSON.parse(localStorage.getItem(AUTH_KEY) || "null");
    if (data && data.token) {
      return { token: String(data.token), username: String(data.username || "") };
    }
  } catch (_) { /* ignore */ }
  return null;
}

function saveAuth(data) {
  auth = data;
  try {
    if (data) {
      localStorage.setItem(AUTH_KEY, JSON.stringify(data));
    } else {
      localStorage.removeItem(AUTH_KEY);
      /* Do not leave one account's watch history for the next account. */
      localStorage.removeItem(PROGRESS_STORE_KEY);
    }
  } catch (_) { /* ignore */ }
  if (typeof syncChatAuthUi === "function") {
    try { syncChatAuthUi(); } catch (_) { /* ignore */ }
  }
}

function authHeaders(extra) {
  const headers = Object.assign({}, extra || {});
  if (auth && auth.token) headers.Authorization = "Bearer " + auth.token;
  return headers;
}

function cloudUrl(path) {
  return CLOUD_BASE + path;
}

function loadLocalProgress() {
  try {
    const data = JSON.parse(localStorage.getItem(PROGRESS_STORE_KEY) || "{}");
    return data && typeof data === "object" ? data : {};
  } catch (_) {
    return {};
  }
}

function localProgressKey(vodId, episode) {
  return `${vodId}:${Number(episode)}`;
}

function progressTime(record) {
  const value = Number(record && record.updated);
  return isFinite(value) ? value : 0;
}

/* Newest watch history first (top), oldest last (bottom). */
function sortProgressNewestFirst(records) {
  return (records || []).slice().sort((a, b) => {
    const byTime = progressTime(b) - progressTime(a);
    if (byTime !== 0) return byTime;
    return Number(b.episode || 0) - Number(a.episode || 0);
  });
}

/* Progress also lives in the browser, so it survives server restarts and
   serverless deployments where the server filesystem is temporary. */
function saveLocalProgress(payload) {
  if (!payload || !payload.vod_id || !payload.episode) return;
  try {
    const all = loadLocalProgress();
    const key = localProgressKey(payload.vod_id, payload.episode);
    const old = all[key] || {};
    const duration = Number(payload.duration) || Number(old.duration) || 0;
    let position = Math.max(0, Number(payload.position) || 0);
    if (position > duration && duration > 0) position = duration;
    const completed =
      Boolean(payload.completed) || (duration > 0 && position >= Math.max(0, duration - 20));
    const rec = {
      ...old,
      vod_id: String(payload.vod_id),
      episode: Number(payload.episode),
      position: Math.round(position * 100) / 100,
      duration: Math.round(duration * 100) / 100,
      completed,
      updated: Math.floor(Date.now() / 1000),
      device: DEVICE_ID,
    };
    for (const field of ["vod_name", "pic", "episode_title"]) {
      if (payload[field] != null) rec[field] = String(payload[field]);
    }
    all[key] = rec;
    const records = sortProgressNewestFirst(Object.values(all)).slice(0, 100);
    const trimmed = {};
    records.forEach((r) => {
      trimmed[localProgressKey(r.vod_id, r.episode)] = r;
    });
    localStorage.setItem(PROGRESS_STORE_KEY, JSON.stringify(trimmed));
  } catch (_) { /* ignore */ }
}

function mergeProgressRecords(serverItems) {
  const merged = {};
  const add = (r) => {
    if (!r || !r.vod_id || !r.episode) return;
    const key = localProgressKey(r.vod_id, r.episode);
    const cur = merged[key];
    if (!cur || (r.updated || 0) > (cur.updated || 0)) merged[key] = r;
  };
  (serverItems || []).forEach(add);
  (cloudProgress || []).forEach(add);
  Object.values(loadLocalProgress()).forEach(add);
  return sortProgressNewestFirst(Object.values(merged));
}

/* ------------------------------------------------------------------ */
/* Level system: rises from watch time, finished episodes, and titles  */
/* ------------------------------------------------------------------ */
const LEVEL_KEY = "moviecine-last-level";
const LEVEL_RANKS = [
  [1, "Penonton Baru"],
  [3, "Penonton Santai"],
  [5, "Penggemar Film"],
  [8, "Pecinta Anime"],
  [12, "Marathoner"],
  [16, "Master MovieCine"],
];

function levelInfoFromXp(xp) {
  let level = 1;
  let need = 100;
  let floor = 0;
  while (xp >= floor + need && level < 99) {
    floor += need;
    level += 1;
    need = 100 + (level - 1) * 50;
  }
  return {
    level,
    xp,
    current: xp - floor,
    need,
    pct: need > 0 ? Math.min(100, ((xp - floor) / need) * 100) : 100,
  };
}

function levelRank(level) {
  let name = LEVEL_RANKS[0][1];
  LEVEL_RANKS.forEach(([min, label]) => {
    if (level >= min) name = label;
  });
  return name;
}

function watchStats(records) {
  const titles = new Set();
  let seconds = 0;
  let completed = 0;
  let episodes = 0;
  (records || []).forEach((r) => {
    if (!r || !r.vod_id) return;
    episodes += 1;
    titles.add(String(r.vod_id));
    const dur = Number(r.duration) || 0;
    let pos = Number(r.position) || 0;
    if (dur > 0) pos = Math.min(pos, dur);
    seconds += Math.max(0, Math.min(pos, 4 * 3600));
    if (r.completed) completed += 1;
  });
  const minutes = seconds / 60;
  const xp = Math.round(minutes * 2 + completed * 30 + titles.size * 20);
  return { xp, minutes, completed, episodes, titles: titles.size };
}

function currentLevelInfo() {
  const stats = watchStats(mergeProgressRecords([]));
  const info = levelInfoFromXp(stats.xp);
  return Object.assign(info, stats, {
    rank: levelRank(info.level),
    hours: Math.round((stats.minutes / 60) * 10) / 10,
  });
}

function checkLevelUp(announce = true) {
  const info = currentLevelInfo();
  let prev = 0;
  try {
    prev = Number(localStorage.getItem(LEVEL_KEY) || 0) || 0;
  } catch (_) { /* ignore */ }
  try {
    localStorage.setItem(LEVEL_KEY, String(info.level));
  } catch (_) { /* ignore */ }
  if (announce && prev > 0 && info.level > prev) {
    toast(`Naik ke Level ${info.level}! ${info.rank}`);
  }
  return info;
}

function levelCardHtml() {
  const info = currentLevelInfo();
  const pct = Math.max(0, Math.min(100, info.pct || 0));
  return `
    <div class="level-card">
      <div class="level-top">
        <span class="level-badge">Lv ${info.level}</span>
        <div class="level-title">
          <strong>${esc(info.rank)}</strong>
          <span>${info.xp} XP • ${info.titles} judul • ${info.episodes} episode</span>
        </div>
      </div>
      <div class="level-bar"><i style="width:${pct.toFixed(1)}%"></i></div>
      <div class="level-foot">
        <span>${info.current} / ${info.need} XP ke Level ${info.level + 1}</span>
        <span>${info.hours} jam nonton</span>
      </div>
      <p class="level-note">Tonton lebih banyak film atau anime untuk naik level. XP bertambah dari waktu menonton, episode selesai, dan judul baru.</p>
    </div>
  `;
}

function upsertCloudProgress(record) {
  if (!record || !record.vod_id || !record.episode) return;
  const key = localProgressKey(record.vod_id, record.episode);
  const idx = cloudProgress.findIndex((r) => localProgressKey(r.vod_id, r.episode) === key);
  if (idx >= 0) {
    if ((record.updated || 0) >= (cloudProgress[idx].updated || 0)) cloudProgress[idx] = record;
  } else {
    cloudProgress.push(record);
  }
  cloudProgress = sortProgressNewestFirst(cloudProgress);
  if (cloudProgress.length > 200) cloudProgress.length = 200;
  cacheCloudToLocal([record]);
}

function cacheCloudToLocal(items) {
  try {
    const local = loadLocalProgress();
    (items || []).forEach((r) => {
      if (!r || !r.vod_id || !r.episode) return;
      const key = localProgressKey(r.vod_id, r.episode);
      const cur = local[key];
      const loggedIn = Boolean(auth && auth.token);
      if (cur && cur.device && cur.device !== CLOUD_RECORD_DEVICE && !loggedIn) {
        /* Guest data stays on this device. */
        return;
      }
      if (!cur || progressTime(r) >= progressTime(cur)) {
        local[key] = {
          ...r,
          device: loggedIn ? DEVICE_ID : CLOUD_RECORD_DEVICE,
        };
      }
    });
    const ordered = sortProgressNewestFirst(Object.values(local)).slice(0, 100);
    const trimmed = {};
    ordered.forEach((r) => { trimmed[localProgressKey(r.vod_id, r.episode)] = r; });
    localStorage.setItem(PROGRESS_STORE_KEY, JSON.stringify(trimmed));
  } catch (_) { /* ignore */ }
}

function applyRecordToState(record) {
  if (!record) return;
  if (state.current && String(record.vod_id) === String(state.current.detail.id) &&
      Number(record.episode) === Number(state.current.ep.episode)) {
    state.current.ep.progress = record;
  }
  if (state.detail && String(state.detail.id) === String(record.vod_id)) {
    const ep = state.detail.episodes.find((e) => e.episode === Number(record.episode));
    if (ep) ep.progress = record;
  }
}

function postProgress(payload) {
  if (!payload || (!payload.position && !payload.completed)) return;
  state.lastPayload = payload;
  saveLocalProgress(payload);
  checkLevelUp();
  const useCloud = Boolean(auth && auth.token);
  const url = useCloud ? cloudUrl("/api/progress") : "/api/progress";
  const headers = useCloud
    ? authHeaders({ "Content-Type": "application/json" })
    : { "Content-Type": "application/json" };
  if (useCloud) {
    const local = loadLocalProgress();
    const rec = local[localProgressKey(payload.vod_id, payload.episode)];
    if (rec) upsertCloudProgress(rec);
  }
  fetch(url, {
    method: "POST",
    headers,
    body: JSON.stringify(payload),
    keepalive: true,
  })
    .then((res) => {
      if (useCloud && res.status === 401) {
        saveAuth(null);
        cloudProgress = [];
        refreshProfileIfOpen();
        return null;
      }
      return res.ok ? res.json() : null;
    })
    .then((record) => {
      if (!record) return;
      applyRecordToState(record);
      if (useCloud) upsertCloudProgress(record);
      checkLevelUp();
    })
    .catch(() => {});
}

function saveCurrentProgress(completed = false) {
  if (!state.current) return;
  postProgress(buildProgressPayload(completed));
}

/* ------------------------------------------------------------------ */
/* Player                                                              */
/* ------------------------------------------------------------------ */
function togglePlayerFullscreen(force) {
  const on = typeof force === "boolean" ? force : !document.body.classList.contains("player-fs");
  document.body.classList.toggle("player-fs", on);
  const btn = document.getElementById("player-fs-btn");
  if (btn) btn.textContent = on ? "⛶ Keluar Layar Penuh" : "⛶ Layar Penuh";
  try {
    const native = window.MovieCineApp;
    if (native && typeof native.setLandscape === "function") {
      native.setLandscape(on);
    } else if (on) {
      if (screen.orientation && screen.orientation.lock) {
        const p = screen.orientation.lock("landscape");
        if (p && p.catch) p.catch(() => {});
      }
    } else if (screen.orientation && screen.orientation.unlock) {
      screen.orientation.unlock();
    }
  } catch (_) { /* ignore */ }
  if (state.current && typeof state.current.updateSubtitle === "function") {
    state.current.updateSubtitle();
  }
}

function closePlayer() {
  document.body.classList.remove("player-open");
  if (document.body.classList.contains("player-fs")) {
    try {
      const native = window.MovieCineApp;
      if (native && typeof native.setLandscape === "function") native.setLandscape(false);
      else if (screen.orientation && screen.orientation.unlock) screen.orientation.unlock();
    } catch (_) { /* ignore */ }
  }
  document.body.classList.remove("player-fs");
  if (state.current) {
    const payload = buildProgressPayload(false);
    if (payload && payload.position > 1) postProgress(payload);
    try {
      state.current.video.pause();
    } catch (_) { /* ignore */ }
    try {
      state.current.video.removeAttribute("src");
      state.current.video.load();
    } catch (_) { /* ignore */ }
  }
  if (state.current && typeof state.current.cleanup === "function") {
    try { state.current.cleanup(); } catch (_) { /* ignore */ }
  }
  if (state.hls) {
    try { state.hls.destroy(); } catch (_) { /* ignore */ }
    state.hls = null;
  }
  state.current = null;
}

const subtitleCueCache = {};
const subtitleRequestCache = {};
const SUB_DELAY_KEY = "moviecine-sub-delay";

function readSubDelayStore() {
  try {
    const all = JSON.parse(localStorage.getItem(SUB_DELAY_KEY) || "{}") || {};
    return all && typeof all === "object" ? all : {};
  } catch (_) {
    return {};
  }
}

function readSubDelayEntry(vodId, episode) {
  const raw = readSubDelayStore()[`${vodId}:${episode}`];
  if (raw && typeof raw === "object") {
    const value = Number(raw.v);
    return { value: isFinite(value) ? value : 0, manual: false };
  }
  if (raw !== undefined && raw !== null && raw !== "") {
    const value = Number(raw);
    if (isFinite(value)) return { value, manual: true };
  }
  return { value: 0, manual: false };
}

function loadSubDelay(vodId, episode) {
  return readSubDelayEntry(vodId, episode).value;
}

function saveSubDelay(vodId, episode, value, auto = false) {
  try {
    const all = readSubDelayStore();
    const key = `${vodId}:${episode}`;
    if (Math.abs(value) < 0.05) delete all[key];
    else all[key] = auto ? { v: Math.round(value * 10) / 10, auto: true } : value;
    localStorage.setItem(SUB_DELAY_KEY, JSON.stringify(all));
  } catch (_) { /* ignore */ }
}

function formatSubDelay(value) {
  const v = Number(value) || 0;
  return `Sub ${v > 0 ? "+" : ""}${v.toFixed(1)}s`;
}

function adjustSubtitleDelay(delta) {
  const cur = state.current;
  if (!cur || !cur.ep || !cur.ep.subtitle) return;
  const next = Math.max(-60, Math.min(60, Math.round(((cur.subDelay || 0) + delta) * 2) / 2));
  if (next === (cur.subDelay || 0)) return;
  cur.subDelay = next;
  cur.subManual = true;
  if (typeof cur.stopAutoSubtitleSync === "function") cur.stopAutoSubtitleSync();
  saveSubDelay(cur.detail.id, cur.ep.episode, next, false);
  const label = document.getElementById("sub-delay-label");
  if (label) label.textContent = formatSubDelay(next);
  if (typeof cur.applySubtitleDelay === "function") cur.applySubtitleDelay();
  if (next === 0) toast("Subtitle kembali normal");
  else toast(`Subtitle digeser ${next > 0 ? "+" : ""}${next.toFixed(1)} detik`);
}

function cueActiveAt(cues, time) {
  let lo = 0;
  let hi = cues.length - 1;
  let idx = -1;
  while (lo <= hi) {
    const mid = (lo + hi) >> 1;
    if (cues[mid].start <= time) {
      idx = mid;
      lo = mid + 1;
    } else {
      hi = mid - 1;
    }
  }
  for (let i = idx; i >= 0 && idx - i < 6; i--) {
    if (time < cues[i].end && time >= cues[i].start) return true;
  }
  return false;
}

function computeAutoSubtitleDelay(cues, samples, maxShift = 12) {
  if (!cues || !cues.length || !samples || samples.length < 250) return null;
  let minT = Infinity;
  let maxT = -Infinity;
  for (const s of samples) {
    if (s.t < minT) minT = s.t;
    if (s.t > maxT) maxT = s.t;
  }
  if (maxT - minT < 35) return null;
  let covered = 0;
  for (const s of samples) if (cueActiveAt(cues, s.t)) covered += 1;
  const coverage = covered / samples.length;
  if (coverage < 0.2 || coverage > 0.94) return null;
  const xs = new Array(samples.length);
  let mean = 0;
  for (let i = 0; i < samples.length; i++) {
    const x = Math.log(Math.max(samples[i].e, 1e-5));
    xs[i] = x;
    mean += x;
  }
  mean /= samples.length;
  let norm = 0;
  for (let i = 0; i < xs.length; i++) {
    xs[i] -= mean;
    norm += xs[i] * xs[i];
  }
  norm = Math.sqrt(norm);
  if (!(norm > 1e-6)) return null;
  const scoreFor = (delay) => {
    const act = new Array(samples.length);
    let sumA = 0;
    for (let i = 0; i < samples.length; i++) {
      const a = cueActiveAt(cues, samples[i].t - delay) ? 1 : 0;
      act[i] = a;
      sumA += a;
    }
    const ma = sumA / act.length;
    let na = 0;
    let dot = 0;
    for (let i = 0; i < act.length; i++) {
      const a = act[i] - ma;
      na += a * a;
      dot += xs[i] * a;
    }
    if (na < 1e-9) return null;
    return dot / (norm * Math.sqrt(na));
  };
  const zeroScore = scoreFor(0);
  if (zeroScore === null) return null;
  let bestDelay = 0;
  let bestScore = -Infinity;
  const maxSteps = Math.round(maxShift * 10);
  for (let k = -maxSteps; k <= maxSteps; k++) {
    const d = k / 10;
    const s = scoreFor(d);
    if (s !== null && s > bestScore) {
      bestScore = s;
      bestDelay = d;
    }
  }
  if (bestScore < 0.2) return null;
  if (Math.abs(bestDelay) < 0.15) return 0;
  if (bestScore - zeroScore < 0.02) return null;
  return Math.round(bestDelay * 10) / 10;
}

function buildShiftedVtt(cues, delay) {
  const fmt = (t) => {
    const ms = Math.max(0, Math.round(t * 1000));
    const h = Math.floor(ms / 3600000);
    const m = Math.floor((ms % 3600000) / 60000);
    const s = Math.floor((ms % 60000) / 1000);
    const r = ms % 1000;
    return `${String(h).padStart(2, "0")}:${String(m).padStart(2, "0")}:${String(s).padStart(2, "0")}.${String(r).padStart(3, "0")}`;
  };
  const blocks = cues.map((cue, i) => {
    const start = Math.max(0, cue.start + delay);
    const end = Math.max(start + 0.05, cue.end + delay);
    return `${i + 1}\n${fmt(start)} --> ${fmt(end)}\n${cue.text}`;
  });
  return "WEBVTT\n\n" + blocks.join("\n\n") + "\n";
}

function parseVttTimestamp(value) {
  const m = String(value || "").trim().match(/^(?:(\d+):)?(\d{1,2}):(\d{1,2})(?:[.,](\d{1,3}))?$/);
  if (!m) return NaN;
  const hours = m[1] ? Number(m[1]) : 0;
  const ms = Number((m[4] || "0").padEnd(3, "0"));
  return hours * 3600 + Number(m[2]) * 60 + Number(m[3]) + ms / 1000;
}

function parseVttCues(text) {
  const cues = [];
  const blocks = String(text || "").replace(/\r\n?/g, "\n").split(/\n{2,}/);
  for (const block of blocks) {
    const lines = block.split("\n").map((line) => line.trim()).filter(Boolean);
    if (!lines.length || lines[0].startsWith("WEBVTT")) continue;
    let idx = 0;
    if (!lines[0].includes("-->") && lines[1] && lines[1].includes("-->")) idx = 1;
    const timing = lines[idx];
    if (!timing || !timing.includes("-->")) continue;
    const parts = timing.split("-->");
    const endToken = (parts[1] || "").trim().split(/\s+/)[0];
    const start = parseVttTimestamp(parts[0]);
    const end = parseVttTimestamp(endToken);
    const body = lines.slice(idx + 1).join("\n").replace(/<[^>]+>/g, "").replace(/\{[^}]+\}/g, "").trim();
    if (!body || !isFinite(start) || !isFinite(end)) continue;
    cues.push({ start, end, text: body });
  }
  cues.sort((a, b) => a.start - b.start);
  return cues;
}

function findActiveCue(cues, time) {
  let lo = 0;
  let hi = cues.length - 1;
  let idx = -1;
  while (lo <= hi) {
    const mid = (lo + hi) >> 1;
    if (cues[mid].start <= time) {
      idx = mid;
      lo = mid + 1;
    } else {
      hi = mid - 1;
    }
  }
  for (let i = idx; i >= 0 && idx - i < 4; i--) {
    if (time < cues[i].end) return cues[i].text;
  }
  return "";
}

function loadSubtitleCues(url) {
  if (subtitleCueCache[url]) return Promise.resolve(subtitleCueCache[url]);
  if (subtitleRequestCache[url]) return subtitleRequestCache[url];
  const run = (attempt) => {
    const sep = url.includes("?") ? "&" : "?";
    const target = attempt ? `${url}${sep}retry=${attempt}` : url;
    return fetch(target)
      .then((res) => {
        if (!res.ok) throw new Error("subtitle " + res.status);
        return res.text();
      })
      .then((text) => {
        const cues = parseVttCues(text);
        if (!cues.length) throw new Error("empty subtitle");
        return cues;
      })
      .catch((err) => {
        if (attempt < 2) {
          return new Promise((resolve) => setTimeout(resolve, 500 * (attempt + 1))).then(() => run(attempt + 1));
        }
        throw err;
      });
  };
  subtitleRequestCache[url] = run(0)
    .then((cues) => {
      subtitleCueCache[url] = cues;
      return cues;
    })
    .then((cues) => {
      delete subtitleRequestCache[url];
      return cues;
    }, (err) => {
      delete subtitleRequestCache[url];
      throw err;
    });
  return subtitleRequestCache[url];
}

function setSubtitleMode(enabled) {
  const cur = state.current;
  if (!cur) return;
  cur.subEnabled = enabled;
  const overlay = document.getElementById("sub-overlay");
  if (overlay) {
    overlay.classList.toggle("hidden-sub", !enabled);
    if (!enabled) overlay.textContent = "";
  }
  if (typeof cur.updateSubtitle === "function") cur.updateSubtitle();
  const btn = document.getElementById("sub-toggle");
  if (btn) {
    btn.classList.toggle("active", enabled);
    btn.textContent = enabled ? "Sub Indo: Aktif" : "Sub Indo: Mati";
  }
}

function toggleSubtitle() {
  if (!state.current) return;
  if (!state.current.ep.subtitle) return;
  setSubtitleMode(!state.current.subEnabled);
  toast(state.current.subEnabled ? "Subtitle Indonesia aktif" : "Subtitle Indonesia dimatikan");
}

function openPlayer(detail, ep) {
  closePlayer();
  state.detail = detail;
  const idx = detail.episodes.findIndex((e) => e.episode === ep.episode);
  const nextEp = idx >= 0 && idx + 1 < detail.episodes.length ? detail.episodes[idx + 1] : null;
  const progKey = localProgressKey(detail.id, ep.episode);
  const localRec = loadLocalProgress()[progKey] || null;
  let saved = localRec && (!localRec.device || localRec.device === DEVICE_ID) ? localRec : null;
  if (auth && auth.token) {
    /* Logged in: web and app share the same account data. Use the newest
       record so resume position, history, and level match everywhere. */
    const candidates = [
      localRec && (!localRec.device || localRec.device === DEVICE_ID) ? localRec : null,
      cloudProgress.find((r) => localProgressKey(r.vod_id, r.episode) === progKey) || null,
      ep.progress || null,
    ].filter(Boolean);
    candidates.sort((a, b) => progressTime(b) - progressTime(a));
    if (candidates.length) saved = candidates[0];
  }
  const resumeAt =
    saved && !saved.completed && saved.position > 5 ? Number(saved.position) || 0 : 0;
  const totalDuration = ep.duration_seconds || (saved && saved.duration) || 0;
  const initialPct = totalDuration > 0 ? Math.min(100, (resumeAt / totalDuration) * 100) : 0;
  const epTitle = ep.title && String(ep.title) !== String(ep.episode) ? ` • ${esc(ep.title)}` : "";
  const subDelayEntry = ep.subtitle ? readSubDelayEntry(detail.id, ep.episode) : { value: 0, manual: false };
  const initialSubDelay = subDelayEntry.value;

  document.body.classList.add("player-open");
  window.scrollTo(0, 0);
  app.innerHTML = `
    <section class="player-view">
      <div class="player-ambient" style="${cssBg(detail.pic)}"></div>
      <div class="player-content">
        <div class="player-top">
          <button class="ghost-btn player-back" type="button" data-action="back-detail">← Kembali</button>
          <div class="player-heading">
            ${detail.pic ? `<img class="player-thumb" src="${esc(detail.pic)}" alt="" onerror="this.style.display='none'">` : ""}
            <div class="player-title">
              <strong>${esc(detail.name)}</strong>
              <span>Episode ${ep.episode}${epTitle}${ep.duration ? " • " + esc(ep.duration) : ""}</span>
            </div>
          </div>
          <div class="player-tools">
            <button class="chip-btn theme-cycle-btn" type="button" data-action="theme-cycle" title="Ganti tema warna">🎨 Tema</button>
            <button class="chip-btn" id="player-fs-btn" type="button" data-action="player-fullscreen" title="Layar penuh">⛶ Layar Penuh</button>
            <button class="chip-btn" type="button" data-action="scroll-comments" title="Komentar episode">💬 Komentar</button>
            ${ep.subtitle ? `<button class="chip-btn active" id="sub-toggle" type="button" data-action="toggle-sub">Sub Indo: Aktif</button>` : ""}
            ${ep.subtitle ? `<span class="sub-delay-group" title="Geser waktu subtitle (tombol [ dan ])">
              <button class="chip-btn sub-delay-btn" type="button" data-action="sub-delay-back" aria-label="Subtitle lebih awal">−0.5s</button>
              <span class="sub-delay-label" id="sub-delay-label">${esc(formatSubDelay(initialSubDelay))}</span>
              <button class="chip-btn sub-delay-btn" type="button" data-action="sub-delay-fwd" aria-label="Subtitle lebih lambat">+0.5s</button>
            </span>` : ""}
            ${nextEp ? `<button class="chip-btn next-chip" type="button" data-action="next-ep">Episode Berikutnya →</button>` : ""}
          </div>
        </div>

        <div class="video-shell">
          <button class="fs-exit-btn" id="fs-exit-btn" type="button" data-action="player-fullscreen" aria-label="Keluar layar penuh">✕ Keluar Layar Penuh</button>
          <div class="video-frame">
            <div class="video-badges">
              <span class="on-air-badge"><i></i> Sedang Diputar</span>
              ${ep.subtitle ? `<span class="quality-badge">SUB INDO</span>` : ""}
            </div>
            <video id="video" controls playsinline preload="metadata">
              ${ep.subtitle ? `<track kind="subtitles" src="${esc(ep.subtitle)}" srclang="id" label="Bahasa Indonesia">` : ""}
            </video>
            ${ep.subtitle ? `<div id="sub-overlay" class="sub-overlay" aria-live="off"></div>` : ""}
            <div id="video-status" class="video-status">
              <span class="spinner"></span>
              <span id="video-status-text">Memuat stream...</span>
            </div>
          </div>
        </div>

        <div class="player-dock">
          <div class="dock-main">
            <div class="dock-head">
              <div>
                <span class="eyebrow">Episode ${ep.episode}</span>
                <h2>${esc(detail.name)}${epTitle ? ` <span>${epTitle}</span>` : ""}</h2>
              </div>
              <div class="dock-status"><span class="save-dot"></span> Progres tersimpan otomatis</div>
            </div>
            <div class="watch-bar">
              <div class="watch-track"><i id="watch-fill" style="width:${initialPct.toFixed(1)}%"></i></div>
              <span id="watch-time">${fmtTime(resumeAt)} / ${fmtTime(totalDuration)}</span>
            </div>
            <p class="dock-note">${ep.subtitle ? "Subtitle Bahasa Indonesia aktif. " : "Subtitle Indonesia belum tersedia untuk episode ini. "}Gunakan tombol 🎨 Tema untuk mengganti warna aplikasi saat menonton.</p>
          </div>
          ${nextEp ? `
            <button class="next-card" type="button" data-action="next-ep">
              <span class="next-label">Berikutnya</span>
              <strong>Episode ${nextEp.episode}${nextEp.title && String(nextEp.title) !== String(nextEp.episode) ? " • " + esc(nextEp.title) : ""}</strong>
              <span>${esc(nextEp.duration || "")}</span>
              <span class="next-play">▶ Putar</span>
            </button>
          ` : ""}
        </div>

        <section class="comments-section" id="comments-section" data-comments-vod-id="${esc(detail.id)}" data-comments-episode="${esc(ep.episode)}">
          <div class="comments-head">
            <h3>💬 Komentar Episode ${esc(ep.episode)}</h3>
            <span class="comments-count" id="comments-count">Memuat...</span>
          </div>
          <div class="comments-list" id="comments-list"></div>
          <div class="comments-guest" id="comments-guest" ${auth && auth.token ? "hidden" : ""}>
            <span>Masuk dulu untuk menulis komentar di episode ini.</span>
            <button type="button" id="comments-login-btn">Buka Profil</button>
          </div>
          <form class="comments-form" id="comment-form" autocomplete="off" ${auth && auth.token ? "" : "hidden"}>
            <input id="comment-input" type="text" maxlength="500" placeholder="Tulis komentar untuk episode ini..." aria-label="Komentar episode">
            <button type="submit" id="comment-send">Kirim</button>
          </form>
        </section>
      </div>
    </section>
  `;

  const video = document.getElementById("video");
  video.muted = false;
  video.volume = 1;
  const status = document.getElementById("video-status");
  const statusText = document.getElementById("video-status-text");
  const watchFill = document.getElementById("watch-fill");
  const watchTime = document.getElementById("watch-time");
  state.current = {
    detail,
    ep,
    video,
    hls: null,
    resumeAt,
    subEnabled: Boolean(ep.subtitle),
    subDelay: initialSubDelay,
    subManual: subDelayEntry.manual,
    lastSavedAt: 0,
    lastTime: 0,
  };

  const trackEl = video.querySelector("track");
  const subOverlay = document.getElementById("sub-overlay");
  const dropSubtitle = () => {
    ep.subtitle = null;
    if (!state.current || state.current.video !== video) return;
    state.current.subEnabled = false;
    const subBtn = document.getElementById("sub-toggle");
    if (subBtn) subBtn.remove();
    document.querySelectorAll(".quality-badge").forEach((badge) => {
      if (badge.textContent.trim() === "SUB INDO") badge.remove();
    });
    if (subOverlay) subOverlay.remove();
    if (trackEl) trackEl.remove();
    const note = document.querySelector(".dock-note");
    if (note) note.textContent = "Subtitle Indonesia belum tersedia untuk episode ini. Gunakan tombol 🎨 Tema untuk mengganti warna aplikasi saat menonton.";
    toast("Subtitle Indonesia belum tersedia untuk episode ini");
  };

  let subCues = null;
  const updateSubOverlay = () => {
    if (!state.current || state.current.video !== video || !subOverlay) return;
    if (!state.current.subEnabled || !subCues || !subCues.length) {
      if (subOverlay.textContent) subOverlay.textContent = "";
      return;
    }
    const delay = state.current.subDelay || 0;
    const text = findActiveCue(subCues, (video.currentTime || 0) - delay);
    if (subOverlay.textContent !== text) subOverlay.textContent = text;
  };
  let trackBlobUrl = null;
  const applyTrackDelay = () => {
    if (!trackEl) return;
    const src = ep.subtitle;
    if (!src) return;
    const delay = state.current ? state.current.subDelay || 0 : 0;
    if (Math.abs(delay) < 0.001) {
      if (trackEl.getAttribute("src") !== src) {
        trackEl.setAttribute("src", src);
      }
      if (trackBlobUrl) {
        URL.revokeObjectURL(trackBlobUrl);
        trackBlobUrl = null;
      }
      return;
    }
    if (!subCues || !subCues.length) return;
    const blob = new Blob([buildShiftedVtt(subCues, delay)], { type: "text/vtt" });
    if (trackBlobUrl) URL.revokeObjectURL(trackBlobUrl);
    trackBlobUrl = URL.createObjectURL(blob);
    trackEl.setAttribute("src", trackBlobUrl);
    if (trackEl.track) trackEl.track.mode = "disabled";
  };
  const loadSubs = () => {
    if (!ep.subtitle || subCues) return;
    const src = ep.subtitle;
    loadSubtitleCues(src)
      .then((cues) => {
        if (!state.current || state.current.video !== video) return;
        subCues = cues;
        applyTrackDelay();
        updateSubOverlay();
        startAutoSubtitleSync();
      })
      .catch(() => {
        if (!state.current || state.current.video !== video) return;
        dropSubtitle();
      });
  };

  if (trackEl) {
    trackEl.addEventListener("error", () => {
      if (trackEl.track) trackEl.track.mode = "disabled";
    });
  }
  const fullscreenHandler = () => {
    if (!state.current || state.current.video !== video) return;
    const fsEl = document.fullscreenElement || document.webkitFullscreenElement;
    const nativeFs = fsEl === video || Boolean(video.webkitDisplayingFullscreen);
    if (trackEl && trackEl.track) {
      trackEl.track.mode = nativeFs && state.current.subEnabled ? "showing" : "disabled";
    }
    if (subOverlay) subOverlay.style.visibility = nativeFs ? "hidden" : "";
  };
  state.current.updateSubtitle = updateSubOverlay;
  state.current.applySubtitleDelay = () => {
    applyTrackDelay();
    updateSubOverlay();
  };
  document.addEventListener("fullscreenchange", fullscreenHandler);
  document.addEventListener("webkitfullscreenchange", fullscreenHandler);
  video.addEventListener("webkitbeginfullscreen", fullscreenHandler);
  video.addEventListener("webkitendfullscreen", fullscreenHandler);

  let subRaf = 0;
  const subtitleTick = () => {
    if (!state.current || state.current.video !== video) {
      subRaf = 0;
      return;
    }
    updateSubOverlay();
    if (!video.paused && !document.hidden) {
      subRaf = requestAnimationFrame(subtitleTick);
    } else {
      subRaf = 0;
    }
  };
  const kickSubtitleTick = () => {
    if (!state.current || state.current.video !== video) return;
    if (!subRaf) subRaf = requestAnimationFrame(subtitleTick);
  };
  video.addEventListener("play", kickSubtitleTick);
  video.addEventListener("playing", kickSubtitleTick);
  video.addEventListener("seeked", updateSubOverlay);
  video.addEventListener("timeupdate", updateSubOverlay);
  video.addEventListener("loadedmetadata", updateSubOverlay);
  video.addEventListener("pause", updateSubOverlay);
  video.addEventListener("ended", updateSubOverlay);
  document.addEventListener("visibilitychange", kickSubtitleTick);
  const autoSync = {
    ctx: null,
    source: null,
    analyser: null,
    buf: null,
    timer: 0,
    samples: [],
    stopped: false,
    lastT: -1,
    lastCheck: 0,
    candidate: null,
  };
  const resumeAutoSyncAudio = () => {
    if (autoSync.ctx && autoSync.ctx.state === "suspended") {
      autoSync.ctx.resume().catch(() => {});
    }
  };
  const stopAutoSubtitleSync = () => {
    autoSync.stopped = true;
    if (autoSync.timer) {
      clearInterval(autoSync.timer);
      autoSync.timer = 0;
    }
  };
  const ensureAutoSyncAudio = () => {
    if (autoSync.ctx) return true;
    try {
      const AC = window.AudioContext || window.webkitAudioContext;
      if (!AC) return false;
      const ctx = new AC();
      const source = ctx.createMediaElementSource(video);
      const analyser = ctx.createAnalyser();
      analyser.fftSize = 1024;
      analyser.smoothingTimeConstant = 0;
      source.connect(analyser);
      analyser.connect(ctx.destination);
      autoSync.ctx = ctx;
      autoSync.source = source;
      autoSync.analyser = analyser;
      autoSync.buf = new Float32Array(analyser.fftSize);
      if (ctx.state === "suspended") ctx.resume().catch(() => {});
      return true;
    } catch (_) {
      return false;
    }
  };
  const finishAutoSync = (delay) => {
    const cur = state.current;
    if (!cur || cur.video !== video || cur.subManual) return;
    stopAutoSubtitleSync();
    cur.subDelay = delay;
    saveSubDelay(cur.detail.id, cur.ep.episode, delay, true);
    const label = document.getElementById("sub-delay-label");
    if (label) label.textContent = formatSubDelay(delay);
    if (typeof cur.applySubtitleDelay === "function") cur.applySubtitleDelay();
    toast(delay === 0 ? "Subtitle sudah sinkron" : `Subtitle disinkronkan otomatis (${delay > 0 ? "+" : ""}${delay.toFixed(1)}s)`);
  };
  const startAutoSubtitleSync = () => {
    if (autoSync.stopped || autoSync.timer || !subCues || !subCues.length) return;
    if (!state.current || state.current.subManual) return;
    if (!ensureAutoSyncAudio()) return;
    autoSync.timer = setInterval(() => {
      if (autoSync.stopped || !state.current || state.current.video !== video) return;
      if (video.paused || video.ended || video.readyState < 2) return;
      try {
        autoSync.analyser.getFloatTimeDomainData(autoSync.buf);
        let sum = 0;
        for (let i = 0; i < autoSync.buf.length; i++) sum += autoSync.buf[i] * autoSync.buf[i];
        const rms = Math.sqrt(sum / autoSync.buf.length);
        const t = video.currentTime;
        if (!isFinite(t) || t < 0.5) return;
        if (Math.abs(t - autoSync.lastT) < 0.03) return;
        autoSync.lastT = t;
        autoSync.samples.push({ t, e: rms });
        if (autoSync.samples.length > 1800) autoSync.samples.shift();
        if (autoSync.samples.length < 250) return;
        const now = Date.now();
        if (now - autoSync.lastCheck < 3000) return;
        autoSync.lastCheck = now;
        let minT = Infinity;
        let maxT = -Infinity;
        for (const s of autoSync.samples) {
          if (s.t < minT) minT = s.t;
          if (s.t > maxT) maxT = s.t;
        }
        const span = maxT - minT;
        const delay = computeAutoSubtitleDelay(subCues, autoSync.samples);
        if (delay === null) {
          autoSync.candidate = null;
          return;
        }
        const prev = autoSync.candidate;
        if (prev && Math.abs(delay - prev.delay) <= 0.3) {
          const age = span - prev.span;
          if (age >= 6) {
            finishAutoSync(delay);
            return;
          }
          if (age > 24) autoSync.candidate = { delay, span };
        } else {
          autoSync.candidate = { delay, span };
        }
      } catch (_) { /* ignore */ }
    }, 100);
  };
  state.current.stopAutoSubtitleSync = stopAutoSubtitleSync;
  video.addEventListener("play", resumeAutoSyncAudio);
  document.addEventListener("pointerdown", resumeAutoSyncAudio);
  document.addEventListener("keydown", resumeAutoSyncAudio);
  state.current.cleanup = () => {
    stopAutoSubtitleSync();
    document.removeEventListener("fullscreenchange", fullscreenHandler);
    document.removeEventListener("webkitfullscreenchange", fullscreenHandler);
    document.removeEventListener("visibilitychange", kickSubtitleTick);
    video.removeEventListener("play", resumeAutoSyncAudio);
    document.removeEventListener("pointerdown", resumeAutoSyncAudio);
    document.removeEventListener("keydown", resumeAutoSyncAudio);
    if (subRaf) cancelAnimationFrame(subRaf);
    subRaf = 0;
    if (trackBlobUrl) {
      URL.revokeObjectURL(trackBlobUrl);
      trackBlobUrl = null;
    }
    try { if (autoSync.source) autoSync.source.disconnect(); } catch (_) { /* ignore */ }
    try { if (autoSync.analyser) autoSync.analyser.disconnect(); } catch (_) { /* ignore */ }
    try { if (autoSync.ctx && autoSync.ctx.state !== "closed") autoSync.ctx.close(); } catch (_) { /* ignore */ }
  };

  loadSubs();
  loadEpisodeComments(detail.id, ep.episode);
  const commentFormEl = document.getElementById("comment-form");
  if (commentFormEl) commentFormEl.addEventListener("submit", submitEpisodeComment);

  const hideStatus = () => {
    status.classList.add("hidden");
  };
  const showStatus = (text) => {
    statusText.textContent = text;
    status.classList.remove("hidden");
  };
  const updateWatchUi = () => {
    if (!state.current || state.current.video !== video) return;
    const dur = isFinite(video.duration) && video.duration > 0 ? video.duration : totalDuration;
    const pct = dur > 0 ? Math.min(100, (video.currentTime / dur) * 100) : 0;
    if (watchFill) watchFill.style.width = pct.toFixed(2) + "%";
    if (watchTime) watchTime.textContent = `${fmtTime(video.currentTime)} / ${fmtTime(dur)}`;
  };

  const onReady = () => {
    if (!state.current || state.current.video !== video) return;
    if (resumeAt > 5) {
      try {
        video.currentTime = resumeAt;
        showStatus(`Melanjutkan dari ${fmtTime(resumeAt)}...`);
        setTimeout(hideStatus, 1800);
        toast(`Melanjutkan dari ${fmtTime(resumeAt)}`);
      } catch (_) { /* ignore */ }
    } else {
      hideStatus();
    }
    setSubtitleMode(Boolean(ep.subtitle));
    updateWatchUi();
    video.play().catch(() => {
      /* Autoplay may need a click on the video controls. */
      showStatus("Tekan tombol play untuk mulai");
    });
  };

  const startPlayback = () => {
    if (!state.current || state.current.video !== video) return;
    if (window.Hls && window.Hls.isSupported()) {
      const hls = new window.Hls({
        maxBufferLength: 30,
        backBufferLength: 30,
        startPosition: resumeAt > 5 ? resumeAt : -1,
      });
      state.hls = hls;
      state.current.hls = hls;
      hls.loadSource(ep.stream);
      hls.attachMedia(video);
      hls.on(window.Hls.Events.MANIFEST_PARSED, onReady);
      hls.on(window.Hls.Events.ERROR, (_, data) => {
        if (!data || !data.fatal) return;
        if (data.type === window.Hls.ErrorTypes.NETWORK_ERROR) {
          showStatus("Stream terputus, mencoba lagi...");
          try { hls.startLoad(); } catch (_) { /* ignore */ }
        } else {
          showStatus("Stream gagal dimuat. Coba lagi.");
          try { hls.destroy(); } catch (_) { /* ignore */ }
        }
      });
    } else if (video.canPlayType("application/vnd.apple.mpegurl")) {
      video.src = ep.stream;
      video.addEventListener("loadedmetadata", onReady, { once: true });
    } else {
      showStatus("Browser ini tidak mendukung pemutar HLS.");
    }
  };

  if (window.Hls) {
    startPlayback();
  } else if (video.canPlayType("application/vnd.apple.mpegurl")) {
    startPlayback();
  } else {
    showStatus("Memuat pemutar...");
    ensureHls()
      .then(startPlayback)
      .catch(() => showStatus("Gagal memuat pemutar HLS."));
  }

  video.addEventListener("timeupdate", () => {
    if (!state.current || state.current.video !== video) return;
    state.current.lastTime = video.currentTime;
    updateWatchUi();
    if (video.currentTime - state.current.lastSavedAt >= 5) {
      state.current.lastSavedAt = video.currentTime;
      saveCurrentProgress(false);
    }
  });
  video.addEventListener("pause", () => {
    if (state.current && state.current.video === video) {
      saveCurrentProgress(false);
      updateWatchUi();
    }
  });
  video.addEventListener("ended", () => {
    if (state.current && state.current.video === video) {
      saveCurrentProgress(true);
      updateWatchUi();
      toast("Episode selesai");
    }
  });
  video.addEventListener("error", () => {
    if (state.current && state.current.video === video) {
      showStatus("Terjadi kesalahan saat memutar video.");
    }
  });
}

/* ------------------------------------------------------------------ */
/* Views                                                               */
/* ------------------------------------------------------------------ */
function setView(_name) {
  /* Reserved for future hash routing. */
}

function cardHtml(item, index = 0) {
  const stagger = Math.min(index, 9);
  return `
    <button class="card" type="button" style="--i:${stagger}" data-detail="${esc(item.id)}">
      <div class="card-poster">
        ${item.pic ? `<img src="${esc(item.pic)}" alt="${esc(item.name)}" loading="lazy" decoding="async" onerror="this.style.display='none'">` : "🎬"}
        <span class="card-glass" aria-hidden="true"></span>
      </div>
      <div class="card-title">${esc(item.name)}</div>
      <div class="card-sub">${esc(item.year || "Film / Serial")}</div>
    </button>
  `;
}

function gridHtml(items) {
  if (!items || !items.length) {
    return `<div class="empty">Tidak ada hasil.</div>`;
  }
  return `<div class="grid">${items.map((item, i) => cardHtml(item, i)).join("")}</div>`;
}

function homeSectionHtml(sec) {
  const items = (sec && sec.items) || [];
  if (!items.length) return "";
  const preview = items.slice(0, 9);
  const rest = items.slice(9);
  return `
    <section class="section home-section" data-section="${esc(sec.id || "")}">
      <div class="section-head">
        <h2>${esc(sec.name || "Film")}</h2>
        <span class="hint">${items.length} judul</span>
      </div>
      <div class="grid">${preview.map((item, i) => cardHtml(item, i)).join("")}</div>
      ${rest.length ? `
        <div class="more-grid" hidden><div class="grid">${rest.map((item, i) => cardHtml(item, i)).join("")}</div></div>
        <div class="section-more-wrap"><button class="ghost-btn section-more" type="button" data-more-section>Lihat semua (${items.length})</button></div>
      ` : ""}
    </section>
  `;
}

function continueCardHtml(item) {
  const pct = progressPct(item);
  const remaining = Math.max(0, (Number(item.duration) || 0) - (Number(item.position) || 0));
  const epLabel = `Episode ${item.episode}${remaining > 0 ? " • sisa " + fmtTime(remaining) : ""}`;
  return `
    <button class="continue-card" type="button" data-resume-vod="${esc(item.vod_id)}" data-resume-ep="${esc(item.episode)}">
      <div class="continue-thumb">
        ${item.pic ? `<img src="${esc(item.pic)}" alt="${esc(item.vod_name || "")}" loading="lazy" onerror="this.style.display='none'">` : ""}
        <span class="play-badge">▶</span>
        <div class="mini-progress"><i style="width:${pct.toFixed(1)}%"></i></div>
      </div>
      <div class="continue-info">
        <strong>${esc(item.vod_name || "Video")}</strong>
        <span>${esc(epLabel)}</span>
      </div>
    </button>
  `;
}

function renderHome(home) {
  const featured = home.featured;
  const continueItems = (home.continue || []).filter(
    (item) => !item.completed && Number(item.position) > 5
  );
  const hot = home.hot || [];
  const channels = home.channels || [];

  const heroHtml = featured
    ? `
      <section class="hero">
        <div class="hero-bg" style="${cssBg(featured.pic)}"></div>
        <div class="hero-content">
          <span class="eyebrow">Sedang Populer</span>
          <h1>${esc(featured.name)}</h1>
          <div class="hero-meta">
            ${featured.year ? `<span>${esc(featured.year)}</span><span class="dot">•</span>` : ""}
            <span>Film & Serial</span><span class="dot">•</span><span>Subtitle Indonesia tersedia di episode tertentu</span>
          </div>
          <p>Nonton langsung di browser. Progres tontonan tersimpan otomatis, jadi kamu bisa lanjut dari posisi terakhir kapan saja.</p>
          <div class="btn-row">
            <button class="primary-btn" type="button" data-detail="${esc(featured.id)}">▶ Lihat & Tonton</button>
          </div>
        </div>
      </section>
    `
    : "";

  const continueHtml = continueItems.length
    ? `
      <section class="section" id="continue-section">
        <div class="section-head">
          <h2>Lanjutkan Menonton</h2>
          <span class="hint">${continueItems.length} judul</span>
        </div>
        <div class="continue-row">${continueItems.map(continueCardHtml).join("")}</div>
      </section>
    `
    : "";

  const channelsHtml = channels.length
    ? `
      <section class="section">
        <div class="section-head"><h2>Jelajahi Kategori</h2></div>
        <div class="chips">
          ${channels.map((ch) => `<button class="channel-chip" type="button" data-channel="${esc(ch.id)}" data-channel-name="${esc(ch.name)}">${esc(ch.name)}</button>`).join("")}
        </div>
      </section>
    `
    : "";

  const sectionsHtml = (state.sections || []).map(homeSectionHtml).join("");

  app.innerHTML = `
    ${heroHtml}
    ${continueHtml}
    <section class="section">
      <div class="section-head">
        <h2>Trending Sekarang</h2>
        <span class="hint">Cari judul lain lewat kolom pencarian di atas</span>
      </div>
      ${gridHtml(hot)}
    </section>
    ${channelsHtml}
    ${sectionsHtml}
    <div style="height:40px"></div>
  `;
}

async function showHome() {
  closePlayer();
  app.innerHTML = loadingHtml("Memuat katalog...");
  try {
    const [home, sectionRes] = await Promise.all([
      api("/api/home"),
      api("/api/sections").catch(() => ({ sections: [] })),
    ]);
    home.continue = mergeProgressRecords(home.continue);
    state.home = home;
    state.sections = sectionRes.sections || [];
    renderHome(home);
    setBottomActive("home");
  } catch (err) {
    app.innerHTML = errorHtml(err.message || String(err));
  }
}

function renderAnime() {
  const items = state.animeItems || [];
  const shown = Math.min(state.animeShown || 30, items.length);
  const visible = items.slice(0, shown);
  const rest = items.length - shown;
  closePlayer();
  app.innerHTML = `
    <section class="section anime-page" style="padding-top:28px">
      <div class="section-head">
        <h2>Anime</h2>
        <span class="hint">${items.length} judul anime pilihan</span>
      </div>
      ${visible.length ? `<div class="grid anime-grid">${visible.map((item, i) => cardHtml(item, i)).join("")}</div>` : `<div class="empty">Belum ada anime.</div>`}
      ${rest > 0 ? `<div class="section-more-wrap"><button class="ghost-btn section-more" type="button" data-anime-more>Muat lebih banyak (${rest})</button></div>` : ""}
    </section>
    <div style="height:40px"></div>
  `;
}

async function showAnime() {
  closePlayer();
  app.innerHTML = loadingHtml("Memuat anime...");
  window.scrollTo({ top: 0, behavior: "smooth" });
  try {
    const res = await api("/api/anime");
    state.animeItems = res.items || [];
    state.animeShown = 30;
    renderAnime();
    setBottomActive("anime");
  } catch (err) {
    app.innerHTML = errorHtml(err.message || String(err));
  }
}

function renderMovies() {
  const items = state.moviesItems || [];
  const shown = Math.min(state.moviesShown || 30, items.length);
  const visible = items.slice(0, shown);
  const rest = items.length - shown;
  closePlayer();
  app.innerHTML = `
    <section class="section movies-page" style="padding-top:28px">
      <div class="section-head">
        <h2>Film</h2>
        <span class="hint">${items.length} judul film pilihan</span>
      </div>
      ${visible.length ? `<div class="grid movies-grid">${visible.map((item, i) => cardHtml(item, i)).join("")}</div>` : `<div class="empty">Belum ada film.</div>`}
      ${rest > 0 ? `<div class="section-more-wrap"><button class="ghost-btn section-more" type="button" data-movies-more>Muat lebih banyak (${rest})</button></div>` : ""}
    </section>
    <div style="height:40px"></div>
  `;
}

async function showMovies() {
  closePlayer();
  app.innerHTML = loadingHtml("Memuat film...");
  window.scrollTo({ top: 0, behavior: "smooth" });
  try {
    const res = await api("/api/movies");
    state.moviesItems = res.items || [];
    state.moviesShown = 30;
    renderMovies();
    setBottomActive("movies");
  } catch (err) {
    app.innerHTML = errorHtml(err.message || String(err));
  }
}

async function doSearch(keyword) {
  const q = keyword.trim();
  if (!q) return;
  closePlayer();
  searchInput.value = q;
  app.innerHTML = loadingHtml(`Mencari "${q}"...`);
  try {
    const res = await api("/api/search?q=" + encodeURIComponent(q));
    const items = res.items || [];
    app.innerHTML = `
      <section class="section" style="padding-top:34px">
        <div class="section-head">
          <h2>Hasil untuk "${esc(q)}"</h2>
          <span class="hint">${items.length} judul</span>
        </div>
        ${gridHtml(items)}
      </section>
    `;
    setBottomActive("search");
  } catch (err) {
    app.innerHTML = errorHtml(err.message || String(err));
  }
}

async function openChannel(id, name) {
  closePlayer();
  app.innerHTML = loadingHtml(`Memuat ${name}...`);
  try {
    const res = await api("/api/channel?id=" + encodeURIComponent(id));
    app.innerHTML = `
      <section class="section" style="padding-top:34px">
        <div class="btn-row" style="margin-bottom:18px">
          <button class="ghost-btn" type="button" data-action="home">← Beranda</button>
        </div>
        <div class="section-head">
          <h2>${esc(name)}</h2>
          <span class="hint">${(res.items || []).length} judul</span>
        </div>
        ${gridHtml(res.items || [])}
      </section>
    `;
    setBottomActive("home");
  } catch (err) {
    app.innerHTML = errorHtml(err.message || String(err));
  }
}

function episodeStatus(progress) {
  if (!progress) return "Belum ditonton";
  if (progress.completed) return "Selesai";
  if (Number(progress.position) > 5) return `Lanjutkan • ${fmtTime(progress.position)} / ${fmtTime(progress.duration)}`;
  return "Belum ditonton";
}

function renderDetail(d, autoPlayEp) {
  const episodes = d.episodes || [];
  const resumeEp = episodes.find((e) => e.progress && !e.progress.completed && Number(e.progress.position) > 5);
  const firstWatch = resumeEp || episodes[0] || null;
  const mainLabel = resumeEp
    ? `▶ Lanjutkan Episode ${resumeEp.episode} • ${fmtTime(resumeEp.progress.position)}`
    : `▶ Tonton Episode ${firstWatch ? firstWatch.episode : 1}`;

  const seriesHtml = (d.series || []).length > 1
    ? `<div class="chips" style="margin-bottom:16px">
        ${d.series.map((s) => `
          <button class="season-pill ${String(s.id) === String(d.id) ? "active" : ""}" type="button" data-detail="${esc(s.id)}">
            ${esc(s.name)}
          </button>`).join("")}
      </div>`
    : "";

  const epHtml = episodes.map((ep) => {
    const pct = progressPct(ep.progress);
    const label = ep.title && String(ep.title) !== String(ep.episode)
      ? `Episode ${ep.episode} • ${esc(ep.title)}`
      : `Episode ${ep.episode}`;
    return `
      <button class="episode-card" type="button" data-episode="${esc(ep.episode)}">
        <span class="episode-number">${esc(ep.episode)}</span>
        <span class="episode-body">
          <span class="episode-title-row">
            <strong>${label}</strong>
            ${ep.subtitle ? `<span class="sub-badge">SUB INDO</span>` : ""}
          </span>
          <span class="episode-meta">
            <span>${esc(ep.duration || "Durasi tidak diketahui")}</span>
            <span>•</span>
            <span>${esc(episodeStatus(ep.progress))}</span>
          </span>
          ${pct > 0 ? `<span class="episode-progress" style="display:block"><i style="width:${pct.toFixed(1)}%"></i></span>` : ""}
        </span>
        <span class="episode-play">▶</span>
      </button>
    `;
  }).join("");

  app.innerHTML = `
    <section class="detail-hero">
      <div class="detail-backdrop" style="${cssBg(d.pic)}"></div>
      <div class="detail-inner">
        <button class="ghost-btn" type="button" data-action="home">← Beranda</button>
        <div class="detail-main">
          <img class="detail-poster" src="${esc(d.pic)}" alt="${esc(d.name)}" onerror="this.style.visibility='hidden'">
          <div class="detail-info">
            <h1>${esc(d.name)}</h1>
            <div class="detail-meta">
              ${d.rating ? `<span class="score">★ ${esc(d.rating)}</span>` : ""}
              ${d.year ? `<span>${esc(d.year)}</span>` : ""}
              ${d.tag ? `<span class="tag-pill">${esc(d.tag)}</span>` : ""}
              <span class="tag-pill">${episodes.length} episode</span>
            </div>
            ${d.blurb ? `<p class="blurb">${esc(d.blurb)}</p>` : ""}
            ${d.actor ? `<div class="cast-line">Pemain: ${esc(d.actor)}</div>` : ""}
            ${seriesHtml}
            <div class="detail-actions">
              ${firstWatch ? `<button class="primary-btn" type="button" data-episode="${esc(firstWatch.episode)}">${esc(mainLabel)}</button>` : ""}
            </div>
          </div>
        </div>
      </div>
    </section>
    <section class="episodes-wrap">
      <h2>Daftar Episode <span>(${episodes.length})</span></h2>
      <div class="episode-list">
        ${epHtml || `<div class="empty">Episode belum tersedia.</div>`}
      </div>
    </section>
  `;

  if (autoPlayEp) {
    const ep = episodes.find((e) => Number(e.episode) === Number(autoPlayEp));
    if (ep) openPlayer(d, ep);
  }
}

function applyProgressToDetail(d) {
  const merged = mergeProgressRecords((d.episodes || []).map((ep) => ep.progress).filter(Boolean));
  const byKey = {};
  merged.forEach((r) => { byKey[localProgressKey(r.vod_id, r.episode)] = r; });
  (d.episodes || []).forEach((ep) => {
    const rec = byKey[localProgressKey(d.id, ep.episode)];
    if (rec) ep.progress = rec;
  });
  return d;
}

async function openDetail(id, autoPlayEp) {
  closePlayer();
  app.innerHTML = loadingHtml("Memuat detail film...");
  try {
    const d = await api("/api/detail?id=" + encodeURIComponent(id));
    applyProgressToDetail(d);
    state.detail = d;
    renderDetail(d, autoPlayEp);
    setBottomActive("home");
  } catch (err) {
    app.innerHTML = errorHtml(err.message || String(err));
  }
}

/* ------------------------------------------------------------------ */
/* Event wiring                                                        */
/* ------------------------------------------------------------------ */
document.getElementById("brand").addEventListener("click", () => showHome());
document.getElementById("nav-home").addEventListener("click", () => showHome());
document.getElementById("nav-anime").addEventListener("click", () => showAnime());
document.getElementById("nav-movies").addEventListener("click", () => showMovies());
document.getElementById("nav-profile").addEventListener("click", () => showProfile());
document.getElementById("theme-fab").addEventListener("click", () => cycleTheme());
async function showContinue() {
  if (state.current) closePlayer();
  if (!document.querySelector("#continue-section .continue-card")) {
    await showHome();
  }
  const target = document.querySelector("#continue-section");
  if (target) {
    setBottomActive("home");
    target.scrollIntoView({ behavior: "smooth", block: "start" });
    toast("Lanjutkan menonton");
  } else {
    setBottomActive("home");
    toast("Belum ada riwayat tonton");
  }
}

document.getElementById("bottom-nav").addEventListener("click", (event) => {
  const btn = event.target.closest("[data-bottom]");
  if (!btn) return;
  const what = btn.getAttribute("data-bottom");
  if (what === "home") {
    showHome();
  } else if (what === "search") {
    setBottomActive("search");
    window.scrollTo({ top: 0, behavior: "smooth" });
    searchInput.focus();
    toast("Cari film atau serial");
  } else if (what === "anime") {
    showAnime();
  } else if (what === "movies") {
    showMovies();
  } else if (what === "continue") {
    showContinue();
  } else if (what === "theme") {
    cycleTheme();
  } else if (what === "profile") {
    showProfile();
  }
});

document.getElementById("theme-dots").addEventListener("click", (event) => {
  const btn = event.target.closest("[data-theme-pick]");
  if (!btn) return;
  const id = btn.getAttribute("data-theme-pick");
  applyTheme(id);
  toast(`Tema: ${themeName(id)}`);
});
searchForm.addEventListener("submit", (event) => {
  event.preventDefault();
  doSearch(searchInput.value);
});

/* Pointer-follow glass highlight for film cards (rAF-throttled, mouse only). */
const hoverPointer = window.matchMedia && window.matchMedia("(hover: hover)").matches;
let glassPointerRaf = 0;
app.addEventListener("pointermove", (event) => {
  if (!hoverPointer || event.pointerType === "touch") return;
  const card = event.target.closest(".card");
  if (!card || glassPointerRaf) return;
  const x = event.clientX;
  const y = event.clientY;
  glassPointerRaf = requestAnimationFrame(() => {
    glassPointerRaf = 0;
    const rect = card.getBoundingClientRect();
    if (!rect.width || !rect.height) return;
    card.style.setProperty("--mx", `${(((x - rect.left) / rect.width) * 100).toFixed(1)}%`);
    card.style.setProperty("--my", `${(((y - rect.top) / rect.height) * 100).toFixed(1)}%`);
  });
});
app.addEventListener("pointerout", (event) => {
  const card = event.target.closest(".card");
  if (!card || (event.relatedTarget && card.contains(event.relatedTarget))) return;
  card.style.removeProperty("--mx");
  card.style.removeProperty("--my");
});

app.addEventListener("click", (event) => {
  const el = event.target.closest(
    "[data-detail],[data-resume-vod],[data-episode],[data-season],[data-channel],[data-action]"
  );
  if (!el) return;

  const action = el.getAttribute("data-action");
  if (action === "home") {
    showHome();
    return;
  }
  if (action === "back-detail") {
    if (!state.current) return;
    const vodId = state.current.detail.id;
    closePlayer();
    openDetail(vodId);
    return;
  }
  if (action === "toggle-sub") {
    toggleSubtitle();
    return;
  }
  if (action === "sub-delay-back") {
    adjustSubtitleDelay(-0.5);
    return;
  }
  if (action === "sub-delay-fwd") {
    adjustSubtitleDelay(0.5);
    return;
  }
  if (action === "player-fullscreen") {
    togglePlayerFullscreen();
    return;
  }
  if (action === "scroll-comments") {
    if (document.body.classList.contains("player-fs")) togglePlayerFullscreen(false);
    const box = document.getElementById("comments-section");
    if (box) box.scrollIntoView({ behavior: "smooth", block: "start" });
    return;
  }
  if (action === "theme-cycle") {
    cycleTheme();
    return;
  }
  if (action === "next-ep") {
    if (!state.current || !state.detail) return;
    const cur = state.current;
    const idx = state.detail.episodes.findIndex((e) => e.episode === cur.ep.episode);
    const next = idx >= 0 ? state.detail.episodes[idx + 1] : null;
    if (next) openPlayer(state.detail, next);
    return;
  }

  if (el.hasAttribute("data-resume-vod")) {
    openDetail(el.getAttribute("data-resume-vod"), el.getAttribute("data-resume-ep"));
    return;
  }
  if (el.hasAttribute("data-channel")) {
    openChannel(el.getAttribute("data-channel"), el.getAttribute("data-channel-name") || "Kategori");
    return;
  }
  if (el.hasAttribute("data-episode")) {
    if (!state.detail) return;
    const epNum = Number(el.getAttribute("data-episode"));
    const ep = state.detail.episodes.find((e) => Number(e.episode) === epNum);
    if (ep) openPlayer(state.detail, ep);
    return;
  }
  if (el.hasAttribute("data-detail")) {
    openDetail(el.getAttribute("data-detail"));
  }
});

document.addEventListener("visibilitychange", () => {
  if (document.hidden && state.current) {
    const cur = state.current;
    if (cur.video && !cur.video.paused) saveCurrentProgress(false);
  }
});

window.addEventListener("beforeunload", () => {
  if (!state.current) return;
  const payload = buildProgressPayload(false);
  if (!payload || payload.position <= 1) return;
  saveLocalProgress(payload);
  try {
    if (auth && auth.token) {
      fetch(cloudUrl("/api/progress"), {
        method: "POST",
        headers: authHeaders({ "Content-Type": "application/json" }),
        body: JSON.stringify(payload),
        keepalive: true,
      });
    } else {
      const body = new Blob([JSON.stringify(payload)], { type: "application/json" });
      navigator.sendBeacon("/api/progress", body);
    }
  } catch (_) {
    /* ignore */
  }
});

/* ------------------------------------------------------------------ */
/* Profile page + account login + cloud sync                          */
/* ------------------------------------------------------------------ */
function updateAuthModeUi() {
  if (auth) return;
  const sw = document.getElementById("auth-switch");
  const btn = document.getElementById("auth-submit");
  const title = document.getElementById("auth-title");
  const pw = document.getElementById("auth-password");
  if (!sw || !btn || !title) return;
  sw.textContent = authMode === "register" ? "Sudah punya akun? Masuk" : "Belum punya akun? Daftar sekarang";
  btn.textContent = authMode === "register" ? "Daftar" : "Masuk";
  title.textContent = authMode === "register" ? "Daftar Akun" : "Masuk";
  if (pw) pw.autocomplete = authMode === "register" ? "new-password" : "current-password";
}

function androidCardHtml() {
  const native = window.MovieCineApp;
  if (!native || typeof native.checkUpdate !== "function") return "";
  let version = "";
  try {
    version = native.getVersion ? String(native.getVersion()) : "";
  } catch (_) { /* ignore */ }
  return `
    <div class="app-update-card">
      <div class="app-update-info">
        <span class="app-update-icon">📱</span>
        <div>
          <strong>MovieCine Android</strong>
          <span>Versi ${esc(version || "terpasang")}</span>
        </div>
      </div>
      <button class="chip-btn app-update-btn" id="app-update-btn" type="button">Cek Update</button>
    </div>
  `;
}

function profileLoginHtml() {
  return `
    <section class="profile-shell">
      <div class="profile-intro">
        <span class="eyebrow">Akun MovieCine</span>
        <h1 id="auth-title">Masuk</h1>
        <p class="auth-sub" id="auth-sub">Masuk agar riwayat film yang kamu tonton tersimpan di akun. Data tetap ada walau ganti perangkat atau browser dibersihkan.</p>
      </div>
      <form class="auth-card profile-auth" id="auth-form" autocomplete="on">
        <label class="auth-field">Nama pengguna
          <input id="auth-username" name="username" autocomplete="username" maxlength="24" autocapitalize="none" spellcheck="false" required>
        </label>
        <label class="auth-field">Kata sandi
          <input id="auth-password" name="password" type="password" autocomplete="current-password" minlength="6" maxlength="128" required>
        </label>
        <p class="auth-error" id="auth-error" role="alert"></p>
        <button class="primary-btn auth-submit" id="auth-submit" type="submit">Masuk</button>
        <div class="auth-divider"><span>atau</span></div>
        <button class="google-btn" id="google-login-btn" type="button">
          <svg viewBox="0 0 48 48" aria-hidden="true"><path fill="#EA4335" d="M24 9.5c3.5 0 6.6 1.2 9 3.6l6.7-6.7C35.5 2.4 30.2 0 24 0 14.6 0 6.5 5.4 2.6 13.2l7.8 6.1C12.3 13.6 17.7 9.5 24 9.5Z"/><path fill="#4285F4" d="M46.5 24.5c0-1.6-.1-2.8-.4-4.1H24v7.8h12.7c-.3 2.1-1.6 5.3-4.7 7.4l7.6 5.9c4.5-4.2 6.9-10.3 6.9-17Z"/><path fill="#FBBC05" d="M10.4 28.7c-.5-1.5-.8-3.1-.8-4.7s.3-3.2.8-4.7l-7.8-6.1C1 16.5 0 20.1 0 24s1 7.5 2.6 10.8l7.8-6.1Z"/><path fill="#34A853" d="M24 48c6.2 0 11.4-2 15.2-5.5l-7.6-5.9c-2 1.4-4.7 2.4-7.6 2.4-6.3 0-11.7-4.1-13.6-9.8l-7.8 6.1C6.5 42.6 14.6 48 24 48Z"/></svg>
          <span>Masuk dengan Google</span>
        </button>
        <button class="auth-switch" id="auth-switch" type="button">Belum punya akun? Daftar sekarang</button>
      </form>
      ${(() => {
        const guestItems = sortProgressNewestFirst(
          mergeProgressRecords([]).filter(
            (r) => r && r.vod_id && r.episode && r.device !== CLOUD_RECORD_DEVICE
          )
        );
        if (!guestItems.length) return "";
        return `
          <div class="section-head profile-history-head">
            <h2>Riwayat Tontonan</h2>
            <span class="hint">${guestItems.length} judul • perangkat ini</span>
          </div>
          <div class="profile-history">${guestItems.map(historyCardHtml).join("")}</div>
        `;
      })()}
      ${levelCardHtml()}
      ${androidCardHtml()}
    </section>
  `;
}

function historyCardHtml(item) {
  const pct = progressPct(item);
  const done = Boolean(item.completed);
  const pos = Number(item.position) || 0;
  const dur = Number(item.duration) || 0;
  const meta = done
    ? `Episode ${item.episode} • Selesai ditonton`
    : `Episode ${item.episode} • ${fmtTime(pos)}${dur > 0 ? " / " + fmtTime(dur) : ""}`;
  return `
    <button class="history-card" type="button" data-resume-vod="${esc(item.vod_id)}" data-resume-ep="${esc(item.episode)}">
      <span class="history-thumb">
        ${item.pic ? `<img src="${esc(item.pic)}" alt="${esc(item.vod_name || "")}" loading="lazy" decoding="async" onerror="this.style.display='none'">` : ""}
        <span class="mini-progress"><i style="width:${pct.toFixed(1)}%"></i></span>
      </span>
      <span class="history-info">
        <strong>${esc(item.vod_name || "Video")}</strong>
        <span class="history-meta">${esc(meta)}</span>
        <span class="history-badge ${done ? "done" : ""}">${done ? "✓ Tonton ulang" : "▶ Lanjutkan"}</span>
      </span>
    </button>
  `;
}

function profileAccountHtml() {
  const items = sortProgressNewestFirst(
    mergeProgressRecords([]).filter((r) => r && r.vod_id && r.episode)
  );
  const list = items.length
    ? `<div class="profile-history">${items.map(historyCardHtml).join("")}</div>`
    : `<div class="history-empty">Belum ada riwayat tontonan. Tonton film atau serial, nanti progresnya muncul di sini.</div>`;
  const initial = (auth.username || "?").slice(0, 1).toUpperCase();
  return `
    <section class="profile-shell">
      <div class="profile-head">
        <span class="eyebrow">Akun MovieCine</span>
        <h1>Profil</h1>
      </div>
      ${levelCardHtml()}
      <div class="profile-user-card">
        <div class="profile-user">
          <span class="profile-avatar">${esc(initial)}</span>
          <div>
            <strong>${esc(auth.username)}</strong>
            <span>Riwayat tontonan tersimpan di akun ini</span>
          </div>
        </div>
        <div class="profile-user-actions">
          <button class="chip-btn" id="auth-sync-btn" type="button">Sinkronkan</button>
          <button class="chip-btn" id="auth-logout-btn" type="button">Keluar</button>
        </div>
      </div>
      <div class="section-head profile-history-head">
        <h2>Riwayat Tontonan</h2>
        <span class="hint">${items.length} judul</span>
      </div>
      ${list}
      ${androidCardHtml()}
    </section>
  `;
}

function renderProfile() {
  app.innerHTML = auth ? profileAccountHtml() : profileLoginHtml();
  if (!auth) updateAuthModeUi();
  setBottomActive("profile");
}

function refreshProfileIfOpen() {
  if (document.querySelector(".profile-shell")) renderProfile();
}

async function showProfile() {
  closePlayer();
  renderProfile();
  window.scrollTo({ top: 0, behavior: "smooth" });
  if (auth && auth.token) {
    syncLocalToCloud(true, false).then(refreshProfileIfOpen);
  }
}

async function submitAuth(event) {
  event.preventDefault();
  const usernameEl = document.getElementById("auth-username");
  const passwordEl = document.getElementById("auth-password");
  const errorEl = document.getElementById("auth-error");
  const btn = document.getElementById("auth-submit");
  if (!usernameEl || !passwordEl || !btn) return;
  const username = usernameEl.value.trim();
  const password = passwordEl.value;
  if (errorEl) errorEl.textContent = "";
  const endpoint = authMode === "register" ? "/api/auth/register" : "/api/auth/login";
  btn.disabled = true;
  btn.textContent = authMode === "register" ? "Mendaftar..." : "Masuk...";
  try {
    const data = await api(cloudUrl(endpoint), {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ username, password }),
    });
    saveAuth({ token: data.token, username: data.user.username });
    passwordEl.value = "";
    await syncLocalToCloud(true, false);
    toast(authMode === "register" ? `Akun ${data.user.username} dibuat` : `Masuk sebagai ${data.user.username}`);
    renderProfile();
  } catch (err) {
    if (errorEl) errorEl.textContent = err.message || "Gagal. Coba lagi.";
  } finally {
    if (btn) btn.disabled = false;
    updateAuthModeUi();
  }
}

async function syncLocalToCloud(silent, rerender = true) {
  if (!auth) return;
  const localItems = Object.values(loadLocalProgress()).filter(
    (r) => r && r.device !== CLOUD_RECORD_DEVICE
  );
  try {
    const res = await api(cloudUrl("/api/progress/sync"), {
      method: "POST",
      headers: authHeaders({ "Content-Type": "application/json" }),
      body: JSON.stringify({ items: localItems }),
    });
    cloudProgress = res.items || [];
    cacheCloudToLocal(cloudProgress);
    checkLevelUp();
    if (!silent) toast("Riwayat tontonan tersinkron");
    if (rerender) {
      if (document.querySelector(".profile-shell")) renderProfile();
      else if (!state.current) showHome();
    }
  } catch (err) {
    if (err.status === 401) {
      saveAuth(null);
      cloudProgress = [];
      refreshProfileIfOpen();
      if (!silent) toast("Sesi berakhir. Silakan masuk lagi.");
    } else if (!silent) {
      toast(err.message || "Gagal sinkron");
    }
  }
}

async function logoutAuth() {
  if (auth && auth.token) {
    fetch(cloudUrl("/api/auth/logout"), {
      method: "POST",
      headers: authHeaders({ "Content-Type": "application/json" }),
      body: "{}",
    }).catch(() => {});
  }
  saveAuth(null);
  cloudProgress = [];
  authMode = "login";
  toast("Kamu sudah keluar");
  if (document.querySelector(".profile-shell")) renderProfile();
  else if (!state.current) showHome();
}

/* Delegated events for the dynamically rendered profile page. */
app.addEventListener("submit", (event) => {
  if (event.target && event.target.id === "auth-form") submitAuth(event);
});
app.addEventListener("click", (event) => {
  if (event.target.closest("#auth-switch")) {
    authMode = authMode === "register" ? "login" : "register";
    const errorEl = document.getElementById("auth-error");
    if (errorEl) errorEl.textContent = "";
    updateAuthModeUi();
    return;
  }
  if (event.target.closest("#auth-logout-btn")) {
    logoutAuth();
    return;
  }
  if (event.target.closest("#auth-sync-btn")) {
    syncLocalToCloud(false);
  }
  if (event.target.closest("#google-login-btn")) {
    const native = window.MovieCineApp;
    if (native && typeof native.openGoogleLogin === "function") {
      native.openGoogleLogin();
    } else {
      window.location.href = "/api/auth/google/start";
    }
    return;
  }
  if (event.target.closest("#app-update-btn")) {
    const native = window.MovieCineApp;
    if (native && typeof native.checkUpdate === "function") native.checkUpdate();
  }
});

app.addEventListener("click", (event) => {
  const animeMore = event.target.closest("[data-anime-more]");
  if (animeMore) {
    state.animeShown = (state.animeShown || 30) + 30;
    renderAnime();
    return;
  }
  const moviesMore = event.target.closest("[data-movies-more]");
  if (moviesMore) {
    state.moviesShown = (state.moviesShown || 30) + 30;
    renderMovies();
    return;
  }
  const btn = event.target.closest("[data-more-section]");
  if (!btn) return;
  const section = btn.closest(".home-section");
  const more = section && section.querySelector(".more-grid");
  if (!more) return;
  const show = more.hidden;
  more.hidden = !show;
  const total = section.querySelectorAll(".card").length;
  btn.textContent = show ? "Tampilkan lebih sedikit" : `Lihat semua (${total})`;
});

function readAuthHash() {
  const raw = (window.location.hash || "").replace(/^#/, "");
  if (!raw || (!raw.includes("auth_token=") && !raw.includes("auth_error="))) return null;
  const params = new URLSearchParams(raw);
  const result = {
    token: params.get("auth_token") || "",
    username: params.get("auth_user") || params.get("username") || "",
    error: params.get("auth_error") || "",
  };
  try {
    history.replaceState(null, "", window.location.pathname + window.location.search);
  } catch (_) { /* ignore */ }
  return result;
}

/* Dipanggil WebView Android setelah login Google lewat browser sistem. */
window.__movieCineNativeAuth = async function (token, username) {
  if (!token) return;
  saveAuth({ token: String(token), username: String(username || "") });
  try {
    const me = await api("/api/auth/me", { headers: authHeaders() });
    if (me && me.user && me.user.username) {
      saveAuth({ token: String(token), username: me.user.username });
    }
    await syncLocalToCloud(true, false);
  } catch (_) { /* ignore */ }
  if (document.querySelector(".profile-shell")) renderProfile();
  toast("Masuk dengan Google");
};

/* ------------------------------------------------------------------ */
/* Episode comments (DOM APIs only; user text is never inserted as HTML)*/
/* ------------------------------------------------------------------ */
const commentsState = { key: "", items: [] };

function renderEpisodeComments() {
  const listEl = document.getElementById("comments-list");
  const countEl = document.getElementById("comments-count");
  if (!listEl) return;
  listEl.textContent = "";
  if (countEl) countEl.textContent = commentsState.items.length + " komentar";
  if (!commentsState.items.length) {
    const empty = document.createElement("div");
    empty.className = "comments-empty";
    empty.textContent = "Belum ada komentar untuk episode ini. Jadi yang pertama!";
    listEl.appendChild(empty);
    return;
  }
  const frag = document.createDocumentFragment();
  commentsState.items.forEach((c) => {
    if (!c || !c.id) return;
    const own = Boolean(auth && auth.username && c.username === auth.username);
    const item = document.createElement("div");
    item.className = "comment-item" + (own ? " own" : "");
    const meta = document.createElement("div");
    meta.className = "comment-meta";
    const userEl = document.createElement("strong");
    userEl.textContent = String(c.username || "pengguna");
    const timeEl = document.createElement("span");
    timeEl.textContent = chatTime(c.created_at);
    meta.appendChild(userEl);
    meta.appendChild(timeEl);
    const body = document.createElement("p");
    body.textContent = String(c.message || "");
    item.appendChild(meta);
    item.appendChild(body);
    frag.appendChild(item);
  });
  listEl.appendChild(frag);
}

async function loadEpisodeComments(vodId, episode) {
  const key = String(vodId) + ":" + String(episode);
  commentsState.key = key;
  commentsState.items = [];
  const listEl = document.getElementById("comments-list");
  const countEl = document.getElementById("comments-count");
  if (!listEl) return;
  listEl.textContent = "";
  const loading = document.createElement("div");
  loading.className = "comments-empty";
  loading.textContent = "Memuat komentar...";
  listEl.appendChild(loading);
  if (countEl) countEl.textContent = "Memuat...";
  try {
    const res = await api(
      "/api/comments?vod_id=" + encodeURIComponent(vodId) + "&episode=" + encodeURIComponent(episode)
    );
    if (commentsState.key !== key) return;
    const fetched = (res && res.comments) || [];
    const byId = new Map();
    fetched.forEach((c) => { if (c && c.id) byId.set(Number(c.id), c); });
    commentsState.items.forEach((c) => {
      if (c && c.id && !byId.has(Number(c.id))) byId.set(Number(c.id), c);
    });
    commentsState.items = Array.from(byId.values()).sort((a, b) => Number(a.id) - Number(b.id));
    renderEpisodeComments();
  } catch (err) {
    if (commentsState.key !== key) return;
    listEl.textContent = "";
    const error = document.createElement("div");
    error.className = "comments-empty";
    error.textContent = err.message || "Gagal memuat komentar.";
    listEl.appendChild(error);
    if (countEl) countEl.textContent = "";
  }
}

async function submitEpisodeComment(event) {
  event.preventDefault();
  const section = document.getElementById("comments-section");
  const input = document.getElementById("comment-input");
  const send = document.getElementById("comment-send");
  if (!section || !input || !send) return;
  if (!auth || !auth.token) {
    toast("Masuk dulu untuk menulis komentar");
    return;
  }
  const text = (input.value || "").trim();
  if (!text) return;
  const vodId = section.getAttribute("data-comments-vod-id") || "";
  const episode = Number(section.getAttribute("data-comments-episode") || 0);
  const key = String(vodId) + ":" + String(episode);
  send.disabled = true;
  try {
    const comment = await api("/api/comments", {
      method: "POST",
      headers: authHeaders({ "Content-Type": "application/json" }),
      body: JSON.stringify({ vod_id: vodId, episode: episode, message: text }),
    });
    input.value = "";
    if (comment && comment.id && commentsState.key === key && !commentsState.items.some((c) => Number(c.id) === Number(comment.id))) {
      commentsState.items.push(comment);
      renderEpisodeComments();
    }
  } catch (err) {
    if (err.status === 401) {
      saveAuth(null);
      cloudProgress = [];
    }
    toast(err.message || "Gagal mengirim komentar");
  } finally {
    send.disabled = false;
    if (auth && auth.token) input.focus();
  }
}

app.addEventListener("click", (event) => {
  if (event.target.closest("#comments-login-btn")) {
    closePlayer();
    showProfile();
  }
});

/* Keep the comment field visible above the Android keyboard. */
document.addEventListener("focusin", (event) => {
  const target = event.target;
  if (!target || typeof target.closest !== "function") return;
  if (target.id === "comment-input" || target.id === "chat-input") {
    setTimeout(() => {
      try {
        target.scrollIntoView({ block: "center", behavior: "smooth" });
      } catch (_) { /* ignore */ }
    }, 250);
  }
});

/* ------------------------------------------------------------------ */
/* Global chat (DOM APIs only; user text is never inserted as HTML)    */
/* ------------------------------------------------------------------ */
const chatPanel = document.getElementById("chat-panel");
const chatFab = document.getElementById("chat-fab");
const chatMessagesEl = document.getElementById("chat-messages");
const chatStatusEl = document.getElementById("chat-status");
const chatGuestEl = document.getElementById("chat-guest");
const chatForm = document.getElementById("chat-form");
const chatInput = document.getElementById("chat-input");
const chatSend = document.getElementById("chat-send");
const chatState = { open: false, messages: [], lastId: 0, timer: null, loading: false, loaded: false };

function chatTime(ts) {
  const d = new Date(Number(ts || 0) * 1000);
  if (isNaN(d.getTime())) return "";
  return d.toLocaleTimeString("id-ID", { hour: "2-digit", minute: "2-digit" });
}

function syncChatAuthUi() {
  if (!chatPanel) return;
  const canSend = Boolean(auth && auth.token);
  if (chatGuestEl) chatGuestEl.hidden = canSend;
  if (chatForm) chatForm.hidden = !canSend;
}

function renderChatMessages() {
  if (!chatMessagesEl) return;
  chatMessagesEl.textContent = "";
  if (!chatState.messages.length) {
    const empty = document.createElement("div");
    empty.className = "chat-empty";
    empty.textContent = "Belum ada pesan. Mulai chat global!";
    chatMessagesEl.appendChild(empty);
    return;
  }
  const frag = document.createDocumentFragment();
  chatState.messages.forEach((msg) => {
    if (!msg || !msg.id) return;
    const own = Boolean(auth && auth.username && msg.username === auth.username);
    const item = document.createElement("div");
    item.className = "chat-msg" + (own ? " own" : "");
    const meta = document.createElement("div");
    meta.className = "chat-meta";
    const userEl = document.createElement("strong");
    userEl.textContent = String(msg.username || "pengguna");
    const timeEl = document.createElement("span");
    timeEl.textContent = chatTime(msg.created_at);
    meta.appendChild(userEl);
    meta.appendChild(timeEl);
    const body = document.createElement("p");
    body.textContent = String(msg.message || "");
    item.appendChild(meta);
    item.appendChild(body);
    frag.appendChild(item);
  });
  chatMessagesEl.appendChild(frag);
  chatMessagesEl.scrollTop = chatMessagesEl.scrollHeight;
}

async function loadChat(refreshView = false) {
  if (!chatState.open || chatState.loading) return;
  chatState.loading = true;
  try {
    const res = await api("/api/chat?after=" + encodeURIComponent(chatState.lastId || 0));
    const list = (res && res.messages) || [];
    let changed = false;
    list.forEach((msg) => {
      if (!msg || !msg.id) return;
      const id = Number(msg.id);
      if (chatState.messages.some((m) => Number(m.id) === id)) return;
      chatState.messages.push(msg);
      if (id > chatState.lastId) chatState.lastId = id;
      changed = true;
    });
    if (chatState.messages.length > 200) chatState.messages = chatState.messages.slice(-200);
    if (changed || refreshView) renderChatMessages();
    if (chatStatusEl) {
      chatStatusEl.textContent = chatState.messages.length
        ? "Chat Global • " + chatState.messages.length + " pesan"
        : "Belum ada pesan";
    }
  } catch (err) {
    if (chatStatusEl) chatStatusEl.textContent = err.message || "Gagal memuat chat";
  } finally {
    chatState.loading = false;
  }
}

function setChatOpen(open) {
  if (!chatPanel || !chatFab) return;
  chatState.open = Boolean(open);
  chatPanel.hidden = !chatState.open;
  chatFab.classList.toggle("active", chatState.open);
  if (chatState.open) {
    syncChatAuthUi();
    renderChatMessages();
    loadChat(!chatState.loaded);
    chatState.loaded = true;
    if (chatState.timer) clearInterval(chatState.timer);
    chatState.timer = setInterval(() => {
      if (!document.hidden) loadChat(false);
    }, 4000);
    const input = document.getElementById("chat-input");
    if (input && auth && auth.token) setTimeout(() => input.focus(), 60);
  } else {
    if (chatState.timer) clearInterval(chatState.timer);
    chatState.timer = null;
  }
}

if (chatFab) {
  chatFab.addEventListener("click", () => setChatOpen(!chatState.open));
}
const chatCloseBtn = document.getElementById("chat-close");
if (chatCloseBtn) chatCloseBtn.addEventListener("click", () => setChatOpen(false));
const chatLoginBtn = document.getElementById("chat-login-btn");
if (chatLoginBtn) {
  chatLoginBtn.addEventListener("click", () => {
    setChatOpen(false);
    showProfile();
  });
}
if (chatForm) {
  chatForm.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (!auth || !auth.token) {
      toast("Masuk dulu untuk ikut chat");
      return;
    }
    const text = (chatInput.value || "").trim();
    if (!text) return;
    chatSend.disabled = true;
    try {
      const msg = await api("/api/chat", {
        method: "POST",
        headers: authHeaders({ "Content-Type": "application/json" }),
        body: JSON.stringify({ message: text }),
      });
      chatInput.value = "";
      if (msg && msg.id && !chatState.messages.some((m) => Number(m.id) === Number(msg.id))) {
        chatState.messages.push(msg);
        if (Number(msg.id) > chatState.lastId) chatState.lastId = Number(msg.id);
        renderChatMessages();
      }
    } catch (err) {
      if (err.status === 401) {
        saveAuth(null);
        cloudProgress = [];
        syncChatAuthUi();
      }
      toast(err.message || "Gagal mengirim pesan");
    } finally {
      chatSend.disabled = false;
      if (auth && auth.token) chatInput.focus();
    }
  });
}
document.addEventListener("visibilitychange", () => {
  if (!document.hidden && chatState.open) loadChat(false);
});
document.addEventListener("keydown", (event) => {
  if (event.key === "Escape") {
    if (chatState.open) setChatOpen(false);
    else if (document.body.classList.contains("player-fs")) togglePlayerFullscreen(false);
    return;
  }
  if (!state.current || !state.current.ep || !state.current.ep.subtitle) return;
  if (event.ctrlKey || event.metaKey || event.altKey) return;
  const tag = event.target && event.target.tagName ? event.target.tagName : "";
  if (tag === "INPUT" || tag === "TEXTAREA" || (event.target && event.target.isContentEditable)) return;
  if (event.key === "[") {
    event.preventDefault();
    adjustSubtitleDelay(-0.5);
  } else if (event.key === "]") {
    event.preventDefault();
    adjustSubtitleDelay(0.5);
  }
});

async function boot() {
  const hashAuth = readAuthHash();
  if (hashAuth) {
    if (hashAuth.error) {
      toast(hashAuth.error);
    } else if (hashAuth.token) {
      saveAuth({ token: hashAuth.token, username: hashAuth.username });
      try {
        const me = await api("/api/auth/me", { headers: authHeaders() });
        if (me && me.user && me.user.username) {
          saveAuth({ token: hashAuth.token, username: me.user.username });
        }
        await syncLocalToCloud(true, false);
        toast("Masuk dengan Google");
      } catch (_) { /* ignore */ }
    }
  }
  if (auth && auth.token) {
    try {
      const me = await api(cloudUrl("/api/auth/me"), { headers: authHeaders() });
      if (me && me.user && me.user.username) {
        saveAuth({ token: auth.token, username: me.user.username });
      }
      await syncLocalToCloud(true, false);
    } catch (err) {
      if (err.status === 401) {
        saveAuth(null);
        cloudProgress = [];
      }
    }
  }
  showHome();
}

let savedTheme = "default";
try { savedTheme = localStorage.getItem("moviecine-theme") || "default"; } catch (_) { /* ignore */ }
applyTheme(savedTheme);
checkLevelUp(false);
boot();
