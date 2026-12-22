# Movie PP Cine - native Linux client

Independent reimplementation of the Movie PP Cine (`com.moviecine.movie_id`,
v2.12.0.3) network protocol in Python. It runs directly on Linux (no Android
runtime, no emulator, no APK code).

## Status

Working:

- Guest session bootstrap (`/api/public/init`) and API domain discovery
- Channel list (`/api/channel/get_list`)
- Channel content (`/api/channel/get_info`)
- Search (`/api/search/result`), hot search (`/api/search/hot_search`)
- Video detail (`/api/vod/info_new`) with the P2P verify signature
- Response decryption and request signing

Blocked:

- Direct stream playback. Detail responses give `vod_collection[].vod_url`
  (for example an `index5.m3u8` URL) but a direct GET returned HTTP 403.
  The app routes these URLs through its P2P SDK local proxy
  (`is_p2p: 1`); that proxy is not reproduced yet.

## Requirements

- Python 3 with `requests` and `pycryptodome`
- A player for playback: `vlc`, `mpv`, or `ffplay`

```bash
pip install requests pycryptodome
```

## Usage

GUI (Tkinter):

```bash
python3 moviecine.py
```

CLI:

```bash
python3 moviecine.py init
python3 moviecine.py channels
python3 moviecine.py list 204          # channel id
python3 moviecine.py search "love"
python3 moviecine.py hot
python3 moviecine.py detail 1503427517
python3 moviecine.py play 1503427517
```

Config and guest token are stored in `~/.config/moviecine-linux/config.json`.

## Recovered protocol

Bootstrap host: `https://ssh2.ie2y.com/`

The `init` response gives `result.sys_conf.api_url2`
(currently `https://cinemaid.t62nds.com/`) and `result.user_info.token`.

Request headers:

```
app_id: movieid
package_name: com.moviecine.movie_id
version: 30003
sys_platform: 2
mob_mfr, mobmodel, sysrelease, gaid, androidid
device_id: 16 hex chars
channel_code: movieid_sh_1000
cur_time: milliseconds
token: from init
sign: MD5("47Q8tBqO4YqrMHf4" + device_id + cur_time).upper()
is_vvv, is_language, is_display, app_language, en_al
```

- Requests: `POST`, `application/x-www-form-urlencoded` (some endpoints take JSON).
- Responses: base64 text, AES-128-CBC/PKCS5, key `0123456789123456`,
  IV `2015030120123456`, plain JSON inside. Errors are plain text
  (`system err-or`, `error1`).
- Header signing key: constant `47Q8tBqO4YqrMHf4` is derived in the app from
  `ha.e.A()` and `ha.e.y()`: MD5(DESede-decrypt("MxASAkl/yHTGg+/Tw1R7u96nGqkWsOZ2")
  + device_id + cur_time).
- Video detail `/api/vod/info_new` body: `vod_id`, `cur_time` (ms),
  `sign`, `audio_type`. The P2P signature is
  `MD5("Zox882LYjEn4Rqpa" + androidid + vod_id + cur_time).upper()`;
  the key is the `device_encrypt_key` from the bundled `libpp_hls.so` config.
  Tested live with `vod_id=659701755`: response code `10000`.

Endpoint list (from `f9.a`, the Retrofit `BrowserApiService`):

```
/api/public/init, /api/public/login, /api/public/register, /api/public/get_sys_conf
/api/channel/get_list, /api/channel/get_info
/api/search/result, /api/search/hot_search, /api/search/suggest, /api/search/screen, /api/search/recommend
/api/vod/info_new, /api/vod_info/urge_more
/api/user/info, /api/user/update, /api/user/down, /api/user/feedback_list, /api/user_history/add
/api/user_vod/add, /api/user_vod/remove, /api/user_vod/get_list
/api/type/get_list, /api/topic/list, /api/topic/vod_list, /api/topic/change
/api/discuss/get_list_new, /api/discuss/remove, /api/barrage/get_list, /api/barrage/add
/api/ad/get_list, /api/log/ad, /api/public/feedback, /api/public/upload_file
/api/invited/vod_share, /api/invited/my_spread, /api/user/my_invited
/api/order/get_list, /api/data/action, /api/public/upgrade
/sunshine/video/showHomePageVideosForPage, /sunshine/video/getSlideVideos, /sunshine/user/insertSuggest
```

## Notes

- The app's stream URLs are wrapped through its P2P SDK local proxy
  (`http://127.0.0.1:<port>/resource.m3u8?...`), with `is_p2p` markers in
  episode data. A raw `vod_url` from `/api/vod/info_new` returned HTTP 403
  in testing; the Linux client needs to reproduce that proxy or find the
  required stream request parameters.
- The APK is a third-party movie app; use it only for content you have the
  right to access.
