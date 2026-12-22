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
import json
import os
import subprocess
import sys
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
# Player
# --------------------------------------------------------------------------
def launch_player(url):
    for cmd in (["vlc", url], ["mpv", url], ["ffplay", "-autoexit", url]):
        if subprocess.run(["which", cmd[0]], capture_output=True).returncode == 0:
            subprocess.Popen(cmd)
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
        print("URL:", urls[0])
        if not args.no_launch:
            print("Player:", launch_player(urls[0]))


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
                player = launch_player(urls[0])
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
