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
- Stream playback: signs `m3u8` and `.ts` URLs with `wsSecret`/`wsTime`
  (from the 2026 SDK), serves them through a local HLS proxy, and launches
  `vlc` (non-root), `ffplay`, or `mpv`
- Episode selection with `play <vod_id> --episode N` (1-based)
- Streaming web app (`serve`): local browser UI with home/hot list, search,
  channel browsing, detail + episode list, HLS playback via vendored
  `hls.js`, watch progress saved per episode, and Indonesian subtitles
  (SRT converted to WebVTT on request, rendered as plain outlined text
  without a background box)
- Cinematic full-screen player view: ambient poster backdrop, framed 16:9
  video, `SEDANG DIPUTAR` / `SUB INDO` badges, live watch bar, episode info
  dock, next-episode card, and 5 liquid glass color themes (Merah default,
  Biru, Hijau, Ungu, Amber) saved in browser `localStorage`
- Liquid glass red UI (default Merah): all surfaces (top bar, search, hero
  panel, cards, chips, detail panel, episode cards, player bars, dock,
  next-episode card, toast, mobile bottom bar) use frosted blur, translucent
  red-tinted glass, specular highlights, and rounded glass borders
- Liquid glass motion: drifting red aurora background, specular shimmer
  sweep on the top bar, bottom bar, and primary buttons; staggered entrance
  transitions for hero, cards, episodes, and player panels; pulsing active
  bottom tab; hover/press feedback; disabled under `prefers-reduced-motion`
- Responsive mobile layout: wrapped top bar, 2-column poster grid, compact
  detail page, full-width mobile player layout, touch-friendly buttons
- Mobile bottom navigation bar with liquid glass style (floating pill,
  frosted blur, specular highlights, translucent active capsule):
  Beranda, Cari (focus search), Lanjut (scroll to Continue Watching), and
  Tema (cycle theme); hidden on desktop and while the player is open

Not covered:

- Full P2P peer/tracker protocol. Playback works through the direct CDN URL
  with the recovered URL signature, without P2P peers.
- Audio in the test VM: the player now connects to PulseAudio/PipeWire
  (`XDG_RUNTIME_DIR` + `PULSE_SERVER` are detected automatically). The VM has
  no physical sound card; PipeWire only exposes `Dummy Output`, so sound data
  is decoded and sent to the sink but cannot be heard on this VM. A machine
  with a real audio sink gets normal sound.

## Requirements

- Python 3 with `requests` and `pycryptodome`
- A player for playback: `vlc`, `mpv`, or `ffplay`
- A modern browser (Chrome, Chromium, or Firefox) for the streaming web app;
  `hls.min.js` is already vendored in `public/` (served locally by
  `native/moviecine.py serve` and by Vercel CDN)

```bash
pip install requests pycryptodome
```

## Usage

Streaming web app (recommended):

```bash
python3 moviecine.py serve --port 8765
# open http://127.0.0.1:8765/ in a browser
```

Or use the launcher, which also sets the PipeWire/PulseAudio environment for
the browser so film audio is routed to the output:

```bash
./native/moviecine-web
```

If sound is still missing in an already-open browser, close that browser
window and run the launcher again. A browser keeps the audio environment from
the moment it was started; a window opened without `XDG_RUNTIME_DIR` /
`PULSE_SERVER` cannot connect to the VM audio server.

The home page loads the hot list and categories. Search for a title (for
example `Mr. Robot`), open it, and pick an episode. The player resumes from
the saved position, shows `SUB INDO` when an Indonesian subtitle is available,
saves progress automatically, and offers the next episode. Progress is kept in
`~/.config/moviecine-linux/progress.json`.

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
python3 moviecine.py play 1503427517 --episode 2
python3 moviecine.py play 1503427517 --no-launch   # print signed URL only
```

Config and guest token are stored in `~/.config/moviecine-linux/config.json`.
Watch progress for the web app is stored in
`~/.config/moviecine-linux/progress.json`.

## Indonesian subtitles

Mr. Robot Season 1 episodes 1–10 have Indonesian subtitles in
`native/subtitles/mr-robot-s01/S01E01.srt` … `S01E10.srt`. They come from the
Subf2m pack "Mr. Robot Season 1 FULL Episode Webdl" (Indonesian, IDFL /
MULVAcoded, downloaded on 2026-12-22). The server strips SRT font tags and
serves WebVTT at `/api/subtitle/<vod_id>/<episode>.vtt`. Other titles do not
have local subtitle files yet.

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
- Stream URL signing (2026 SDK `hls_source::source_get_request_uri`,
  `ck_t=1`/`ck_tf=16` branch):
  - `key = RC4(table[ck_p], hex_decode(ck))` with `ck_p=0`; for the current
    `ck`, `key = 00b5f05c40b4f1d91dbc9b3fd8a059ef`.
  - `wsTime = hex(unix_time_seconds)` (lowercase hex).
  - `wsSecret = MD5(key + url_path_without_query + wsTime)` (lowercase hex).
  - Append `?wsSecret=...&wsTime=...` for the playlist, or
    `&wsSecret=...&wsTime=...` for `.ts` segments (which already have a query).
  - Tested live: `m3u8` returns HTTP 200 and segments return HTTP 206/200.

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

- The app wraps stream URLs through its P2P SDK local proxy; this client
  implements its own small local HLS proxy to rewrite playlist segments and
  sign each request. The upstream CDN requires `wsSecret`/`wsTime`; a raw
  `vod_url` still returns HTTP 403.
- Tested on 2026-12-22: Episode 1 of Mr. Robot (`vod_id=659701755`) decoded
  with `ffmpeg` for 8 seconds (exit 0) and played in `ffplay` on `DISPLAY=:0`
  (video visible at the USA Network opening). Audio is AAC 48 kHz mono,
  non-silent (`volumedetect` mean -26.8 dB, max -8.7 dB), and reaches the
  PipeWire `Dummy Output` sink; the VM has no physical audio device.
- Web streaming app tested on 2026-12-22 with Chromium 150 + chromedriver on
  `DISPLAY=:0`:
  - `/api/home`, `/api/search`, `/api/detail`, `/api/subtitle/...`, and
    `/api/image` returned HTTP 200; playlist returned 200; segment Range
    request returned 206 `video/mp2t`.
  - Search `Mr. Robot` returned 4 seasons; Season 1 detail showed 10 episodes
    with 10 `SUB INDO` badges.
  - Episode 1 played with `hls.js` (`readyState` 4, duration 3894.93 s);
    progress was saved at 123.4 → 128.19 → 130+ s.
  - The Continue Watching card resumed at the saved position; the detail
    button changed to `Lanjutkan Episode 1 • 2:10`.
  - Subtitle track mode was `showing` with 935 cues, and an active Indonesian
    cue rendered in the player screenshot. The toggle switched mode
    `hidden` → `showing`. All 10 episodes returned valid WebVTT (558–935 cues
    each).
- Player UI, themes, mobile layout, and subtitle style tested on 2026-12-22
  with Chromium 150 + chromedriver:
  - Desktop frame matched the video ratio (1.78, 565×318 in the test
    viewport); dock, live watch bar, and next-episode card rendered.
  - Theme cycle changed `default → ocean → emerald → violet`; clicking a
    theme dot changed the theme and the choice persisted in `localStorage`
    after reload. No browser console errors.
  - Mobile emulation 390×844: `scrollWidth` stayed 390 (no horizontal
    overflow), top bar 101 px with theme dots visible, detail poster 140 px,
    player top bar hidden while playing, player tools wrapped without
    overflow, video frame 390×219.
  - Subtitle cue rendered as white text with shadow only; the black cue
    background was removed on both desktop and mobile.
  - Mobile bottom bar (390×844): fixed 12 px from side edges and 10 px from
    bottom, 28 px radius, 4 items, `backdrop-filter: blur(28px) saturate(1.8)`,
    body padded 96 px; Cari focused `#search-input`; Lanjut scrolled to
    `#continue-section`; Tema changed `default → ocean`; hidden while player
    is open; hidden on desktop.
- Liquid glass red UI and animations tested on 2026-12-22 with Chromium 150
  + chromedriver:
  - Desktop home, detail, and player screenshots were checked visually: red
    glass top bar, hero panel, poster cards, chips, detail panel, episode
    cards, player top bar/dock, and next-episode card all render as glass;
    no browser console errors.
  - Computed styles confirmed `auroraDrift` on body, `glassSweep` on the top
    bar, `buttonSheen` on primary buttons, and entrance animations on the
    hero, cards, detail panel, player panels, and bottom nav.
  - Mobile 390×844: top bar 102 px with the search field visible, bottom nav
    fixed with the red active capsule, `scrollWidth` 390 (no horizontal
    overflow), no console errors.
  - Player is full-screen: top bar hidden on desktop and mobile, `scrollY=0`
    on open, video frame 565×318 in a 1364×618 test viewport, dock fully
    inside the viewport, audio still unmuted (`muted=false`).
- Browser audio fixed and tested on 2026-12-22:
  - Without PulseAudio environment, Chromium decoded audio
    (`webkitAudioDecodedByteCount` > 0) but created no PipeWire client/stream.
  - `native/moviecine-web` detects `/run/user/*/pulse/native`, exports
    `XDG_RUNTIME_DIR` and `PULSE_SERVER`, and opens a dedicated Chrome profile.
  - Tested with Google Chrome 159: playback created a `Google Chrome` stream
    to `Dummy Output` (and to the monitor/discord capture), with
    `muted=false`, `volume=1`, and `audioDecoded=29326`; the player now also
    forces `video.muted=false` and `video.volume=1` on open.
- Subtitle sync offset added on 2026-12-23: the player has −0.5s/+0.5s
  buttons, `[`/`]` keys, and a per-episode saved delay (`moviecine-sub-delay`)
  to fix late subtitles from a different release.
- Auto subtitle sync added on 2026-12-23: while a subtitle episode plays, the
  player samples log audio energy from the video and correlates it with the
  subtitle cue activity (up to ±12s). It applies an offset only after two
  checks about 6s apart agree, so a music-only scene does not shift subtitles.
  A manual −0.5s/+0.5s change turns auto sync off for that episode.
- Auto sync tested on 2026-12-23 with Chromium 150 headless on `DISPLAY`-less
  Linux against the local server, Mr. Robot S01E01:
  - Resume at 120.5s: after about 52s the label became `Sub -0.6s`, saved
    `{"659701755:1":{"v":-0.6,"auto":true}}` in `moviecine-sub-delay`, and
    the overlay matched the shifted cue (`video.currentTime - delay`).
  - Fresh start at 0s: after about 43s auto sync confirmed `0` and did not
    shift the subtitles; overlay matched the unshifted cue.
  - `node --check public/app.js` passed; synthetic Node test recovered shifts
    0, 2.3, −3.7, −1.0, 5.0 exactly and returned null for short/flat audio.
  - Not tested: real phone/Android WebView, audio staying audible on a real
    device, visual check of the buttons/keys, fullscreen track shift, and
    subtitles for titles other than Mr. Robot Season 1.
- Not tested: full-length playback to the end, visual subtitle sync on
  episodes 2–10, physical audio output (VM only exposes `Dummy Output`),
  subtitles for titles other than Mr. Robot Season 1, visual checks of every
  theme and every mobile screen size, and animation smoothness on low-end
  devices.
- The APK is a third-party movie app; use it only for content you have the
  right to access.
