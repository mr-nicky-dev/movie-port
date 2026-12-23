---
name: movie-port
description: Project guide for movie-port. Use it to understand the repository structure, the Linux/Python/web/Android clients, the recovered MovieCine API, build and test commands, git rules from AGENTS.md, and rollback steps.
---

# movie-port project skill

## What this repository is

`movie-port` reimplements the Movie PP Cine Android app
(`com.moviecine.movie_id`, v2.12.0.3) for Linux and the web. The original APK
is not in the repo. `source/` holds decompiled smali/resources for analysis
only. Never run the APK in an emulator or full emulation on Linux.

## Components

- `native/moviecine.py` — Python client and web server. Implements guest
  bootstrap, API signing/encryption, search/home/channels/detail, HLS URL
  signing (`wsSecret`/`wsTime`), local HLS proxy, subtitles, watch progress,
  and a Tkinter GUI/CLI.
  - Run web app: `python3 native/moviecine.py serve --port 8765`
  - Launcher with audio env: `./native/moviecine-web`
  - Config/progress: `~/.config/moviecine-linux/{config,progress}.json`
- `public/` — static frontend (`index.html`, `app.js`, `style.css`,
  `hls.min.js`). Red liquid-glass theme, responsive layout, player view,
  themes in `localStorage`.
- `app.py` — Flask entrypoint for Vercel. Wraps `native.moviecine.WebApp` for
  `/api/*` and `/stream/*`.
- `vercel.json`, `.vercelignore`, `requirements.txt` — Vercel deployment.
- `android/` — pure Java Android app. `MainActivity` hosts a `WebView`
  loading the web UI from assets (`assets/web/`, copied from `public/`) via a
  local HTTP server in `LocalProxy`. `LocalProxy` also serves the JSON API
  (`/api/*`), HLS proxy (`/stream/*`), subtitles, and image proxy.
  `ApiClient` uses `HttpURLConnection`/`javax.crypto`/`org.json`,
  `ProgressStore` stores watch progress in `SharedPreferences`. SRT subtitles
  live in `android/app/src/main/assets/subtitles/`. When `public/` changes,
  copy the updated web files to `android/app/src/main/assets/web/`.
  `android/build.sh` builds `MovieCine-v<version>.apk`, signs it with a
  keystore fetched from private repo `mr-nicky-dev/keystore`, and publishes
  the APK to GitHub Releases `mr-nicky-dev/movie-port` as tag
  `android-v<version>` (updates an existing tag, marks it Latest). `gh` must
  be logged in as `mr-nicky-dev`.
- `native/subtitles/mr-robot-s01/` — SRT files for Mr. Robot S01 E01-E10,
  served as WebVTT at `/api/subtitle/<vod_id>/<episode>.vtt`.
- `scripts/` — Waydroid launcher and installer; `config/` — binder config;
  `desktop/` — desktop entry and icon.
- `source/` — decompiled APK (smali, resources) for analysis only.
- `docs/API-FINDINGS.md` — verified API protocol findings.
- `docs/PORTING.md`, `README.md`, `native/README.md` — docs and test notes.

## Recovered API essentials

- Bootstrap `https://ssh2.ie2y.com/api/public/init`; response `sys_conf.api_url2`
  gives the API host and `user_info.token` gives the guest token.
- Requests are form POST with headers `app_id`, `package_name`, `version`,
  `sys_platform`, `device_id`, `cur_time`, `token`, `sign`, etc.
- Responses: base64 + AES-128-CBC/PKCS5, key `0123456789123456`,
  IV `2015030120123456`, JSON inside.
- Header sign: `MD5("47Q8tBqO4YqrMHf4" + device_id + cur_time).upper()`.
- Detail sign: `MD5("Zox882LYjEn4Rqpa" + androidid + vod_id + cur_time).upper()`.
- Stream sign: `wsTime = hex(unix_seconds)`;
  `wsSecret = MD5(rc4_key + path_without_query + wsTime)` (lowercase).
- Full details and endpoint list: `native/README.md` and
  `docs/API-FINDINGS.md`.

## Repository rules (from AGENTS.md)

- Only GitHub account `mr-nicky-dev` is allowed.
- Git identity: `mr-nicky-dev` <`210649914+mr-nicky-dev@users.noreply.github.com`>.
- Never add other credentials, tokens, private keys, or attribution to any
  other account or tool in commits, messages, files, or docs.
- After each change, commit and push to `origin main` as `mr-nicky-dev`, using
  the `gh` credential helper (`!gh auth git-credential`). Do not create other
  credential files.
- Before pushing, check the staged diff for secrets and disallowed identity text.
- Do not run the APK in an emulator or full emulation. Document what was and
  was not tested.

## Checks

- Python syntax/basic check: `python3 -m py_compile app.py native/moviecine.py`
- Frontend/API check (local): run `python3 native/moviecine.py serve` and test
  endpoints, or Flask test client on `app.py`.
- Android build (needs Android SDK platform 35, build-tools 35.0.1, JDK 17):
  `JAVA_HOME=... ANDROID_HOME=... ./android/build.sh`. Do not emulate.
  Document untested device behavior.
- Keep test notes updated in `README.md` / `native/README.md`.

## Git workflow and rollback

- Commit and push every change:
  ```bash
  git add -A
  git diff --cached --check
  git diff --cached   # inspect for secrets and identity text
  git commit -m "..."
  git push origin main
  ```
- If a feature or system breaks after a commit, roll back:
  - Undo the last commit safely (keep history):
    `git revert --no-edit HEAD && git push origin main`
  - To restore a specific file from an earlier commit:
    `git checkout <good-commit> -- <path>`
  - For an unpushed local commit: `git reset --hard <good-commit>` (only when
    the commit is not pushed and the user agrees).
- Always keep a known-good commit hash before risky changes.
