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
import http.server
import json
import os
import subprocess
import sys
import threading
import time
import uuid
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

CONFIG_DIR = Path.home() / ".config" / "moviecine-linux"
CONFIG_FILE = CONFIG_DIR / "config.json"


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
