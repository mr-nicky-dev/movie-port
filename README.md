# movie-port

Porting / cara menjalankan **Movie PP Cine** (`Movie PP Cine.apk`, package `com.moviecine.movie_id`) di Linux.

> Klien native Linux tanpa emulator ada di `native/`. Untuk aplikasi streaming
> dengan progres tonton dan subtitle Indonesia, jalankan
> `python3 native/moviecine.py serve --port 8765` lalu buka
> `http://127.0.0.1:8765/`. Lihat `native/README.md`.

## Status

**Tidak ada port native murni (ELF Linux) yang dibuat dari APK ini.**  
APK ini adalah aplikasi Android (DEX + library native ARM). Tanpa source code asli, "porting native" berarti menulis ulang seluruh aplikasi (UI, backend, player, DRM/ads, dll) dari nol — tidak realistis.

Yang dilakukan di repo ini adalah **porting jalannya aplikasi ke Linux** lewat runtime Android berbasis container (**Waydroid**) yang memakai kernel Linux yang sama (bukan emulator VM penuh), lalu dibungkus jadi launcher desktop agar terasa seperti aplikasi Linux biasa.

## Deploy ke Vercel

Repo ini juga bisa di-deploy ke Vercel sebagai aplikasi web (frontend statis +
API Python):

- `public/` — frontend statis (`index.html`, `app.js`, `style.css`, `hls.min.js`),
  disajikan langsung dari CDN Vercel.
- `app.py` — entrypoint Flask untuk Vercel. Semua route `/api/*` dan `/stream/*`
  memakai ulang logika di `native/moviecine.py`.
- `requirements.txt` — dependensi Python (`flask`, `requests`, `pycryptodome`, `psycopg2-binary`).
- `vercel.json` — konfigurasi fungsi (`maxDuration` 60 detik) dan file yang ikut
  ke bundle.
- `.vercelignore` — mengecualikan `source/`, `.git/`, dan file yang tidak perlu
  agar deployment kecil.

Cara deploy:

```bash
npx vercel@latest login
npx vercel@latest --prod
```

Atau hubungkan repo GitHub ke project baru di dashboard Vercel (framework
detected: Flask, tanpa build command).

Catatan Vercel:

- Token stream sekarang stateless (URL upstream ditandatangani HMAC dan dibawa
di token), jadi playlist dan segmen tetap jalan walau request masuk ke
instance fungsi yang berbeda. Set `MOVIECINE_TOKEN_SECRET` di environment
Vercel untuk kunci token sendiri (opsional).
- Akun login dan riwayat tontonan cloud memakai Postgres Supabase. Set
  `DATABASE_URL` di Environment Variables Vercel (wajib untuk login):
  `postgresql://postgres.<project-ref>:<password>@aws-1-us-west-2.pooler.supabase.com:5432/postgres`.
  Pakai host pooler IPv4, bukan `db.<project-ref>.supabase.co` (IPv6 saja).
  Tanpa `DATABASE_URL`, aplikasi tetap jalan dan progres tetap disimpan lokal
  di browser, tetapi tombol login akan mengembalikan pesan belum aktif.
- Login Google memakai OAuth 2.0 server-side. Set `GOOGLE_CLIENT_ID` dan
  `GOOGLE_CLIENT_SECRET` di Environment Variables Vercel. Di Google Cloud Console
  (APIs & Services → Credentials → OAuth client ID → Web application), tambahkan
  Authorized redirect URI `https://movie.nickystore.my.id/api/auth/google/callback`
  dan `https://movie-cine-two.vercel.app/api/auth/google/callback`. Opsional set
  `GOOGLE_REDIRECT_URI` bila ingin memaksa satu redirect URI. Setelah login,
  callback mengarah ke `/#auth_token=...` untuk web dan `moviecine://auth?...`
  untuk APK Android.
- Progres tontonan tanpa login disimpan di `localStorage` browser. Setelah
  login (nama pengguna + kata sandi), progres disimpan di akun dan disinkronkan
  otomatis saat menonton, saat login di perangkat lain, dan lewat tombol
  "Sinkronkan sekarang". Server Vercel memakai `/tmp` untuk config/progres,
  jadi data server tanpa akun tidak permanen.
- Segmen HLS dialirkan lewat fungsi Vercel. Respons fungsi dibatasi 4.5 MB,
  jadi segmen yang lebih besar dari itu akan gagal. Segmen uji `0000.ts`
  berukuran ~435 KB.
- File subtitle ikut dibawa lewat `includeFiles` di `vercel.json`.
- Token stream dan token gambar dienkripsi AES-GCM di server (`MOVIECINE_TOKEN_SECRET`
  atau kunci turunan bawaan). URL sumber upstream tidak pernah dikirim ke
  browser/klien; klien hanya menerima path `/stream/<token>/playlist.m3u8`,
  `/stream/<token>/seg/...`, dan `/api/image?t=<token>`. Token stream kedaluwarsa
  setelah 24 jam dan token yang diubah ditolak (404/403). Parameter lama
  `/api/image?url=` sudah diblokir. Ini menyembunyikan sumber data, tetapi tidak
  bisa mencegah pengguna merekam layar atau mengunduh video yang memang dikirim
  untuk diputar (perlu DRM untuk pencegahan penuh).

### Yang sudah diuji (lokal)

- `app.py` via Flask test client: `/api/home`, `/api/detail?id=659701755`,
  `/api/progress`, `/api/subtitle/659701755/1.vtt`, playlist, dan segmen
  `0000.ts` (200, `video/mp2t`, 434656 byte).
- `native/moviecine.py serve` tetap menyajikan `/`, `/app.js`, `/style.css`,
  `/hls.min.js`, dan `/api/home` setelah frontend pindah ke `public/`.
- Keamanan token stream/gambar: token tidak bisa didekode balik ke URL upstream
  (base64 tidak berisi `http`), detail film dan playlist bersih dari host
  upstream, token stream kedaluwarsa ditolak, token diubah ditolak (404), token
  lintas jenis ditolak, `/api/image?url=` diblokir (403), gambar lewat token
  `?t=` tetap 200, dan segmen video tetap 200.
- Login cloud (dengan `DATABASE_URL` Supabase pooler): register, login,
  `/api/auth/me`, logout, simpan progres (`POST /api/progress`), daftar progres
  (`GET /api/progress`), dan sinkron (`POST /api/progress/sync`) di server lokal
  dan Flask test client (`app.py`). Preflight CORS `OPTIONS` juga diuji.

### Yang belum diuji

- Deploy sungguhan ke Vercel (butuh login Vercel) dan perilaku CDN/fungsi di
  sana.
- Pemutaran video penuh di browser pada deployment Vercel.

## Aplikasi Android (Java + WebView)

APK Android ada di folder `android/`. Aplikasi ditulis dengan **Java murni**
tanpa library luar dan tanpa kode native. Mulai v1.3.0 (dan v1.3.1), `WebView`
langsung memuat situs `https://movie.nickystore.my.id/`, jadi tampilan, login,
dan pemutaran selalu sama dengan web yang terbaru. Aset lama di
`android/app/src/main/assets/web/` tidak dipakai lagi oleh `MainActivity`.

Fitur:
- Semua tampilan web: beranda, pencarian, channel, detail serial, episode,
  pemutar sinematik, tema liquid glass, dan navigasi bawah mobile.
- Tombol **Cek Update** di halaman Profil (hanya muncul di APK) dan cek update
otomatis saat aplikasi dibuka. Update diunduh dari GitHub Releases lalu
dipasang lewat PackageInstaller.
- Login Google: tombol "Masuk dengan Google" membuka browser sistem ke
`https://movie.nickystore.my.id/api/auth/google/start?app=1`; setelah login,
callback menampilkan halaman "Login berhasil" yang membuka deep link
`moviecine://auth?token=...` dan membawa sesi kembali ke WebView (sesi tertunda
disimpan sementara di SharedPreferences sampai JS web menerimanya). Login nama
pengguna + kata sandi juga tetap tersedia dan sesinya disimpan di
`localStorage` WebView.
- Progres tontonan dikelola oleh web (`localStorage` + akun cloud).
- Subtitle Indonesia untuk Mr. Robot S01 (file SRT ikut di dalam APK sebagai
  asset).
- Server HLS lokal di `127.0.0.1` (`LocalProxy`) untuk tanda tangan URL dan
  proxy segmen.

Build APK (satu APK untuk semua perangkat, tanpa NDK/Rust):

```bash
export ANDROID_HOME=/path/ke/android-sdk
export JAVA_HOME=/path/ke/jdk17
export PATH="$JAVA_HOME/bin:$PATH"
./android/build.sh
```

Hasil: `android/build-output/MovieCine-v1.2.0.apk`. Setiap build otomatis
dipublikasikan ke GitHub Releases `mr-nicky-dev/movie-port` dengan tag
`android-v<versi>` dan asset `MovieCine-v<versi>.apk` (release lama dengan
tag sama diperbarui, lalu ditandai Latest). Karena itu `gh` harus login
sebagai `mr-nicky-dev`. Keystore rilis
disimpan di repo privat `mr-nicky-dev/keystore` (`moviecine-release.jks` dan
`keystore.properties`). Bila `~/.android/moviecine-release.jks` belum ada,
`android/build.sh` mengambil keystore dan kredensialnya otomatis dari repo itu
lewat `gh` (login `mr-nicky-dev` atau env `GH_TOKEN`). Skrip tidak membuat
keystore baru. Update berikutnya harus ditandatangani dengan kunci yang sama.
Env yang bisa diatur: `KEYSTORE`, `KEYSTORE_PASS`, `KEY_ALIAS`, `KEY_PASS`,
`KEYSTORE_PROPS`, `KEYSTORE_B64`, `KEYSTORE_REPO`.

### Yang sudah diuji (Android)

- Build APK Java dengan `javac` + `d8` + `aapt2` + `zipalign` + `apksigner`.
- Pemeriksaan isi APK (`aapt2 dump badging`, `classes.dex`, aset web
  `index.html`/`app.js`/`style.css`/`hls.min.js`, asset subtitle, ikon).

### Yang belum diuji (Android)

- Instalasi dan tampilan UI di perangkat Android sungguhan (tidak dijalankan
  di emulator, sesuai AGENTS.md).
- Pemutaran HLS lewat `MediaPlayer` + proxy lokal, subtitle, dan alur update
  di perangkat.

## Isi repo

- `scripts/movie-pp-cine` — launcher Linux.
- `scripts/install.sh` — pemasang launcher + desktop entry untuk user.
- `desktop/movie-pp-cine.desktop` — entri menu desktop.
- `desktop/movie-pp-cine.png` — ikon.
- `config/` — konfigurasi kernel binder (`binder_linux`) untuk Waydroid.
- `docs/PORTING.md` — catatan proses porting/pengujian.
- `source/` — hasil decompile APK (smali + resource + Java parsial) untuk analisis; **bukan source asli**.

## Prasyarat (Kali/Debian)

```bash
sudo apt install waydroid cage xwayland adb lzip
```

Kernel harus punya `binder_linux` (umumnya sudah ada di Kali). Aktifkan binder:

```bash
sudo cp config/waydroid.conf /etc/modprobe.d/waydroid.conf
sudo cp config/waydroid-modules.conf /etc/modules-load.d/waydroid.conf
sudo cp config/99-waydroid-binder.rules /etc/udev/rules.d/99-waydroid-binder.rules
sudo modprobe binder_linux devices="binder,hwbinder,vndbinder"
sudo chmod 666 /dev/binder /dev/hwbinder /dev/vndbinder
```

Inisialisasi Waydroid (GAPPS opsional, tapi membantu kompatibilitas):

```bash
sudo waydroid init -s GAPPS
```

Untuk APK ARM di mesin x86_64, pasang terjemahan ARM (contoh dengan `waydroid_script` + `libndk`):

```bash
git clone https://github.com/casualsnek/waydroid_script /opt/waydroid_script
cd /opt/waydroid_script
python3 -m venv venv
venv/bin/pip install -r requirements.txt
sudo venv/bin/python3 main.py install libndk
```

## Instal APK

Jalankan sesi Waydroid sebagai user biasa (bukan root), lalu pasang APK:

```bash
# di sesi desktop (X11/XFCE): cage sebagai compositor Wayland bertingkat
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export DBUS_SESSION_BUS_ADDRESS=unix:path=$XDG_RUNTIME_DIR/bus
export WAYLAND_DISPLAY=wayland-0 WLR_BACKENDS=x11
cage -- sleep infinity &
waydroid session start &
# tunggu boot, lalu:
waydroid app install "/path/to/Movie PP Cine.apk"
```

## Pasang launcher

```bash
./scripts/install.sh
```

Lalu jalankan dari menu **Movie PP Cine** atau:

```bash
~/.local/bin/movie-pp-cine
```

## Catatan penting

- APK **tidak disertakan** di repo ini.
- Aplikasi yang diuji: `com.moviecine.movie_id` v`2.12.0.3` (compileSdk 34), `SplashActivity`/`MainActivity`/`MJMainActivity`.
- `MJMainActivity` dipakai sebagai entry karena `SplashActivity` mengakhiri dirinya sendiri pada lingkungan ini.
- `AppMetricaService`/GMS dapat memicu ANR/dialog; launcher menonaktifkan dialog crash dan memaksa-stop GMS sebelum start.
- Ini menjalankan APK Android di container Linux, bukan biner Linux native. Gunakan hanya untuk konten yang Anda miliki haknya.
