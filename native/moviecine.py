#!/usr/bin/env python3
"""Movie PP Cine - native Linux client.

This is an independent reimplementation of the Movie PP Cine
(com.moviecine.movie_id) network protocol for Linux. It does not run
Android code and does not use an emulator.

Protocol summary (recovered from the APK):
  * API base (bootstrap): https://ssh2.ie2y.com/
  * Real API base: result.sys_conf.api_url2 from /api/public/init
  * Request headers: app_id, package_name, version, sys_platform, mob_mfr,
    mobmodel, sysrelease, device_id, gaid, channel_code, androidid, cur_time,
    token, sign, is_vvv, is_language, is_display, app_language, en_al
  * sign = MD5(secret + device_id + cur_time).upper()
  * Responses are AES-128-CBC base64 (key 0123456789123456, iv 2015030120123456)
"""

import argparse
import base64
import hashlib
import hmac
import html as html_lib
import http.server
import io
import json
import math
import os
import re
import secrets
import subprocess
import sys
import threading
import time
import urllib.parse
import uuid
import zipfile
from pathlib import Path

try:
    import requests
except ImportError:
    sys.exit("Missing python package: requests (pip install requests)")

try:
    from Crypto.Cipher import AES
except ImportError:
    sys.exit("Missing python package: pycryptodome (pip install pycryptodome)")

BOOTSTRAP_BASE = "https://ssh2.ie2y.com/"
AES_KEY = b"0123456789123456"
AES_IV = b"2015030120123456"
SIGN_SECRET = "47Q8tBqO4YqrMHf4"
GOOGLE_AUTH_URL = "https://accounts.google.com/o/oauth2/v2/auth"
GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token"
GOOGLE_USERINFO_URL = "https://openidconnect.googleapis.com/v1/userinfo"
DEVICE_ENCRYPT_KEY = "Zox882LYjEn4Rqpa"
STREAM_CK = "92b991dfcf878f362f6044f3d6e013255c0726617e4d17858890ecdab1d291c7"
STREAM_CK_P = 0
_WS_KEY_TABLE = (
    "b81ae4c812cfec66b27d503a6d8bffb5 0197c28a07355e2947af5159445f1814 "
    "da231a790e4c0acd27f96addea705af8 24e36876e1694c638f674448752fab50 "
    "dd28733335123d986ef15f9cb34c5be1 ada064515a0e838c6aff3a2b8d442945 "
    "6802d78642ec37e88f23415c8612ccc7 00cd268e7a5096c47278bc0436e97173 "
    "c1337d3265888f78ed63ad220b30761b 8f5cc5079cbe19de656e627a7521b68d "
    "4ac8ce4c1133afa0b0f08e25d41e7fb5 7b3b9467ee1dbd9ec3fca4415a9e9f51 "
    "5ae67d1184069b5aaadc2eaaa1429927 374a89cfc4b82d1cfc9ffedc204ccd13 "
    "03206b271cb97876283cf17d63ad99d4 ac13b7ec6fbc3458b1f05c8f88f1d3a8 "
    "4a8d980adc1fad167fb53beb3d17aa14 85d6b9fe6c61604d9aadebb8c6e0b3df "
    "436b52c6a7605fb76dda84583370d65e 7be33a26479cbda09782ef2cfc94a6f3 "
    "620382e94c5129a23bba4aa35eeba8a0 ecbca2e4cf315288ca531943dfd673e2 "
    "e11596204cc4929db84c0fb64af546a7 dc52885983159e98c9862095c43412ef "
    "2e7aa563136753979e09d68a07fac795 f6fea558e1c930b274aa7ff8122cbec7 "
    "a5b089b560005225df705142367fbb80 4a6a499dc81d440cc3d510c2411603d1 "
    "bff828f72dadb6305f31b8c1b68ed321 9f765a58095b199d75b77e1fb34fa42d "
    "52e6a37bb1f2f06e0a1ab0efaa0def35 4266b51b8769aaa14c87acdf85840996 "
    "508e26c156b16fbceaa07d13494db06d c4f383454aa24a23c2a469c528d5d718 "
    "213ad579aa253db33b18918587a6277b f820d8dc7241d610660bab648d0b2aaa "
    "7da175b43e3ebc570587eb50edd88709 592adef639a8de9ac9814d2a5b5e7d1c "
    "909d976552c361881f327e00c10c17ec f9e79a1abceb8f24491910f2d58a3ada "
    "277731d9a763071a5ff39b58a4ede39e 233b72057a91054ea6abec07cdb56c21 "
    "3d92a68c8ef074f57e31979a28f01abc 8c48cc2aa0359fba715a6b1d1b67c2ad "
    "b0c3d7bbdc20b582873af41740a44edb 7333d7c8ba4ad86aa8ad3bfb817b888c "
    "0574b2aec39e0eb6de17ecae8100641c 2bc698c1646545055f7b4988491101a0 "
    "d78e64b85fe8bd86d94fba82680140c8 8ac770d91fd04c262f7ee4caa028a74a "
    "5d3aba52931975ac6fbf8eef0c57768c fef131be5c2494fc76f1a3f8b7c01657 "
    "6102bb4785e43d5748787fa33ff64997 135af72c38a82ac9c17cd903605e0ca7 "
    "be653db7884ba111fa9240a1bc5cfc62 d4659138b6856db6aecc219574bfff11 "
    "77f71bc1a4e496e53cd435f5de451074 4cef246b4ffb4d8adbd050c0415d069f "
    "b4330e0ed8cc8d50e6708a20509192a0 0499d1c9795aedbcd3282f1a8076b927 "
    "17ce95e3d2a0862a42e4f55100c89154 9dfc5415d2e988670aaac0a7c37cb8d6 "
    "7a63e9e5d68a274fccf929049b351cb9 e8ddf1933c5e2c4fd74d90f9312311d9"
).split()
APP_ID = "movieid"
PACKAGE = "com.moviecine.movie_id"
VERSION = "30003"
CHANNEL = "movieid_sh_1000"

def _config_dir():
    """Writable config dir. Vercel has a read-only FS except /tmp."""
    env = os.environ.get("MOVIECINE_CONFIG_DIR")
    if env:
        return Path(env)
    if os.environ.get("VERCEL"):
        return Path("/tmp/moviecine-linux")
    return Path.home() / ".config" / "moviecine-linux"


CONFIG_DIR = _config_dir()
CONFIG_FILE = CONFIG_DIR / "config.json"
PROGRESS_FILE = CONFIG_DIR / "progress.json"
NATIVE_DIR = Path(__file__).resolve().parent
WEB_DIR = NATIVE_DIR.parent / "public"
SUBTITLE_DIR = NATIVE_DIR / "subtitles"


# --------------------------------------------------------------------------
# API client
# --------------------------------------------------------------------------
class ApiError(Exception):
    pass


class Client:
    def __init__(self):
        self.cfg = self._load()
        if not self.cfg.get("device_id"):
            self.cfg["device_id"] = uuid.uuid4().hex[:16]
            self._save()
        self.base = self.cfg.get("base") or BOOTSTRAP_BASE
        self.token = self.cfg.get("token", "")

    # -- config persistence ------------------------------------------------
    @staticmethod
    def _load():
        try:
            return json.loads(CONFIG_FILE.read_text())
        except Exception:
            return {}

    def _save(self):
        CONFIG_DIR.mkdir(parents=True, exist_ok=True)
        try:
            CONFIG_FILE.write_text(json.dumps(self.cfg, indent=2))
            os.chmod(CONFIG_FILE, 0o600)
        except Exception:
            pass

    # -- low level ---------------------------------------------------------
    def _headers(self):
        cur_time = str(int(time.time() * 1000))
        sign = hashlib.md5(
            (SIGN_SECRET + self.cfg["device_id"] + cur_time).encode()
        ).hexdigest().upper()
        return {
            "User-Agent": "okhttp/3.10.0",
            "Content-Type": "application/x-www-form-urlencoded",
            "app_id": APP_ID,
            "package_name": PACKAGE,
            "version": VERSION,
            "sys_platform": "2",
            "mob_mfr": "linux",
            "mobmodel": "linux",
            "sysrelease": "6.1",
            "device_id": self.cfg["device_id"],
            "gaid": "",
            "channel_code": CHANNEL,
            "androidid": self.cfg.get("androidid") or self.cfg["device_id"],
            "cur_time": cur_time,
            "token": self.token,
            "sign": sign,
            "is_vvv": "0",
            "is_language": "0",
            "is_display": "0",
            "app_language": "en",
            "en_al": "0",
        }

    @staticmethod
    def _decode(body):
        text = body.strip()
        if text[:1] in ("{", "["):
            return json.loads(text)
        if text[:5] == "error" or text[:6] == "system":
            raise ApiError(text)
        raw = base64.b64decode(text)
        plain = AES.new(AES_KEY, AES.MODE_CBC, AES_IV).decrypt(raw)
        pad = plain[-1]
        if 0 < pad <= 16:
            plain = plain[:-pad]
        return json.loads(plain.decode("utf-8"))

    def post(self, path, data=None, base=None):
        url = (base or self.base).rstrip("/") + path
        resp = requests.post(
            url,
            data=data or {},
            headers=self._headers(),
            timeout=25,
        )
        resp.raise_for_status()
        try:
            return self._decode(resp.text)
        except ApiError:
            raise
        except Exception as exc:
            raise ApiError(f"bad response from {path}: {resp.text[:120]!r}") from exc

    # -- session -----------------------------------------------------------
    def init(self):
        """Bootstrap: create/reuse a guest session and pick the API domain."""
        data = self.post("/api/public/init", {"is_install": "0"}, base=BOOTSTRAP_BASE)
        if data.get("code") != 10000:
            raise ApiError(f"init failed: {data}")
        res = data.get("result") or {}
        sys_conf = res.get("sys_conf") or {}
        user = res.get("user_info") or {}
        new_base = sys_conf.get("api_url2") or sys_conf.get("api_url")
        token = user.get("token") or ""
        changed = new_base != self.base or token != self.token
        if new_base:
            self.base = new_base
            self.cfg["base"] = new_base
        if token:
            self.token = token
            self.cfg["token"] = token
        if changed:
            self._save()
        return res

    def ensure_init(self):
        if not self.token or not self.cfg.get("inited"):
            self.init()
            self.cfg["inited"] = True
            self._save()

    # -- endpoints ---------------------------------------------------------
    def channels(self):
        self.ensure_init()
        r = self.post("/api/channel/get_list", {})
        return r.get("result") or []

    def channel_info(self, channel_id, page=1, size=12):
        self.ensure_init()
        r = self.post(
            "/api/channel/get_info",
            {"channel_id": channel_id, "curPage": page, "pageSize": size},
        )
        if r.get("code") != 10000:
            raise ApiError(str(r))
        return r.get("result") or []

    @staticmethod
    def _normalize(items):
        out = []
        for it in items or []:
            vod_id = it.get("id") or it.get("vod_id")
            name = it.get("name") or it.get("vod_name") or "?"
            year = it.get("year") or it.get("vod_year") or ""
            pic = it.get("vod_pic") or it.get("pic") or ""
            if vod_id is not None:
                out.append({"id": vod_id, "name": name, "pic": pic, "year": str(year)})
        return out

    def hot_search(self):
        self.ensure_init()
        r = self.post("/api/search/hot_search", {})
        return self._normalize(r.get("result"))

    def search(self, keyword, page=1):
        self.ensure_init()
        r = self.post("/api/search/result", {"kw": keyword, "pn": page})
        if r.get("code") != 10000:
            raise ApiError(str(r))
        return self._normalize(r.get("result"))

    def detail(self, vod_id):
        """Video detail with the P2P verify signature (uppercase MD5 hex)."""
        self.ensure_init()
        cur_time = str(int(time.time() * 1000))
        androidid = self.cfg.get("androidid") or self.cfg["device_id"]
        sign = hashlib.md5(
            (DEVICE_ENCRYPT_KEY + androidid + str(vod_id) + cur_time).encode()
        ).hexdigest().upper()
        r = self.post(
            "/api/vod/info_new",
            {"vod_id": vod_id, "cur_time": cur_time, "sign": sign, "audio_type": 0},
        )
        if r.get("code") != 10000:
            raise ApiError(r.get("message") or str(r))
        return r.get("result") or {}

    # -- parsing helpers ---------------------------------------------------
    @staticmethod
    def videos_from_modules(modules):
        out = []
        for mod in modules:
            for block in mod.get("block_list") or []:
                info = block.get("vod_info") or {}
                names = block.get("vod_name") or info.get("vod_name")
                vod_id = info.get("id") or block.get("data_id")
                if vod_id and names:
                    out.append(
                        {
                            "id": vod_id,
                            "name": names,
                            "pic": info.get("vod_pic") or block.get("banner_pic") or "",
                            "year": info.get("vod_year") or "",
                        }
                    )
        # de-duplicate, keep order
        seen, uniq = set(), []
        for v in out:
            if v["id"] not in seen:
                seen.add(v["id"])
                uniq.append(v)
        return uniq


# --------------------------------------------------------------------------
# Stream signing and local HLS proxy
# --------------------------------------------------------------------------
def _rc4(key, data):
    state = list(range(256))
    j = 0
    for i in range(256):
        j = (j + state[i] + key[i % len(key)]) & 0xff
        state[i], state[j] = state[j], state[i]
    out = bytearray()
    i = j = 0
    for byte in data:
        i = (i + 1) & 0xff
        j = (j + state[i]) & 0xff
        state[i], state[j] = state[j], state[i]
        out.append(byte ^ state[(state[i] + state[j]) & 0xff])
    return bytes(out)


def derive_ws_key(ck=STREAM_CK, ck_p=STREAM_CK_P):
    """Recover the wsSecret key from ck with the SDK table and RC4."""
    raw = bytes.fromhex(ck)
    table_key = _WS_KEY_TABLE[ck_p % len(_WS_KEY_TABLE)].encode()
    return _rc4(table_key, raw).decode("ascii")


def sign_stream_url(url, key=None, now=None):
    """Add the CDN wsSecret/wsTime query used by the 2026 SDK."""
    if key is None:
        key = derive_ws_key()
    base = url.split("?", 1)[0]
    if "://" in base:
        rest = base.split("://", 1)[1]
        path = "/" + rest.split("/", 1)[1] if "/" in rest else "/"
    else:
        path = base
    ws_time = format(int(time.time() if now is None else now), "x")
    secret = hashlib.md5((key + path + ws_time).encode()).hexdigest()
    sep = "&" if "?" in url else "?"
    return f"{url}{sep}wsSecret={secret}&wsTime={ws_time}"


class StreamProxy:
    """Small local HLS proxy that signs the playlist and each segment."""

    def __init__(self, playlist_url):
        self.playlist_url = playlist_url
        self.base_dir = playlist_url.split("?", 1)[0].rsplit("/", 1)[0]
        self.key = derive_ws_key()
        self.httpd = None
        self.thread = None
        self.port = None

    def _serve_playlist(self, handler):
        try:
            resp = requests.get(
                sign_stream_url(self.playlist_url, self.key),
                headers={"User-Agent": "Mozi"},
                timeout=15,
            )
            if resp.status_code != 200:
                handler.send_error(502, "playlist upstream returned %d" % resp.status_code)
                return
            lines = []
            for line in resp.text.splitlines():
                item = line.strip()
                if not item or item.startswith("#"):
                    lines.append(line)
                elif item.startswith("http://") or item.startswith("https://"):
                    lines.append("/seg/" + item.rsplit("/", 1)[1])
                else:
                    lines.append("/seg/" + item)
            body = ("\n".join(lines) + "\n").encode()
            handler.send_response(200)
            handler.send_header("Content-Type", "application/vnd.apple.mpegurl")
            handler.send_header("Content-Length", str(len(body)))
            handler.send_header("Cache-Control", "no-store")
            handler.end_headers()
            handler.wfile.write(body)
        except Exception as exc:
            handler.send_error(502, "playlist error")

    def _serve_segment(self, handler):
        rel = handler.path[len("/seg/"):]
        upstream = self.base_dir + "/" + rel
        headers = {"User-Agent": "Mozi"}
        if handler.headers.get("Range"):
            headers["Range"] = handler.headers["Range"]
        try:
            resp = requests.get(
                sign_stream_url(upstream, self.key),
                headers=headers,
                stream=True,
                timeout=30,
            )
            handler.send_response(resp.status_code)
            handler.send_header("Content-Type", "video/mp2t")
            handler.send_header("Accept-Ranges", "bytes")
            for name in ("Content-Length", "Content-Range"):
                if name in resp.headers:
                    handler.send_header(name, resp.headers[name])
            handler.end_headers()
            for chunk in resp.iter_content(64 * 1024):
                if chunk:
                    handler.wfile.write(chunk)
            resp.close()
        except (BrokenPipeError, ConnectionResetError):
            pass
        except Exception:
            try:
                handler.send_error(502, "segment error")
            except Exception:
                pass

    def start(self):
        proxy = self

        class Handler(http.server.BaseHTTPRequestHandler):
            def log_message(self, fmt, *args):
                pass

            def do_GET(self):
                if self.path.startswith("/playlist.m3u8"):
                    proxy._serve_playlist(self)
                elif self.path.startswith("/seg/"):
                    proxy._serve_segment(self)
                else:
                    self.send_error(404)

        self.httpd = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        self.port = self.httpd.server_address[1]
        self.thread = threading.Thread(target=self.httpd.serve_forever, daemon=True)
        self.thread.start()
        return f"http://127.0.0.1:{self.port}/playlist.m3u8"

    def stop(self):
        if self.httpd:
            self.httpd.shutdown()
            self.httpd.server_close()


# --------------------------------------------------------------------------
# Streaming web app: progress, subtitles, and local media server
# --------------------------------------------------------------------------
ALLOWED_ORIGINS = {
    "https://movie.nickystore.my.id",
    "https://movie-cine-two.vercel.app",
    "http://127.0.0.1:8765",
    "http://localhost:8765",
}


def allowed_cors_origin(headers):
    origin = (headers.get("Origin") or "").strip()
    if origin in ALLOWED_ORIGINS:
        return origin
    host = (headers.get("Host") or "").strip().lower()
    if origin and host and origin == ("https://" + host):
        return origin
    return ""


def _send_json(handler, obj, status=200):
    body = json.dumps(obj, ensure_ascii=False).encode("utf-8")
    handler.send_response(status)
    handler.send_header("Content-Type", "application/json; charset=utf-8")
    handler.send_header("Content-Length", str(len(body)))
    handler.send_header("Cache-Control", "no-store")
    origin = allowed_cors_origin(handler.headers)
    if origin:
        handler.send_header("Access-Control-Allow-Origin", origin)
        handler.send_header("Vary", "Origin")
        handler.send_header("Access-Control-Allow-Headers", "Content-Type, Authorization")
        handler.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
    handler.end_headers()
    handler.wfile.write(body)


def srt_to_vtt(data):
    """Convert SRT bytes to a clean WebVTT document."""
    text = data.decode("utf-8-sig", errors="replace")
    text = text.replace("\r\n", "\n").replace("\r", "\n")
    text = re.sub(r"</?font[^>]*>", "", text)
    text = re.sub(r"\{\\an\d+\}", "", text)
    text = re.sub(r"(\d{2}:\d{2}:\d{2}),(\d{3})", r"\1.\2", text)
    return "WEBVTT\n\n" + text.strip() + "\n"


def subtitle_file(vod_id, episode):
    vod_id, episode = str(vod_id), int(episode)
    if vod_id == "659701755":
        path = SUBTITLE_DIR / "mr-robot-s01" / f"S01E{episode:02d}.srt"
        if path.exists():
            return path
    general = SUBTITLE_DIR / vod_id / f"E{episode:02d}.srt"
    return general if general.exists() else None


SUBF2M_BASE = "https://subf2m.co"
SUBF2M_UA = (
    "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 "
    "(KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
)


def ass_to_vtt(text):
    """Convert Advanced SubStation Alpha (.ass/.ssa) to WebVTT."""
    cues = []
    for line in text.replace("\r\n", "\n").replace("\r", "\n").split("\n"):
        if not line.lower().startswith("dialogue:"):
            continue
        parts = line.split(",", 9)
        if len(parts) < 10:
            continue
        start, end, body = parts[1].strip(), parts[2].strip(), parts[9]
        def _ts(val):
            m = re.match(r"(\d+):(\d{2}):(\d{2})[.:](\d{2})", val.strip())
            if not m:
                return None
            h, mi, s, cs = (int(x) for x in m.groups())
            return f"{h:02d}:{mi:02d}:{s:02d}.{cs:02d}0"
        v_start, v_end = _ts(start), _ts(end)
        if not v_start or not v_end:
            continue
        body = re.sub(r"\{[^}]*\}", "", body)
        body = body.replace("\\N", "\n").replace("\\n", "\n").replace("\\h", " ")
        body = re.sub(r"\\(?:pos|move|fad|fs|fn|bord|shad|blur|clip|iclip|p|an)[^\\]*", "", body)
        body = html_lib.unescape(body).strip()
        if body:
            cues.append(f"{v_start} --> {v_end}\n{body}")
    return "WEBVTT\n\n" + "\n\n".join(cues) + ("\n" if cues else "")


def title_season(name):
    """Split 'Black Clover - Season 5' into ('Black Clover', 5)."""
    raw = str(name or "").strip()
    m = re.search(r"\s*[-–:]?\s*(?:Season|Temporada)\s+(\d+)\s*$", raw, re.I)
    if m:
        base = raw[:m.start()].strip(" -–:")
        return base or raw, int(m.group(1))
    return raw, 1


def srt_bytes_to_vtt(data):
    text = data.decode("utf-8-sig", errors="replace")
    text = text.replace("\r\n", "\n").replace("\r", "\n")
    text = re.sub(r"</?font[^>]*>", "", text)
    text = re.sub(r"\{\\an\d+\}", "", text)
    text = re.sub(r"(\d{2}:\d{2}:\d{2}),(\d{3})", r"\1.\2", text)
    return "WEBVTT\n\n" + text.strip() + "\n"


def subtitle_text_to_vtt(filename, data):
    ext = filename.lower().rsplit(".", 1)[-1] if "." in filename else ""
    if ext in ("ass", "ssa"):
        return ass_to_vtt(data.decode("utf-8-sig", errors="replace"))
    if ext == "vtt":
        text = data.decode("utf-8-sig", errors="replace").strip()
        return text if text.startswith("WEBVTT") else "WEBVTT\n\n" + text + "\n"
    return srt_bytes_to_vtt(data)


def release_matches_episode(text, season, episode, season_page=False):
    """Score how well a subtitle release name matches a season/episode."""
    low = str(text or "").lower()
    # Explicit SxxEyy.
    for m in re.finditer(r"s(\d{1,2})[ ._-]*e(\d{1,3})", low):
        if int(m.group(1)) == season and int(m.group(2)) == episode:
            return 100
        return 0
    season_marker = re.search(rf"(?:\bs0*{season}\b|season[ ._-]*{season}\b)", low)
    if season > 1:
        has_other_season = re.search(r"\bs(\d{1,2})\b", low)
        if has_other_season and int(has_other_season.group(1)) != season:
            return 0
        # On a main title page, plain 'Title - 01' belongs to season 1.
        if not season_page and not season_marker:
            return 0
    # E01 / Ep01 / Episode 1 / - 01 style.
    patterns = (
        r"(?:^|[^a-z0-9])ep(?:isode)?[ ._-]*(\d{1,3})\b",
        r"(?:^|[^a-z0-9])e(\d{1,3})\b",
        r"[-_ ](\d{1,3})(?:\b|[^0-9]|$)",
    )
    for pat in patterns:
        for m in re.finditer(pat, low):
            v = int(m.group(1))
            if v == episode:
                # Avoid ranges such as E001-170.
                tail = low[m.end():m.end() + 5]
                if re.match(r"\s*[-~]\s*\d", tail):
                    continue
                return 70 if season <= 1 else 60
    # Season pack: S01 or 'Season 1' or 'Complete'.
    if season_marker and ("complete" in low or "batch" in low or "pack" in low):
        return 40
    if season == 1 and "complete" in low and "season" not in low:
        return 30
    return 0


def zip_pick_episode(content, season, episode):
    """Pick the SRT/ASS file for an episode from a subtitle zip archive."""
    try:
        zf = zipfile.ZipFile(io.BytesIO(content))
    except Exception:
        return None, None
    picked, best = None, 0
    for name in zf.namelist():
        if name.endswith("/") or name.lower().rsplit(".", 1)[-1] not in ("srt", "ass", "ssa", "vtt"):
            continue
        score = release_matches_episode(name.replace("_", "."), season, episode, season_page=True)
        # Episode-only file names inside a season pack (e.g. E01.srt, s1-01.ass).
        if score < 60:
            base = name.rsplit("/", 1)[-1].lower()
            m = re.search(rf"s(\d{{1,2}})[ ._-]*(\d{{1,3}})", base)
            if m and int(m.group(1)) == season and int(m.group(2)) == episode:
                score = 80
        if score > best:
            best, picked = score, name
    if not picked:
        files = [n for n in zf.namelist() if n.lower().rsplit(".", 1)[-1] in ("srt", "ass", "ssa", "vtt")]
        if len(files) == 1:
            picked = files[0]
    if not picked:
        return None, None
    return picked, zf.read(picked)


class ProgressStore:
    """Per-episode watch progress saved in the user config directory."""

    def __init__(self, path=PROGRESS_FILE):
        self.path = path
        self.lock = threading.Lock()
        self.data = self._load()

    def _load(self):
        try:
            value = json.loads(self.path.read_text())
            return value if isinstance(value, dict) else {}
        except Exception:
            return {}

    def _save(self):
        self.path.parent.mkdir(parents=True, exist_ok=True)
        tmp = self.path.with_suffix(".tmp")
        tmp.write_text(json.dumps(self.data, ensure_ascii=False, indent=2))
        tmp.replace(self.path)

    @staticmethod
    def _key(vod_id, episode):
        return f"{vod_id}:{int(episode)}"

    def all(self):
        with self.lock:
            return sorted(
                (dict(v) for v in self.data.values()),
                key=lambda v: v.get("updated", 0),
                reverse=True,
            )

    def get(self, vod_id, episode):
        with self.lock:
            value = self.data.get(self._key(vod_id, episode))
            return dict(value) if value else None

    def update(self, payload):
        vod_id = str(payload.get("vod_id") or "").strip()
        try:
            episode = int(payload.get("episode") or 0)
            position = max(0.0, float(payload.get("position") or 0))
            duration = max(0.0, float(payload.get("duration") or 0))
        except (TypeError, ValueError) as exc:
            raise ValueError("invalid progress values") from exc
        if not vod_id or episode < 1:
            raise ValueError("vod_id and episode are required")
        key = self._key(vod_id, episode)
        with self.lock:
            old = self.data.get(key) or {}
            if duration <= 0:
                duration = float(old.get("duration") or 0)
            if position > duration > 0:
                position = duration
            ended = bool(payload.get("completed")) or (
                duration > 0 and position >= max(0.0, duration - 20)
            )
            rec = {
                **old,
                "vod_id": vod_id,
                "episode": episode,
                "position": round(position, 2),
                "duration": round(duration, 2),
                "completed": ended,
                "updated": int(time.time()),
            }
            for field in ("vod_name", "pic", "episode_title"):
                if payload.get(field) is not None:
                    rec[field] = str(payload.get(field))
            self.data[key] = rec
            self._save()
            return dict(rec)


class CloudError(Exception):
    def __init__(self, message, status=400):
        super().__init__(message)
        self.status = status


def clean_progress(payload, old=None):
    """Validate and normalize one watch-progress record."""
    old = old or {}
    vod_id = str(payload.get("vod_id") or "").strip()[:64]
    if not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", vod_id or ""):
        raise ValueError("invalid vod_id")
    try:
        episode = int(payload.get("episode") or 0)
        position = float(payload.get("position") or 0)
        duration = float(payload.get("duration") or 0)
    except (TypeError, ValueError) as exc:
        raise ValueError("invalid progress values") from exc
    if not math.isfinite(position) or not math.isfinite(duration):
        raise ValueError("invalid progress values")
    position = max(0.0, min(position, 100000.0))
    duration = max(0.0, min(duration, 100000.0))
    if not vod_id or episode < 1 or episode > 100000:
        raise ValueError("vod_id and episode are required")
    if duration <= 0:
        old_duration = float(old.get("duration") or 0)
        duration = old_duration if math.isfinite(old_duration) and old_duration > 0 else 0.0
    if position > duration > 0:
        position = duration
    ended = bool(payload.get("completed")) or (
        duration > 0 and position >= max(0.0, duration - 20)
    )
    rec = {
        **old,
        "vod_id": vod_id,
        "episode": episode,
        "position": round(position, 2),
        "duration": round(duration, 2),
        "completed": ended,
        "updated": int(time.time()),
    }
    for field in ("vod_name", "pic", "episode_title"):
        if payload.get(field) is not None:
            value = str(payload.get(field))[:500]
            if field == "pic" and value and not re.match(r"^(https?://|/)", value, re.I):
                value = ""
            rec[field] = value
    return rec


class CloudStore:
    """Accounts and synced watch progress stored in Postgres (Supabase)."""

    USERNAME_RE = re.compile(r"^[A-Za-z0-9_.-]{3,24}$")
    SESSION_TTL = 60 * 60 * 24 * 60
    COLUMNS = ("vod_id", "episode", "position", "duration", "completed",
               "vod_name", "pic", "episode_title", "updated")

    def __init__(self):
        self._schema_ready = False
        self._lock = threading.Lock()

    POOLER_HOST = "aws-1-us-west-2.pooler.supabase.com"

    @classmethod
    def _url(cls):
        url = (
            os.environ.get("DATABASE_URL")
            or os.environ.get("SUPABASE_DB_URL")
            or os.environ.get("POSTGRES_URL")
            or ""
        ).strip()
        if not url:
            raise CloudError("Login cloud belum aktif. Isi DATABASE_URL di server.", 503)
        # Supabase direct host (db.<ref>.supabase.co) is IPv6-only and fails on
        # Vercel. Rewrite it to the IPv4 pooler automatically.
        try:
            parts = urllib.parse.urlsplit(url)
            host = parts.hostname or ""
            if host.startswith("db.") and host.endswith(".supabase.co"):
                ref = host[3:-len(".supabase.co")]
                auth = "postgres." + ref
                if parts.password is not None:
                    auth += ":" + parts.password
                port = parts.port or 5432
                netloc = auth + "@" + cls.POOLER_HOST + ":" + str(port)
                parts = parts._replace(netloc=netloc, query="sslmode=require")
                return urllib.parse.urlunsplit(parts)
        except Exception:
            pass
        return url

    def _connect(self):
        try:
            import psycopg2
            return psycopg2.connect(self._url(), connect_timeout=8, sslmode="require")
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Database login sedang tidak bisa dihubungi. Coba lagi.", 502) from exc

    def _prepare(self, cur):
        if self._schema_ready:
            return
        with self._lock:
            cur.execute("SELECT pg_advisory_xact_lock(774411)")
            cur.execute(
                "CREATE TABLE IF NOT EXISTS mc_users ("
                "id SERIAL PRIMARY KEY, username TEXT UNIQUE NOT NULL, "
                "pw_salt TEXT, pw_hash TEXT, email TEXT, google_sub TEXT, created_at BIGINT NOT NULL)"
            )
            cur.execute("ALTER TABLE mc_users ALTER COLUMN pw_salt DROP NOT NULL")
            cur.execute("ALTER TABLE mc_users ALTER COLUMN pw_hash DROP NOT NULL")
            cur.execute("ALTER TABLE mc_users ADD COLUMN IF NOT EXISTS email TEXT")
            cur.execute("ALTER TABLE mc_users ADD COLUMN IF NOT EXISTS google_sub TEXT")
            cur.execute(
                "CREATE UNIQUE INDEX IF NOT EXISTS mc_users_email_idx "
                "ON mc_users (lower(email)) WHERE email IS NOT NULL"
            )
            cur.execute(
                "CREATE UNIQUE INDEX IF NOT EXISTS mc_users_google_idx "
                "ON mc_users (google_sub) WHERE google_sub IS NOT NULL"
            )
            cur.execute(
                "CREATE TABLE IF NOT EXISTS mc_sessions ("
                "token TEXT PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES mc_users(id) ON DELETE CASCADE, "
                "created_at BIGINT NOT NULL, expires_at BIGINT NOT NULL)"
            )
            cur.execute(
                "CREATE TABLE IF NOT EXISTS mc_progress ("
                "user_id INTEGER NOT NULL REFERENCES mc_users(id) ON DELETE CASCADE, "
                "vod_id TEXT NOT NULL, episode INTEGER NOT NULL, "
                "position DOUBLE PRECISION NOT NULL DEFAULT 0, duration DOUBLE PRECISION NOT NULL DEFAULT 0, "
                "completed BOOLEAN NOT NULL DEFAULT FALSE, vod_name TEXT, pic TEXT, episode_title TEXT, "
                "updated BIGINT NOT NULL, PRIMARY KEY (user_id, vod_id, episode))"
            )
            cur.execute(
                "CREATE TABLE IF NOT EXISTS mc_auth_attempts ("
                "ip TEXT NOT NULL, attempted_at BIGINT NOT NULL)"
            )
            cur.execute(
                "CREATE INDEX IF NOT EXISTS mc_auth_attempts_ip_idx "
                "ON mc_auth_attempts (ip, attempted_at)"
            )
            cur.execute(
                "CREATE TABLE IF NOT EXISTS mc_chat ("
                "id BIGSERIAL PRIMARY KEY, "
                "user_id INTEGER NOT NULL REFERENCES mc_users(id) ON DELETE CASCADE, "
                "message TEXT NOT NULL, created_at BIGINT NOT NULL)"
            )
            cur.execute(
                "CREATE INDEX IF NOT EXISTS mc_chat_id_idx ON mc_chat (id)"
            )
            cur.execute(
                "CREATE TABLE IF NOT EXISTS mc_comments ("
                "id BIGSERIAL PRIMARY KEY, "
                "vod_id TEXT NOT NULL, episode INTEGER NOT NULL, "
                "user_id INTEGER NOT NULL REFERENCES mc_users(id) ON DELETE CASCADE, "
                "message TEXT NOT NULL, created_at BIGINT NOT NULL)"
            )
            cur.execute(
                "CREATE INDEX IF NOT EXISTS mc_comments_ep_idx "
                "ON mc_comments (vod_id, episode, id)"
            )
            self._schema_ready = True

    @staticmethod
    def _throttle_auth(cur, ip):
        """Shared login/register rate limit across server instances."""
        if not ip:
            return
        now = int(time.time())
        cur.execute("DELETE FROM mc_auth_attempts WHERE attempted_at < %s", (now - 3600,))
        cur.execute(
            "SELECT COUNT(*) FROM mc_auth_attempts WHERE ip = %s AND attempted_at > %s",
            (ip, now - 600),
        )
        if cur.fetchone()[0] >= 25:
            raise CloudError("Terlalu banyak percobaan masuk. Coba lagi beberapa menit.", 429)
        cur.execute(
            "INSERT INTO mc_auth_attempts (ip, attempted_at) VALUES (%s, %s)",
            (ip[:64], now),
        )

    @staticmethod
    def _hash_password(password, salt=None):
        salt_b = salt or secrets.token_bytes(16)
        digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt_b, 150000)
        return salt_b.hex(), digest.hex()

    CHAT_MAX_LEN = 280

    @staticmethod
    def _clean_chat_message(value):
        text = re.sub(r"[\x00-\x1f\x7f]+", " ", str(value or ""))
        text = re.sub(r"\s+", " ", text).strip()
        if not text:
            raise CloudError("Pesan tidak boleh kosong.")
        if len(text) > CloudStore.CHAT_MAX_LEN:
            raise CloudError(f"Pesan maksimal {CloudStore.CHAT_MAX_LEN} karakter.")
        return text

    def chat_messages(self, after_id=0):
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                if after_id and after_id > 0:
                    cur.execute(
                        "SELECT c.id, u.username, c.message, c.created_at FROM mc_chat c "
                        "JOIN mc_users u ON u.id = c.user_id WHERE c.id > %s "
                        "ORDER BY c.id ASC LIMIT 100",
                        (int(after_id),),
                    )
                    rows = cur.fetchall()
                else:
                    cur.execute(
                        "SELECT c.id, u.username, c.message, c.created_at FROM mc_chat c "
                        "JOIN mc_users u ON u.id = c.user_id ORDER BY c.id DESC LIMIT 60"
                    )
                    rows = list(reversed(cur.fetchall()))
            return [
                {"id": int(r[0]), "username": r[1], "message": r[2], "created_at": int(r[3])}
                for r in rows
            ]
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Chat sedang tidak bisa dihubungi. Coba lagi.", 502) from exc
        finally:
            conn.close()

    def chat_send(self, user_id, username, value):
        message = self._clean_chat_message(value)
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                now = int(time.time())
                cur.execute(
                    "SELECT COUNT(*) FROM mc_chat WHERE user_id = %s AND created_at > %s",
                    (user_id, now - 30),
                )
                if cur.fetchone()[0] >= 6:
                    raise CloudError("Terlalu cepat mengirim pesan. Tunggu sebentar.", 429)
                cur.execute(
                    "INSERT INTO mc_chat (user_id, message, created_at) VALUES (%s, %s, %s) "
                    "RETURNING id",
                    (user_id, message, now),
                )
                msg_id = cur.fetchone()[0]
                cur.execute(
                    "DELETE FROM mc_chat WHERE id <= (SELECT COALESCE(MAX(id), 0) - 1000 FROM mc_chat)"
                )
            return {"id": int(msg_id), "username": username, "message": message, "created_at": now}
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal mengirim pesan. Coba lagi.", 502) from exc
        finally:
            conn.close()

    COMMENT_MAX_LEN = 500

    @staticmethod
    def _clean_comment_message(value):
        text = re.sub(r"[\x00-\x1f\x7f]+", " ", str(value or ""))
        text = re.sub(r"\s+", " ", text).strip()
        if not text:
            raise CloudError("Komentar tidak boleh kosong.")
        if len(text) > CloudStore.COMMENT_MAX_LEN:
            raise CloudError(f"Komentar maksimal {CloudStore.COMMENT_MAX_LEN} karakter.")
        return text

    def comments_list(self, vod_id, episode):
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                cur.execute(
                    "SELECT c.id, u.username, c.message, c.created_at FROM mc_comments c "
                    "JOIN mc_users u ON u.id = c.user_id "
                    "WHERE c.vod_id = %s AND c.episode = %s ORDER BY c.id ASC LIMIT 150",
                    (vod_id, int(episode)),
                )
                rows = cur.fetchall()
            return [
                {"id": int(r[0]), "username": r[1], "message": r[2], "created_at": int(r[3])}
                for r in rows
            ]
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Komentar sedang tidak bisa dihubungi. Coba lagi.", 502) from exc
        finally:
            conn.close()

    def comment_add(self, user_id, username, vod_id, episode, value):
        message = self._clean_comment_message(value)
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                now = int(time.time())
                cur.execute(
                    "SELECT COUNT(*) FROM mc_comments WHERE user_id = %s AND created_at > %s",
                    (user_id, now - 30),
                )
                if cur.fetchone()[0] >= 5:
                    raise CloudError("Terlalu cepat mengirim komentar. Tunggu sebentar.", 429)
                cur.execute(
                    "INSERT INTO mc_comments (vod_id, episode, user_id, message, created_at) "
                    "VALUES (%s, %s, %s, %s, %s) RETURNING id",
                    (vod_id, int(episode), user_id, message, now),
                )
                cid = cur.fetchone()[0]
                cur.execute(
                    "DELETE FROM mc_comments WHERE vod_id = %s AND episode = %s AND id <= "
                    "(SELECT COALESCE(MAX(id), 0) - 500 FROM mc_comments WHERE vod_id = %s AND episode = %s)",
                    (vod_id, int(episode), vod_id, int(episode)),
                )
            return {"id": int(cid), "username": username, "message": message, "created_at": now}
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal mengirim komentar. Coba lagi.", 502) from exc
        finally:
            conn.close()

    @staticmethod
    def _clean_username(payload):
        username = str((payload or {}).get("username") or "").strip().lower()
        if not CloudStore.USERNAME_RE.match(username):
            raise CloudError("Nama pengguna 3-24 karakter: huruf, angka, titik, garis bawah, atau strip.")
        return username

    @staticmethod
    def _clean_password(payload):
        password = str((payload or {}).get("password") or "")
        if len(password) < 6 or len(password) > 128:
            raise CloudError("Kata sandi harus 6-128 karakter.")
        return password

    def _start_session(self, cur, user_id):
        token = secrets.token_urlsafe(32)
        now = int(time.time())
        cur.execute("DELETE FROM mc_sessions WHERE expires_at < %s", (now,))
        cur.execute(
            "INSERT INTO mc_sessions (token, user_id, created_at, expires_at) VALUES (%s, %s, %s, %s)",
            (token, user_id, now, now + self.SESSION_TTL),
        )
        return token

    def register(self, payload, ip=""):
        username = self._clean_username(payload)
        password = self._clean_password(payload)
        salt, digest = self._hash_password(password)
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                self._throttle_auth(cur, ip)
                try:
                    cur.execute(
                        "INSERT INTO mc_users (username, pw_salt, pw_hash, created_at) "
                        "VALUES (%s, %s, %s, %s) RETURNING id",
                        (username, salt, digest, int(time.time())),
                    )
                except Exception as exc:
                    if exc.__class__.__name__ == "UniqueViolation":
                        raise CloudError("Nama pengguna sudah dipakai. Coba nama lain.", 409) from exc
                    raise
                user_id = cur.fetchone()[0]
                token = self._start_session(cur, user_id)
            return {"token": token, "user": {"id": user_id, "username": username}}
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal membuat akun. Coba lagi.", 502) from exc
        finally:
            conn.close()

    def login(self, payload, ip=""):
        username = str((payload or {}).get("username") or "").strip().lower()
        password = str((payload or {}).get("password") or "")
        if not username or not password:
            raise CloudError("Isi nama pengguna dan kata sandi.")
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                self._throttle_auth(cur, ip)
                cur.execute(
                    "SELECT id, pw_salt, pw_hash FROM mc_users WHERE username = %s", (username,)
                )
                row = cur.fetchone()
                if not row:
                    raise CloudError("Nama pengguna atau kata sandi salah.", 401)
                user_id, salt, digest = row
                _, check = self._hash_password(password, bytes.fromhex(salt))
                if not hmac.compare_digest(check, digest):
                    raise CloudError("Nama pengguna atau kata sandi salah.", 401)
                token = self._start_session(cur, user_id)
            return {"token": token, "user": {"id": user_id, "username": username}}
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal masuk. Coba lagi.", 502) from exc
        finally:
            conn.close()

    def google_login(self, profile):
        sub = str((profile or {}).get("sub") or "").strip()
        email = str((profile or {}).get("email") or "").strip().lower()
        name = str((profile or {}).get("name") or "").strip()
        if not sub:
            raise CloudError("Login Google tidak mengembalikan identitas.", 400)
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                cur.execute("SELECT id, username FROM mc_users WHERE google_sub = %s", (sub,))
                row = cur.fetchone()
                if not row and email:
                    cur.execute("SELECT id, username FROM mc_users WHERE lower(email) = %s", (email,))
                    row = cur.fetchone()
                if row:
                    user_id, username = row
                    cur.execute(
                        "UPDATE mc_users SET google_sub = COALESCE(google_sub, %s), "
                        "email = COALESCE(email, %s) WHERE id = %s",
                        (sub, email or None, user_id),
                    )
                else:
                    source = (email.split("@")[0] if email else name).lower()
                    base = re.sub(r"[^a-z0-9_.-]", "", source) or "user"
                    base = base[:20]
                    if len(base) < 3:
                        base = (base + "user")[:20]
                    username = None
                    user_id = None
                    for attempt in range(8):
                        candidate = base if attempt == 0 else (base[:14] + "-" + secrets.token_hex(2))[:24]
                        try:
                            cur.execute("SAVEPOINT mc_user_insert")
                            cur.execute(
                                "INSERT INTO mc_users (username, email, google_sub, created_at) "
                                "VALUES (%s, %s, %s, %s) RETURNING id",
                                (candidate, email or None, sub, int(time.time())),
                            )
                            user_id = cur.fetchone()[0]
                            cur.execute("RELEASE SAVEPOINT mc_user_insert")
                            username = candidate
                            break
                        except Exception as exc:
                            if exc.__class__.__name__ == "UniqueViolation":
                                cur.execute("ROLLBACK TO SAVEPOINT mc_user_insert")
                                continue
                            raise
                    if user_id is None or username is None:
                        raise CloudError("Gagal membuat akun Google. Coba lagi.", 500)
                token = self._start_session(cur, user_id)
            return {"token": token, "user": {"id": user_id, "username": username}}
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal masuk dengan Google. Coba lagi.", 502) from exc
        finally:
            conn.close()

    def logout(self, token):
        if not token:
            return
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                cur.execute("DELETE FROM mc_sessions WHERE token = %s", (token,))
        except CloudError:
            raise
        except Exception:
            pass
        finally:
            conn.close()

    def session_user(self, token):
        if not token:
            raise CloudError("Belum masuk ke akun.", 401)
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                cur.execute(
                    "SELECT u.id, u.username FROM mc_sessions s "
                    "JOIN mc_users u ON u.id = s.user_id "
                    "WHERE s.token = %s AND s.expires_at > %s",
                    (token, int(time.time())),
                )
                row = cur.fetchone()
                if not row:
                    raise CloudError("Sesi berakhir. Silakan masuk lagi.", 401)
                return {"id": row[0], "username": row[1]}
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Database login sedang tidak bisa dihubungi. Coba lagi.", 502) from exc
        finally:
            conn.close()

    @staticmethod
    def _record(row):
        rec = dict(zip(CloudStore.COLUMNS, row))
        rec["completed"] = bool(rec.get("completed"))
        return rec

    def _all(self, cur, user_id):
        cur.execute(
            "SELECT " + ", ".join(self.COLUMNS) + " FROM mc_progress "
            "WHERE user_id = %s ORDER BY updated DESC LIMIT 200",
            (user_id,),
        )
        return [self._record(row) for row in cur.fetchall()]

    def progress_for_user(self, user_id):
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                return self._all(cur, user_id)
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal memuat riwayat dari cloud.", 502) from exc
        finally:
            conn.close()

    def _upsert(self, cur, user_id, payload):
        vod_id = str((payload or {}).get("vod_id") or "").strip()[:64]
        try:
            episode = int((payload or {}).get("episode") or 0)
        except (TypeError, ValueError):
            raise ValueError("invalid progress values")
        cur.execute(
            "SELECT " + ", ".join(self.COLUMNS) + " FROM mc_progress "
            "WHERE user_id = %s AND vod_id = %s AND episode = %s",
            (user_id, vod_id, episode),
        )
        row = cur.fetchone()
        old = self._record(row) if row else None
        rec = clean_progress(payload, old)
        cur.execute(
            "INSERT INTO mc_progress (user_id, vod_id, episode, position, duration, completed, "
            "vod_name, pic, episode_title, updated) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s) "
            "ON CONFLICT (user_id, vod_id, episode) DO UPDATE SET "
            "position = EXCLUDED.position, duration = EXCLUDED.duration, "
            "completed = EXCLUDED.completed, "
            "vod_name = COALESCE(EXCLUDED.vod_name, mc_progress.vod_name), "
            "pic = COALESCE(EXCLUDED.pic, mc_progress.pic), "
            "episode_title = COALESCE(EXCLUDED.episode_title, mc_progress.episode_title), "
            "updated = EXCLUDED.updated WHERE EXCLUDED.updated >= mc_progress.updated RETURNING "
            + ", ".join(self.COLUMNS),
            (user_id, rec["vod_id"], rec["episode"], rec["position"], rec["duration"],
             rec["completed"], rec.get("vod_name"), rec.get("pic"), rec.get("episode_title"),
             rec["updated"]),
        )
        saved = cur.fetchone()
        if saved:
            return self._record(saved)
        return old or rec

    def progress_update(self, user_id, payload):
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                return self._upsert(cur, user_id, payload)
        except (CloudError, ValueError):
            raise
        except Exception as exc:
            raise CloudError("Gagal menyimpan progres ke cloud.", 502) from exc
        finally:
            conn.close()

    def progress_sync(self, user_id, items):
        if not isinstance(items, list):
            raise CloudError("Format riwayat tidak valid.")
        items = [item for item in items[:500] if isinstance(item, dict)]
        conn = self._connect()
        try:
            with conn, conn.cursor() as cur:
                self._prepare(cur)
                for item in items:
                    try:
                        self._upsert(cur, user_id, item)
                    except (ValueError, TypeError):
                        continue
                return self._all(cur, user_id)
        except CloudError:
            raise
        except Exception as exc:
            raise CloudError("Gagal menyinkronkan riwayat.", 502) from exc
        finally:
            conn.close()


class WebApp:
    """Local streaming UI server with HLS signing, progress, and subtitles."""

    STATIC_FILES = {
        "/": ("index.html", "text/html; charset=utf-8"),
        "/app.js": ("app.js", "application/javascript; charset=utf-8"),
        "/style.css": ("style.css", "text/css; charset=utf-8"),
                    "/hls.min.js": ("hls.min.js", "application/javascript; charset=utf-8"),
        "/auth-return.js": ("auth-return.js", "application/javascript; charset=utf-8"),
        "/logo.svg": ("logo.svg", "image/svg+xml; charset=utf-8"),
        "/favicon.svg": ("favicon.svg", "image/svg+xml; charset=utf-8"),
    }

    def __init__(self, host="127.0.0.1", port=8765):
        self.host = host
        self.port = port
        self.client = Client()
        self.progress = ProgressStore()
        self.cloud = CloudStore()
        self.streams = {}
        self.stream_lock = threading.Lock()
        self.subtitle_cache = {}
        self.subtitle_misses = {}
        self.auth_attempts = {}
        self.api_lock = threading.Lock()
        self.ws_key = derive_ws_key()
        self.httpd = None

    STREAM_TOKEN_TTL = 24 * 3600
    IMAGE_TOKEN_TTL = None  # image tokens do not expire (history thumbnails stay valid)

    def _img(self, url):
        return "/api/image?t=" + self._seal("image", url, self.IMAGE_TOKEN_TTL) if url else ""

    def _normalize(self, videos):
        out = []
        for v in videos:
            out.append(
                {
                    "id": str(v.get("id")),
                    "name": v.get("name") or "?",
                    "year": str(v.get("year") or ""),
                    "pic": self._img(v.get("pic") or ""),
                }
            )
        return out

    @staticmethod
    def _stream_secret():
        """Stable secret for signed stream tokens (works across instances)."""
        value = os.environ.get("MOVIECINE_TOKEN_SECRET")
        if not value:
            value = derive_ws_key()
        return value.encode()

    @classmethod
    def _token_key(cls, purpose):
        return hashlib.sha256(cls._stream_secret() + b":" + purpose.encode()).digest()

    @classmethod
    def _seal(cls, purpose, value, ttl):
        """Encrypt a value into an opaque, expiring token (AES-GCM)."""
        expires = 0 if ttl is None else int(time.time()) + int(ttl)
        body = json.dumps({"v": value, "e": expires}, separators=(",", ":")).encode()
        cipher = AES.new(cls._token_key(purpose), AES.MODE_GCM, nonce=secrets.token_bytes(12))
        ct, tag = cipher.encrypt_and_digest(body)
        return base64.urlsafe_b64encode(cipher.nonce + tag + ct).rstrip(b"=").decode()

    @classmethod
    def _open(cls, purpose, token):
        """Decrypt and validate a sealed token. Returns None when invalid or expired."""
        if not token or len(token) > 4096:
            return None
        try:
            raw = base64.urlsafe_b64decode(token + "=" * (-len(token) % 4))
            if len(raw) < 29:
                return None
            nonce, tag, ct = raw[:12], raw[12:28], raw[28:]
            cipher = AES.new(cls._token_key(purpose), AES.MODE_GCM, nonce=nonce)
            data = json.loads(cipher.decrypt_and_verify(ct, tag).decode("utf-8"))
            expires = int(data.get("e") or 0)
            if expires and expires < int(time.time()):
                return None
            value = data.get("v")
            return value if isinstance(value, str) else None
        except Exception:
            return None

    @classmethod
    def _sign_oauth_state(cls, app_flag, redirect_uri=""):
        data = {
            "n": secrets.token_urlsafe(12),
            "a": bool(app_flag),
            "r": redirect_uri,
            "t": int(time.time()),
        }
        payload = base64.urlsafe_b64encode(
            json.dumps(data, separators=(",", ":")).encode()
        ).rstrip(b"=").decode()
        sig = hmac.new(cls._token_key("oauth_state"), payload.encode(), hashlib.sha256).hexdigest()[:32]
        return payload + "." + sig

    @classmethod
    def _read_oauth_state(cls, state):
        if not state or "." not in state:
            return None
        payload, _, sig = state.rpartition(".")
        expected = hmac.new(cls._token_key("oauth_state"), payload.encode(), hashlib.sha256).hexdigest()[:32]
        if not hmac.compare_digest(sig, expected):
            return None
        try:
            data = json.loads(base64.urlsafe_b64decode(payload + "=" * (-len(payload) % 4)))
        except Exception:
            return None
        if int(data.get("t") or 0) < int(time.time()) - 600:
            return None
        return data

    @staticmethod
    def _google_config():
        client_id = os.environ.get("GOOGLE_CLIENT_ID", "").strip().strip("\"'")
        client_secret = os.environ.get("GOOGLE_CLIENT_SECRET", "").strip().strip("\"'")
        # Tolerate a secret pasted twice (common copy/paste mistake).
        half = len(client_secret) // 2
        if half >= 10 and len(client_secret) % 2 == 0 and client_secret[:half] == client_secret[half:]:
            client_secret = client_secret[:half]
        if not client_id or not client_secret:
            raise CloudError(
                "Login Google belum aktif. Isi GOOGLE_CLIENT_ID dan GOOGLE_CLIENT_SECRET di server.",
                503,
            )
        return client_id, client_secret

    @staticmethod
    def _request_origin(handler):
        host = handler.headers.get("Host") or "127.0.0.1:8765"
        proto = handler.headers.get("X-Forwarded-Proto") or (
            "http" if host.startswith(("127.0.0.1", "localhost")) else "https"
        )
        return f"{proto}://{host}"

    @classmethod
    def _redirect(cls, handler, location):
        handler.send_response(302)
        handler.send_header("Location", location)
        handler.send_header("Cache-Control", "no-store")
        handler.send_header("Content-Length", "0")
        handler.end_headers()

    @staticmethod
    def _app_return_page(handler, params):
        """Page shown in the system browser that hands the session to the APK."""
        deep_link = "moviecine://auth?" + urllib.parse.urlencode(params)
        error = params.get("error")
        title = "Login gagal" if error else "Login berhasil"
        message = error or "Kembali ke aplikasi MovieCine..."
        safe_link = html_lib.escape(deep_link, quote=True)
        safe_title = html_lib.escape(str(title), quote=True)
        safe_message = html_lib.escape(str(message), quote=True)
        html = (
            "<!doctype html><html lang=\"id\"><head><meta charset=\"utf-8\">"
            "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
            f"<title>{safe_title}</title><style>"
            "body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;"
            "background:#08080c;color:#f5f5f7;font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif;padding:24px}"
            ".card{max-width:380px;width:100%;padding:26px 22px;border-radius:22px;text-align:center;"
            "background:rgba(26,6,10,.65);border:1px solid rgba(255,255,255,.2);box-shadow:0 18px 45px rgba(0,0,0,.45)}"
            "h1{margin:0 0 8px;font-size:1.35rem}p{margin:0 0 18px;color:#b9b9c9;line-height:1.5}"
            "a{display:inline-block;padding:12px 20px;border-radius:999px;text-decoration:none;font-weight:800;"
            "color:#fff;background:linear-gradient(135deg,#ff5661,#e50914 52%,#9e060f)}"
            f"</style></head><body data-link=\"{safe_link}\"><div class=\"card\">"
            f"<h1>{safe_title}</h1><p>{safe_message}</p>"
            f"<a href=\"{safe_link}\">Buka Aplikasi MovieCine</a>"
            "<script src=\"/auth-return.js\"></script>"
            "</div></body></html>"
        ).encode("utf-8")
        handler.send_response(200)
        handler.send_header("Content-Type", "text/html; charset=utf-8")
        handler.send_header("Content-Length", str(len(html)))
        handler.send_header("Cache-Control", "no-store")
        handler.end_headers()
        handler.wfile.write(html)

    def google_start(self, handler, query):
        app_flag = (query.get("app") or [""])[0] == "1"
        try:
            client_id, _ = self._google_config()
            redirect_uri = os.environ.get("GOOGLE_REDIRECT_URI", "").strip() or (
                self._request_origin(handler) + "/api/auth/google/callback"
            )
            params = {
                "client_id": client_id,
                "redirect_uri": redirect_uri,
                "response_type": "code",
                "scope": "openid email profile",
                "state": self._sign_oauth_state(app_flag, redirect_uri),
                "prompt": "select_account",
                "access_type": "online",
            }
            self._redirect(handler, GOOGLE_AUTH_URL + "?" + urllib.parse.urlencode(params))
        except CloudError as exc:
            if app_flag:
                self._app_return_page(handler, {"error": str(exc)})
            else:
                self._redirect(handler, "/#auth_error=" + urllib.parse.quote(str(exc)))

    def google_callback(self, handler, query):
        state = self._read_oauth_state((query.get("state") or [""])[0])
        app_flag = bool(state and state.get("a"))

        def fail(message):
            if app_flag:
                self._app_return_page(handler, {"error": message})
            else:
                self._redirect(handler, "/#auth_error=" + urllib.parse.quote(message))

        if not state:
            fail("Sesi login Google kedaluwarsa. Coba lagi.")
            return
        if (query.get("error") or [""])[0]:
            fail("Login Google dibatalkan.")
            return
        code = (query.get("code") or [""])[0]
        if not code:
            fail("Kode login Google tidak ada.")
            return
        try:
            client_id, client_secret = self._google_config()
            redirect_uri = (state.get("r") or "").strip() or os.environ.get("GOOGLE_REDIRECT_URI", "").strip() or (
                self._request_origin(handler) + "/api/auth/google/callback"
            )
            token_resp = requests.post(
                GOOGLE_TOKEN_URL,
                data={
                    "client_id": client_id,
                    "client_secret": client_secret,
                    "code": code,
                    "grant_type": "authorization_code",
                    "redirect_uri": redirect_uri,
                },
                timeout=20,
            )
            if token_resp.status_code != 200:
                detail = ""
                try:
                    err = token_resp.json()
                    detail = str(err.get("error_description") or err.get("error") or "")
                except Exception:
                    detail = (token_resp.text or "").strip()[:160]
                print(
                    "Google token exchange failed",
                    token_resp.status_code,
                    token_resp.text[:300],
                    flush=True,
                )
                message = "Gagal memverifikasi login Google"
                if detail:
                    message += ": " + detail[:160]
                raise CloudError(message, 502)
            access_token = token_resp.json().get("access_token")
            if not access_token:
                raise CloudError("Gagal memverifikasi login Google: token akses tidak ada.", 502)
            info_resp = requests.get(
                GOOGLE_USERINFO_URL,
                headers={"Authorization": "Bearer " + access_token},
                timeout=20,
            )
            if info_resp.status_code != 200:
                raise CloudError("Gagal membaca profil Google.", 502)
            profile_info = info_resp.json()
            if profile_info.get("email") and profile_info.get("email_verified") not in (True, "true"):
                raise CloudError("Email Google belum terverifikasi. Verifikasi dulu lalu coba lagi.", 403)
            result = self.cloud.google_login(profile_info)
            token = result["token"]
            username = result["user"]["username"]
            if app_flag:
                self._app_return_page(handler, {"token": token, "username": username})
            else:
                self._redirect(
                    handler,
                    "/#auth_token=" + urllib.parse.quote(token) + "&auth_user=" + urllib.parse.quote(username),
                )
        except CloudError as exc:
            fail(str(exc))
        except Exception:
            fail("Login Google gagal. Coba lagi.")

    def _register_stream(self, vod_id, episode, url):
        """Stateless encrypted token: the upstream URL is never visible to the client."""
        return self._seal("stream", url, self.STREAM_TOKEN_TTL)

    def _get_stream(self, token):
        url = self._open("stream", token)
        if not url or not url.startswith(("http://", "https://")):
            return None
        return {"url": url, "base": url.split("?", 1)[0].rsplit("/", 1)[0]}

    def api_home(self):
        with self.api_lock:
            hot = self.client.hot_search()
            try:
                channels = self.client.channels()
            except Exception:
                channels = []
        hot = self._normalize(hot)
        chans = [
            {"id": str(ch.get("id")), "name": ch.get("channel_name") or str(ch.get("id"))}
            for ch in channels
        ]
        return {
            "featured": hot[0] if hot else None,
            "hot": hot,
            "channels": chans,
            "continue": self.progress.all(),
        }

    HOME_SECTIONS = (
        ("rilis-2025", "Rilis 2025", "2025"),
        ("rilis-2024", "Rilis 2024", "2024"),
        ("action", "Action & Petualangan", "action"),
        ("horror", "Horor & Misteri", "horror"),
        ("drama", "Drama & Komedi", "drama"),
        ("romantis", "Romantis", "love"),
        ("anime", "Anime", "anime"),
    )

    def api_sections(self):
        """Extra home rows: every channel plus curated keyword searches."""
        now = time.time()
        with self.stream_lock:
            cached = self.__dict__.get("_sections_cache")
            if cached and now - cached[0] < 120:
                return cached[1]
        sections = []
        with self.api_lock:
            try:
                channels = self.client.channels()
            except Exception:
                channels = []
            for ch in channels:
                cid = str(ch.get("id") or "")
                name = ch.get("channel_name") or cid
                if not cid:
                    continue
                try:
                    modules = self.client.channel_info(cid, page=1, size=24)
                    videos = self.client.videos_from_modules(modules)
                except Exception:
                    continue
                items = self._normalize(videos)
                if items:
                    sections.append({"id": "channel-" + cid, "name": name, "items": items})
            for sid, title, keyword in self.HOME_SECTIONS:
                try:
                    videos = self.client.search(keyword)
                except Exception:
                    continue
                items = self._normalize(videos)
                if items:
                    sections.append(
                        {"id": sid, "name": title, "items": items, "keyword": keyword}
                    )
        result = {"sections": sections}
        with self.stream_lock:
            self.__dict__["_sections_cache"] = (now, result)
        return result

    ANIME_KEYWORDS = (
        "anime",
        "isekai",
        "one piece",
        "naruto",
        "jujutsu kaisen",
        "demon slayer",
        "attack on titan",
        "solo leveling",
        "spy x family",
        "dandadan",
    )

    def api_anime(self):
        now = time.time()
        with self.stream_lock:
            cached = self.__dict__.get("_anime_cache")
            if cached and now - cached[0] < 120:
                return cached[1]
        items, seen = [], set()

        def add(videos):
            for item in self._normalize(videos):
                if item["id"] in seen:
                    continue
                seen.add(item["id"])
                items.append(item)

        with self.api_lock:
            try:
                channels = self.client.channels()
            except Exception:
                channels = []
            for ch in channels:
                if "anime" not in str(ch.get("channel_name") or "").lower():
                    continue
                try:
                    modules = self.client.channel_info(str(ch.get("id")), page=1, size=24)
                    add(self.client.videos_from_modules(modules))
                except Exception:
                    pass
            for keyword in self.ANIME_KEYWORDS:
                try:
                    add(self.client.search(keyword))
                except Exception:
                    continue
        result = {"items": items}
        with self.stream_lock:
            self.__dict__["_anime_cache"] = (now, result)
        return result

    MOVIE_KEYWORDS = (
        "film",
        "movie",
        "action",
        "thriller",
        "2025",
        "2024",
        "romance",
        "crime",
        "adventure",
        "horror",
    )

    def api_movies(self):
        now = time.time()
        with self.stream_lock:
            cached = self.__dict__.get("_movies_cache")
            if cached and now - cached[0] < 120:
                return cached[1]
        items, seen = [], set()

        def add(videos):
            for item in self._normalize(videos):
                if item["id"] in seen:
                    continue
                seen.add(item["id"])
                items.append(item)

        with self.api_lock:
            try:
                channels = self.client.channels()
            except Exception:
                channels = []
            for ch in channels:
                name = str(ch.get("channel_name") or "").lower()
                if "movie" not in name and "film" not in name:
                    continue
                try:
                    modules = self.client.channel_info(str(ch.get("id")), page=1, size=24)
                    add(self.client.videos_from_modules(modules))
                except Exception:
                    pass
            for keyword in self.MOVIE_KEYWORDS:
                try:
                    add(self.client.search(keyword))
                except Exception:
                    continue
        result = {"items": items}
        with self.stream_lock:
            self.__dict__["_movies_cache"] = (now, result)
        return result

    def api_search(self, keyword):
        with self.api_lock:
            videos = self.client.search(keyword)
        return {"items": self._normalize(videos)}

    def api_channel(self, channel_id, page=1):
        with self.api_lock:
            modules = self.client.channel_info(channel_id, page=page, size=24)
            videos = self.client.videos_from_modules(modules)
        return {"items": self._normalize(videos)}

    def api_detail(self, vod_id):
        with self.api_lock:
            d = self.client.detail(vod_id)
        vid = str(d.get("id") or vod_id)
        eps = []
        for idx, ep in enumerate(d.get("vod_collection") or [], start=1):
            url = ep.get("vod_url")
            if not url:
                continue
            number = len(eps) + 1
            token = self._register_stream(vid, number, url)
            sub = subtitle_file(vid, number)
            eps.append(
                {
                    "episode": number,
                    "title": str(ep.get("title") or number),
                    "duration": ep.get("duration") or "",
                    "duration_seconds": int(ep.get("vod_duration") or 0),
                    "stream": f"/stream/{token}/playlist.m3u8",
                    "subtitle": f"/api/subtitle/{vid}/{number}.vtt",
                    "progress": self.progress.get(vid, number),
                }
            )
        series = []
        for item in d.get("series_info") or []:
            series.append(
                {
                    "id": str(item.get("vod_id")),
                    "name": item.get("series") or "",
                    "default": bool(item.get("default")),
                }
            )
        return {
            "id": vid,
            "name": d.get("vod_name") or "?",
            "pic": self._img(d.get("vod_pic") or ""),
            "year": str(d.get("vod_year") or ""),
            "rating": d.get("vod_douban_score") or "",
            "tag": d.get("vod_tag") or "",
            "blurb": d.get("vod_blurb") or "",
            "actor": d.get("vod_actor") or "",
            "director": d.get("vod_director") or "",
            "area": d.get("vod_area") or "",
            "series": series,
            "episodes": eps,
        }

    def _serve_playlist(self, handler, entry):
        try:
            resp = requests.get(
                sign_stream_url(entry["url"], self.ws_key),
                headers={"User-Agent": "Mozi"},
                timeout=20,
            )
            if resp.status_code != 200:
                handler.send_error(502, "playlist upstream returned %d" % resp.status_code)
                return
            lines = []
            for line in resp.text.splitlines():
                item = line.strip()
                if not item or item.startswith("#"):
                    lines.append(line)
                else:
                    parsed = urllib.parse.urlsplit(item)
                    if item.startswith(("http://", "https://", "/")):
                        rel = parsed.path.rsplit("/", 1)[-1]
                        if parsed.query:
                            rel += "?" + parsed.query
                    else:
                        rel = item
                    lines.append("seg/" + rel)
            body = ("\n".join(lines) + "\n").encode("utf-8")
            handler.send_response(200)
            handler.send_header("Content-Type", "application/vnd.apple.mpegurl")
            handler.send_header("Content-Length", str(len(body)))
            handler.send_header("Cache-Control", "no-store")
            handler.end_headers()
            handler.wfile.write(body)
        except Exception:
            try:
                handler.send_error(502, "playlist error")
            except Exception:
                pass

    def _serve_segment(self, handler, entry, rel, query):
        if not rel or ".." in rel or rel.startswith(("/", "\\")) or "\\" in rel:
            handler.send_error(404)
            return
        if len(query or "") > 1024:
            handler.send_error(414)
            return
        upstream = entry["base"] + "/" + rel
        if query:
            upstream += "?" + query
        headers = {"User-Agent": "Mozi"}
        if handler.headers.get("Range"):
            headers["Range"] = handler.headers["Range"]
        resp = None
        try:
            resp = requests.get(
                sign_stream_url(upstream, self.ws_key),
                headers=headers,
                stream=True,
                timeout=30,
            )
            if resp.status_code >= 400:
                handler.send_error(502, "segment upstream returned %d" % resp.status_code)
                return
            handler.send_response(resp.status_code)
            handler.send_header("Content-Type", "video/mp2t")
            handler.send_header("Accept-Ranges", "bytes")
            for name in ("Content-Length", "Content-Range"):
                if name in resp.headers:
                    handler.send_header(name, resp.headers[name])
            handler.end_headers()
            for chunk in resp.iter_content(64 * 1024):
                if chunk:
                    handler.wfile.write(chunk)
        except (BrokenPipeError, ConnectionResetError):
            pass
        except Exception:
            try:
                handler.send_error(502, "segment error")
            except Exception:
                pass
        finally:
            if resp is not None:
                resp.close()

    def _serve_image(self, handler, url):
        parsed = urllib.parse.urlsplit(url)
        host = parsed.hostname or ""
        if parsed.scheme not in ("http", "https") or not (
            host == "q2w7.com" or host.endswith(".q2w7.com")
        ):
            handler.send_error(403)
            return
        try:
            resp = requests.get(url, headers={"User-Agent": "Mozi"}, timeout=20)
            if resp.status_code != 200:
                handler.send_error(502)
                return
            body = resp.content
            handler.send_response(200)
            handler.send_header(
                "Content-Type", resp.headers.get("Content-Type", "image/jpeg")
            )
            handler.send_header("Content-Length", str(len(body)))
            handler.send_header("Cache-Control", "public, max-age=86400")
            handler.end_headers()
            handler.wfile.write(body)
        except Exception:
            try:
                handler.send_error(502)
            except Exception:
                pass

    def _fetch_subf2m(self, url, referer=None, timeout=20, retries=2, params=None):
        headers = {"User-Agent": SUBF2M_UA, "Accept-Language": "id-ID,id;q=0.9,en;q=0.8"}
        if referer:
            headers["Referer"] = referer
        last_resp = None
        last_exc = None
        for attempt in range(max(1, retries)):
            try:
                resp = requests.get(url, headers=headers, params=params, timeout=timeout)
            except Exception as exc:
                last_exc = exc
            else:
                if resp.status_code not in (429, 500, 502, 503, 504):
                    return resp
                last_resp = resp
            if attempt + 1 < retries:
                time.sleep(0.4 * (attempt + 1))
        if last_resp is not None:
            return last_resp
        raise last_exc

    def _remote_subtitle(self, vod_id, episode, title):
        """Find Indonesian subtitles from Subf2m for an episode (cached in memory)."""
        cache_key = (str(vod_id), int(episode))
        if cache_key in self.subtitle_cache:
            return self.subtitle_cache[cache_key]
        missed_at = self.subtitle_misses.get(cache_key)
        if missed_at is not None and time.time() - missed_at < 30:
            return None
        base_title, season = title_season(title)
        try:
            sr = self._fetch_subf2m(
                SUBF2M_BASE + "/subtitles/searchbytitle",
                params={"query": base_title},
                timeout=12,
                retries=2,
            )
        except Exception:
            return None
        if sr.status_code != 200:
            return None

        links = re.findall(
            r"<div class=\"title\">\s*<a href=\"(/subtitles/[^\"]+)\"[^>]*>([^<]+)</a>",
            sr.text,
        )

        def _title_score(label):
            low = label.lower()
            score = 0
            if base_title.lower() in low:
                score += 10
            if season > 1 and (f"season {season}" in low or f"s{season}" in low):
                score += 50
            elif season == 1 and ("season 1" in low or "season" not in low):
                score += 20
            return score

        candidates = sorted(
            [(s, html_lib.unescape(lab).strip()) for s, lab in links],
            key=lambda item: _title_score(item[1]),
            reverse=True,
        )
        candidates = [c for c in candidates if _title_score(c[1]) > 0][:4]

        deadline = time.time() + 45
        picked_entries = []
        for slug_path, label in candidates:
            if time.time() > deadline:
                break
            for page in (1, 2):
                if time.time() > deadline:
                    break
                try:
                    page_resp = self._fetch_subf2m(
                        f"{SUBF2M_BASE}{slug_path}/indonesian",
                        timeout=10,
                    ) if page == 1 else self._fetch_subf2m(
                        f"{SUBF2M_BASE}{slug_path}/indonesian?page={page}",
                        timeout=10,
                    )
                except Exception:
                    break
                if page_resp.status_code != 200:
                    break
                chunks = page_resp.text.split("<li class='item")[1:]
                if not chunks:
                    break
                for chunk in chunks:
                    m_link = re.search(r"href=['\"](/subtitles/[^'\"]+/\d+)['\"]", chunk)
                    if not m_link:
                        continue
                    m_name = re.search(
                        r"<ul class=['\"]scrolllist['\"]>\s*<li>(.*?)</li>", chunk, re.S
                    )
                    rel_name = ""
                    if m_name:
                        rel_name = re.sub(r"<[^>]+>", " ", m_name.group(1))
                        rel_name = html_lib.unescape(re.sub(r"\s+", " ", rel_name)).strip()
                    slug_label = f"{slug_path} {label}".lower()
                    season_page = bool(
                        re.search(rf"season[ ._-]*{season}\b", slug_label)
                        or re.search(rf"-s0*{season}(?:\b|-)", slug_label)
                    )
                    score = release_matches_episode(rel_name, season, episode, season_page=season_page)
                    if score > 0:
                        picked_entries.append((score, m_link.group(1), rel_name))
                if len(picked_entries) >= 6:
                    break

        picked_entries.sort(key=lambda item: item[0], reverse=True)
        for score, link_path, rel_name in picked_entries[:6]:
            if time.time() > deadline:
                return None
            referer = SUBF2M_BASE + link_path
            try:
                dl = self._fetch_subf2m(referer + "/download", referer=referer, timeout=12, retries=2)
            except Exception:
                continue
            if dl.status_code != 200 or not dl.content:
                continue
            content = dl.content
            if content[:2] == b"PK":
                fname, data = zip_pick_episode(content, season, episode)
                if not data:
                    continue
                vtt = subtitle_text_to_vtt(fname, data)
            else:
                ctype = (dl.headers.get("Content-Type") or "").lower()
                if "html" in ctype:
                    continue
                vtt = subtitle_text_to_vtt("sub.srt", content)
            if vtt and len(vtt) > 30:
                self.subtitle_cache[cache_key] = vtt
                self.subtitle_misses.pop(cache_key, None)
                while len(self.subtitle_cache) > 200:
                    self.subtitle_cache.pop(next(iter(self.subtitle_cache)))
                return vtt
        self.subtitle_misses[cache_key] = time.time()
        while len(self.subtitle_misses) > 500:
            self.subtitle_misses.pop(next(iter(self.subtitle_misses)))
        return None

    def _serve_subtitle(self, handler, vod_id, episode):
        body = None
        path = subtitle_file(vod_id, episode)
        if path:
            body = srt_to_vtt(path.read_bytes()).encode("utf-8")
        else:
            try:
                with self.api_lock:
                    detail = self.client.detail(vod_id)
                title = detail.get("vod_name") or ""
                vtt = self._remote_subtitle(vod_id, episode, title)
            except Exception:
                vtt = None
            if vtt:
                body = vtt.encode("utf-8")
        if not body:
            handler.send_response(404)
            handler.send_header("Content-Type", "text/plain; charset=utf-8")
            handler.send_header("Content-Length", "0")
            handler.send_header("Cache-Control", "no-store")
            handler.end_headers()
            return
        handler.send_response(200)
        handler.send_header("Content-Type", "text/vtt; charset=utf-8")
        handler.send_header("Content-Length", str(len(body)))
        handler.send_header("Cache-Control", "public, max-age=86400")
        handler.end_headers()
        handler.wfile.write(body)

    @staticmethod
    def _token(handler):
        raw = handler.headers.get("Authorization") or ""
        if raw[:7].lower() == "bearer ":
            return raw[7:].strip()
        return ""

    def handle_get(self, handler):
        parts = urllib.parse.urlsplit(handler.path)
        path = parts.path
        query = urllib.parse.parse_qs(parts.query)

        if path in self.STATIC_FILES:
            name, ctype = self.STATIC_FILES[path]
            file_path = WEB_DIR / name
            if not file_path.exists():
                handler.send_error(404)
                return
            body = file_path.read_bytes()
            handler.send_response(200)
            handler.send_header("Content-Type", ctype)
            handler.send_header("Content-Length", str(len(body)))
            handler.send_header(
                "Cache-Control", "no-cache" if name in ("index.html", "app.js", "style.css")
                else "public, max-age=86400"
            )
            handler.end_headers()
            handler.wfile.write(body)
            return

        if path == "/favicon.ico":
            handler.send_response(204)
            handler.end_headers()
            return

        try:
            if path == "/api/home":
                _send_json(handler, self.api_home())
            elif path == "/api/sections":
                _send_json(handler, self.api_sections())
            elif path == "/api/anime":
                _send_json(handler, self.api_anime())
            elif path == "/api/movies":
                _send_json(handler, self.api_movies())
            elif path == "/api/search":
                keyword = (query.get("q") or [""])[0].strip()[:100]
                if not keyword:
                    _send_json(handler, {"items": []})
                else:
                    _send_json(handler, self.api_search(keyword))
            elif path == "/api/channel":
                cid = (query.get("id") or [""])[0].strip()[:64]
                if not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", cid or ""):
                    _send_json(handler, {"error": "invalid channel"}, 400)
                    return
                try:
                    page = int((query.get("page") or ["1"])[0])
                except ValueError:
                    page = 1
                page = max(1, min(page, 1000))
                _send_json(handler, self.api_channel(cid, page=page))
            elif path == "/api/detail":
                vid = (query.get("id") or [""])[0].strip()
                if not vid:
                    _send_json(handler, {"error": "missing id"}, 400)
                elif not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", vid):
                    _send_json(handler, {"error": "invalid id"}, 400)
                else:
                    _send_json(handler, self.api_detail(vid))
            elif path == "/api/auth/google/start":
                self.google_start(handler, query)
            elif path == "/api/auth/google/callback":
                self.google_callback(handler, query)
            elif path == "/api/auth/me":
                user = self.cloud.session_user(self._token(handler))
                _send_json(handler, {"user": user})
            elif path == "/api/chat":
                try:
                    after = int((query.get("after") or ["0"])[0])
                except ValueError:
                    after = 0
                after = max(0, min(after, 10**12))
                _send_json(handler, {"messages": self.cloud.chat_messages(after)})
            elif path == "/api/comments":
                vid = (query.get("vod_id") or [""])[0].strip()
                try:
                    ep = int((query.get("episode") or ["0"])[0])
                except ValueError:
                    ep = 0
                if not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", vid or "") or ep < 1 or ep > 100000:
                    _send_json(handler, {"error": "invalid episode"}, 400)
                else:
                    _send_json(handler, {"comments": self.cloud.comments_list(vid, ep)})
            elif path == "/api/progress":
                token = self._token(handler)
                if token:
                    user = self.cloud.session_user(token)
                    items = self.cloud.progress_for_user(user["id"])
                else:
                    items = self.progress.all()
                _send_json(handler, {"items": items})
            elif path == "/api/image":
                url = self._open("image", (query.get("t") or [""])[0])
                if not url:
                    handler.send_error(403)
                else:
                    self._serve_image(handler, url)
            elif path.startswith("/api/subtitle/"):
                m = re.match(r"^/api/subtitle/([A-Za-z0-9_-]{1,64})/([1-9]\d{0,4})\.vtt$", path)
                if not m:
                    handler.send_error(404)
                else:
                    self._serve_subtitle(handler, m.group(1), int(m.group(2)))
            elif path.startswith("/stream/"):
                rest = path[len("/stream/"):]
                token, _, tail = rest.partition("/")
                entry = self._get_stream(token)
                if not entry:
                    handler.send_error(404)
                elif tail == "playlist.m3u8":
                    self._serve_playlist(handler, entry)
                elif tail.startswith("seg/"):
                    self._serve_segment(handler, entry, tail[4:], parts.query)
                else:
                    handler.send_error(404)
            else:
                handler.send_error(404)
        except CloudError as exc:
            _send_json(handler, {"error": str(exc)}, exc.status)
        except ApiError:
            _send_json(handler, {"error": "Layanan sedang sibuk. Coba lagi."}, 502)
        except Exception:
            _send_json(handler, {"error": "Layanan sedang sibuk. Coba lagi."}, 502)

    def handle_post(self, handler):
        parts = urllib.parse.urlsplit(handler.path)
        path = parts.path
        try:
            length = int(handler.headers.get("Content-Length") or 0)
            if length < 0 or length > 262144:
                raise ValueError("invalid body")
            payload = {}
            if length > 0:
                payload = json.loads(handler.rfile.read(length).decode("utf-8"))
            if not isinstance(payload, dict):
                raise ValueError("invalid body")
            token = self._token(handler)
            if path in ("/api/auth/register", "/api/auth/login"):
                ip = (handler.headers.get("X-Forwarded-For") or handler.headers.get("X-Real-IP") or "local")
                ip = ip.split(",")[0].strip()[:64] or "local"
                now = time.time()
                with self.api_lock:
                    recent = [t for t in self.auth_attempts.get(ip, []) if now - t < 600]
                    if len(recent) >= 25:
                        self.auth_attempts[ip] = recent
                        raise CloudError("Terlalu banyak percobaan masuk. Coba lagi beberapa menit.", 429)
                    recent.append(now)
                    self.auth_attempts[ip] = recent
                    if len(self.auth_attempts) > 2000:
                        self.auth_attempts.clear()
                        self.auth_attempts[ip] = recent
            if path == "/api/auth/register":
                _send_json(handler, self.cloud.register(payload, ip=ip))
            elif path == "/api/auth/login":
                _send_json(handler, self.cloud.login(payload, ip=ip))
            elif path == "/api/auth/logout":
                self.cloud.logout(token)
                _send_json(handler, {"ok": True})
            elif path == "/api/chat":
                user = self.cloud.session_user(token)
                _send_json(handler, self.cloud.chat_send(user["id"], user["username"], payload.get("message")))
            elif path == "/api/comments":
                user = self.cloud.session_user(token)
                vid = str(payload.get("vod_id") or "").strip()
                try:
                    ep = int(payload.get("episode") or 0)
                except (TypeError, ValueError):
                    ep = 0
                if not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", vid):
                    raise CloudError("Film tidak valid.", 400)
                if ep < 1 or ep > 100000:
                    raise CloudError("Episode tidak valid.", 400)
                _send_json(handler, self.cloud.comment_add(user["id"], user["username"], vid, ep, payload.get("message")))
            elif path == "/api/progress/sync":
                user = self.cloud.session_user(token)
                items = self.cloud.progress_sync(user["id"], payload.get("items") or [])
                _send_json(handler, {"items": items})
            elif path == "/api/progress":
                if token:
                    user = self.cloud.session_user(token)
                    record = self.cloud.progress_update(user["id"], payload)
                else:
                    record = self.progress.update(payload)
                _send_json(handler, record)
            else:
                handler.send_error(404)
        except CloudError as exc:
            _send_json(handler, {"error": str(exc)}, exc.status)
        except (ValueError, json.JSONDecodeError) as exc:
            _send_json(handler, {"error": str(exc)}, 400)
        except Exception:
            _send_json(handler, {"error": "Terjadi kesalahan server. Coba lagi."}, 502)

    def serve_forever(self):
        app = self

        class Handler(http.server.BaseHTTPRequestHandler):
            def log_message(self, fmt, *args):
                pass

            def do_GET(self):
                app.handle_get(self)

            def do_POST(self):
                app.handle_post(self)

            def do_OPTIONS(self):
                self.send_response(204)
                origin = allowed_cors_origin(self.headers)
                if origin:
                    self.send_header("Access-Control-Allow-Origin", origin)
                    self.send_header("Vary", "Origin")
                    self.send_header("Access-Control-Allow-Headers", "Content-Type, Authorization")
                    self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
                self.end_headers()

        self.httpd = http.server.ThreadingHTTPServer((self.host, self.port), Handler)
        self.httpd.daemon_threads = True
        print(f"Movie PP Cine streaming app: http://{self.host}:{self.port}/", flush=True)
        try:
            self.httpd.serve_forever()
        except KeyboardInterrupt:
            pass
        finally:
            self.httpd.server_close()


# --------------------------------------------------------------------------
# Player
# --------------------------------------------------------------------------
def _player_env(player):
    env = os.environ.copy()
    pulse = None
    for candidate in sorted(Path("/run/user").glob("*/pulse/native")):
        if candidate.exists():
            pulse = str(candidate)
            break
    if pulse:
        env.setdefault("XDG_RUNTIME_DIR", str(Path(pulse).parent.parent))
        env.setdefault("PULSE_SERVER", "unix:" + pulse)
        if player == "ffplay":
            env["SDL_AUDIODRIVER"] = "pulse"
    elif player == "ffplay" and not Path("/dev/snd/controlC0").exists():
        env["SDL_AUDIODRIVER"] = "dummy"
    return env


def launch_player(url, wait=False):
    candidates = []
    if os.geteuid() != 0:
        candidates.append(["vlc", url])
    candidates.extend([["ffplay", "-autoexit", url], ["mpv", url]])
    for cmd in candidates:
        if subprocess.run(["which", cmd[0]], capture_output=True).returncode != 0:
            continue
        proc = subprocess.Popen(cmd, env=_player_env(cmd[0]))
        if wait:
            proc.wait()
        return cmd[0]
    raise ApiError("No player found. Install vlc, mpv, or ffmpeg.")


# --------------------------------------------------------------------------
# CLI
# --------------------------------------------------------------------------
def cli_print_videos(videos):
    if not videos:
        print("(no results)")
        return
    for v in videos:
        print(f"{str(v['id']):>12}  {v.get('year',''):<4}  {v['name']}")


def run_cli(args):
    c = Client()
    if args.cmd == "init":
        res = c.init()
        print("API:", c.base)
        print("user:", (res.get("user_info") or {}).get("nickname"))
    elif args.cmd == "channels":
        for ch in c.channels():
            print(f"{ch.get('id'):>5}  {ch.get('channel_name')}  (vod_type_id={ch.get('vod_type_id')})")
    elif args.cmd == "list":
        mods = c.channel_info(args.id, page=args.page)
        cli_print_videos(c.videos_from_modules(mods))
    elif args.cmd == "search":
        cli_print_videos(c.search(args.keyword, page=args.page))
    elif args.cmd == "hot":
        cli_print_videos(c.hot_search())
    elif args.cmd == "detail":
        d = c.detail(args.id)
        print(json.dumps(d, indent=2, ensure_ascii=False)[:4000])
    elif args.cmd == "serve":
        WebApp(args.host, args.port).serve_forever()
    elif args.cmd == "play":
        d = c.detail(args.id)
        urls = []
        for ep in d.get("vod_collection") or []:
            if ep.get("vod_url"):
                urls.append(ep["vod_url"])
        if not urls:
            raise ApiError("No playable URL in detail response")
        if args.episode < 1 or args.episode > len(urls):
            raise ApiError(f"episode must be 1..{len(urls)}")
        url = urls[args.episode - 1]
        print("Episode:", args.episode)
        print("URL:", url)
        if args.no_launch:
            print("Signed:", sign_stream_url(url))
            return
        proxy = StreamProxy(url)
        local_url = proxy.start()
        print("Local:", local_url)
        try:
            print("Player:", launch_player(local_url, wait=True))
        except KeyboardInterrupt:
            pass
        finally:
            proxy.stop()


# --------------------------------------------------------------------------
# GUI (Tkinter)
# --------------------------------------------------------------------------
def run_gui():
    import threading
    import tkinter as tk
    from tkinter import messagebox, ttk

    root = tk.Tk()
    root.title("Movie PP Cine - Linux")
    root.geometry("760x560")

    client = Client()
    state = {"videos": [], "channels": []}

    top = ttk.Frame(root, padding=6)
    top.pack(fill="x")
    kw = tk.StringVar()
    ttk.Entry(top, textvariable=kw, width=34).pack(side="left")
    ttk.Button(top, text="Search", command=lambda: do_search(kw.get())).pack(side="left", padx=4)
    ttk.Button(top, text="Hot", command=do_hot).pack(side="left", padx=4)

    body = ttk.Frame(root)
    body.pack(fill="both", expand=True, padx=6, pady=4)

    left = ttk.Frame(body)
    left.pack(side="left", fill="y")
    ch_list = tk.Listbox(left, width=18, exportselection=False)
    ch_list.pack(fill="y", expand=True)

    right = ttk.Frame(body)
    right.pack(side="left", fill="both", expand=True, padx=(8, 0))
    vid_list = tk.Listbox(right, exportselection=False)
    vid_list.pack(fill="both", expand=True)

    status = tk.StringVar(value="starting...")
    ttk.Label(root, textvariable=status, anchor="w", padding=6).pack(fill="x")

    def set_status(text):
        root.after(0, lambda: status.set(text))

    def show_videos(videos):
        state["videos"] = videos
        root.after(0, lambda: populate(videos))

    def populate(videos):
        vid_list.delete(0, "end")
        for v in videos:
            year = v.get("year", "")
            vid_list.insert("end", f"{year:<4}  {v['name']}")

    def do_search(text):
        if not text.strip():
            return
        set_status(f"searching {text!r}...")
        def work():
            try:
                show_videos(client.search(text.strip()))
                set_status("search done")
            except Exception as exc:
                set_status(f"error: {exc}")
        threading.Thread(target=work, daemon=True).start()

    def do_hot():
        def work():
            try:
                show_videos(client.hot_search())
                set_status("hot list")
            except Exception as exc:
                set_status(f"error: {exc}")
        threading.Thread(target=work, daemon=True).start()

    def load_channels():
        def work():
            try:
                chans = client.channels()
                state["channels"] = chans
                def fill():
                    ch_list.delete(0, "end")
                    for ch in chans:
                        ch_list.insert("end", ch.get("channel_name") or str(ch.get("id")))
                root.after(0, fill)
                set_status("ready")
            except Exception as exc:
                set_status(f"error: {exc}")
        threading.Thread(target=work, daemon=True).start()

    def on_channel(_evt=None):
        sel = ch_list.curselection()
        if not sel:
            return
        ch = state["channels"][sel[0]]
        set_status(f"loading {ch.get('channel_name')}...")
        def work():
            try:
                show_videos(client.videos_from_modules(client.channel_info(ch["id"])))
                set_status(ch.get("channel_name"))
            except Exception as exc:
                set_status(f"error: {exc}")
        threading.Thread(target=work, daemon=True).start()

    def on_play(_evt=None):
        sel = vid_list.curselection()
        if not sel:
            return
        v = state["videos"][sel[0]]
        set_status(f"opening {v['name']}...")
        def work():
            try:
                d = client.detail(v["id"])
                urls = [ep.get("vod_url") for ep in d.get("vod_collection") or [] if ep.get("vod_url")]
                if not urls:
                    raise ApiError("no playable URL")
                proxy = StreamProxy(urls[0])
                local_url = proxy.start()
                state["proxy"] = proxy
                player = launch_player(local_url)
                set_status(f"playing with {player}: {urls[0][:60]}")
            except Exception as exc:
                set_status(f"play failed: {exc}")
                root.after(0, lambda: messagebox.showerror("Playback", str(exc)))
        threading.Thread(target=work, daemon=True).start()

    ch_list.bind("<<ListboxSelect>>", on_channel)
    vid_list.bind("<Double-Button-1>", on_play)

    load_channels()
    root.mainloop()


# --------------------------------------------------------------------------
def main():
    parser = argparse.ArgumentParser(description="Movie PP Cine native Linux client")
    sub = parser.add_subparsers(dest="cmd")
    sub.add_parser("init")
    sub.add_parser("channels")
    p_list = sub.add_parser("list")
    p_list.add_argument("id", type=int)
    p_list.add_argument("--page", type=int, default=1)
    p_search = sub.add_parser("search")
    p_search.add_argument("keyword")
    p_search.add_argument("--page", type=int, default=1)
    sub.add_parser("hot")
    p_det = sub.add_parser("detail")
    p_det.add_argument("id")
    p_serve = sub.add_parser("serve")
    p_serve.add_argument("--host", default="127.0.0.1")
    p_serve.add_argument("--port", type=int, default=8765)
    p_play = sub.add_parser("play")
    p_play.add_argument("id")
    p_play.add_argument("--episode", type=int, default=1)
    p_play.add_argument("--no-launch", action="store_true")
    args = parser.parse_args()

    try:
        if args.cmd:
            run_cli(args)
        else:
            run_gui()
    except ApiError as exc:
        print("API error:", exc, file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
