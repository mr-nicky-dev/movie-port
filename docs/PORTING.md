# Catatan proses porting / menjalankan di Linux

Dokumen ini mencatat proses yang dilakukan untuk membuat `Movie PP Cine.apk` bisa dijalankan di Kali Linux (XFCE/X11).

## 1. Inspeksi APK

Sumber: `/home/kali/Downloads/Movie PP Cine.apk` (tidak disertakan di repo).

Temuan (`aapt`/`jadx`/`apktool`):

- Package: `com.moviecine.movie_id`
- Version name: `2.12.0.3` (versionCode 69)
- compileSdk: 34 / platformBuild 14
- Launcher: `com.moviecine.movieid.ui.login.splash.SplashActivity`
- App class: `com.moviecine.movieid.app.AppApplication`
- Activity utama: `com.moviecine.movieid.ui.MainActivity` (779 baris hasil decompile, bergantung Android framework)
- DEX: 10 file (`classes*.dex`), total ~97 MB
- Native libs: hanya `armeabi-v7a` dan `arm64-v8a` (tidak ada x86/x86_64)
- Proteksi/packer: Jiagu (`libjiagu_sdk_pp_hlsProtected_*.so`)
- SDK pihak ketiga: AdMob/AppLovin/Unity Ads/AppMetrica/Firebase/ExoPlayer/dll.

**Kesimpulan:** port native ke ELF Linux tidak layak tanpa source code. Aplikasi adalah Android Java/Kotlin + ARM native lib, UI dan lifecycle Android, plus library player ARM (`com.pp.hls`/Jiagu). Opsi realistis: jalankan APK Android di Linux lewat runtime container.

## 2. Pendekatan yang dipilih

Runtime: **Waydroid** (container Android berbasis LXC, memakai kernel Linux host).

Alasan:
- Lebih ringan dari emulator VM penuh.
- Bisa menampilkan UI aplikasi Android sebagai jendela.
- Mendukung ARM translation (`libndk`/`libhoudini`) untuk APK ARM di host x86_64.

Hambatan lingkungan:
- Desktop Kali memakai XFCE/X11 (`DISPLAY=:1.0`), sedangkan Waydroid butuh sesi Wayland.
- Solusi: jalankan compositor Wayland bertingkat **`cage`** dengan `WLR_BACKENDS=x11` (Weston 16 gagal karena backend x11 tidak tersedia).

## 3. Instalasi dependensi

```bash
sudo apt install -y jadx apktool waydroid weston lzip python3-venv git curl cage xwayland tigervnc-viewer adb
```

## 4. Menyiapkan binder kernel

```bash
sudo modprobe binder_linux devices="binder,hwbinder,vndbinder"
sudo chmod 666 /dev/binder /dev/hwbinder /dev/vndbinder
```

Persisten (lihat `config/`):
- `/etc/modprobe.d/waydroid.conf` -> `options binder_linux devices="binder,hwbinder,vndbinder"`
- `/etc/modules-load.d/waydroid.conf` -> `binder_linux`
- `/etc/udev/rules.d/99-waydroid-binder.rules` -> `SUBSYSTEM=="binder", MODE="0666"`

## 5. Inisialisasi Waydroid

```bash
sudo waydroid init -s GAPPS
```

Image terunduh ke `/var/lib/waydroid/images/` (system GAPPS + vendor MAINLINE).

## 6. ARM translation (libndk)

Karena APK hanya punya native lib ARM:

```bash
git clone https://github.com/casualsnek/waydroid_script /opt/waydroid_script
cd /opt/waydroid_script
python3 -m venv venv
venv/bin/pip install -r requirements.txt
sudo venv/bin/python3 main.py install libndk
```

`libndk` dipilih untuk arsitektur x86_64 (GAPPS/MAINLINE). (Catatan: `libhoudini` adalah alternatif bila ada masalah kompatibilitas Jiagu.)

## 7. Menjalankan sesi Waydroid (user biasa)

Penting: perintah `waydroid session/app` dijalankan sebagai user desktop (`kali`, UID 1000), bukan root.

```bash
export XDG_RUNTIME_DIR=/run/user/1000
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
export DISPLAY=:1.0
export XAUTHORITY=/home/kali/.Xauthority
export WAYLAND_DISPLAY=wayland-0
export WLR_BACKENDS=x11

cage -- sleep infinity &
waydroid session start &
# tunggu boot
waydroid shell -- getprop sys.boot_completed   # harus "1"
waydroid show-full-ui &
```

Verifikasi:

```bash
waydroid status
# Session: RUNNING, Container: RUNNING, Wayland display: wayland-0
```

## 8. Instal APK

```bash
waydroid app install "/home/kali/Downloads/Movie PP Cine.apk"
waydroid shell -- pm list packages | grep moviecine
# package:com.moviecine.movie_id
```

## 9. Masalah yang ditemui dan perbaikan

### 9.1 `Failed to get service waydroidplatform`
- Penyebab awal: node binder permission `0660 root:root`; session user tidak bisa akses.
- Perbaikan: `chmod 666 /dev/binder /dev/hwbinder /dev/vndbinder` + aturan udev.

### 9.2 `WayDroid session is stopped` saat install
- Penyebab: `waydroid app install` dijalankan sebagai root, bukan user sesi.
- Perbaikan: jalankan sebagai user `kali` dengan env Wayland/DBus yang benar.

### 9.3 GMS crash/freeze (`Package com.google.android.gms is currently frozen!`)
- Log: `Killing ... com.moviecine.movie_id ... stop com.google.android.gms due to start failure`.
- Perbaikan: `pm enable com.google.android.gms/.gsf/.vending`; untuk launcher dipakai `am force-stop com.google.android.gms` sebelum start app.

### 9.4 AppMetrica ANR / app kembali ke launcher
- Splash memulai inisialisasi (AppMetrica, iklan, consent) lalu `finish()`; MainActivity sempat tampil lalu task selesai/ANR.
- Gejala: `ANR ... executing service ... io.appmetrica.analytics.internal.AppMetricaService`, lalu `Finishing task with all activities already finished`.
- Perbaikan sementara: nonaktifkan komponen AppMetricaService dan masuk langsung ke `MJMainActivity`:
  ```bash
  waydroid shell -- pm disable com.moviecine.movie_id/io.appmetrica.analytics.internal.AppMetricaService
  waydroid shell -- am start -n com.moviecine.movie_id/com.moviecine.movieid.jiajia.MJMainActivity
  ```

### 9.5 ADB unauthorized / dialog ANR menutupi UI
- `adb` terpasang; device Waydroid muncul `unauthorized`.
- Untuk automasi tanpa prompt ADB, launcher memakai `sudo -n waydroid shell -- ...` untuk perintah yang butuh root (dengan sudoers terbatas).

### 9.6 SurfaceFlinger/hwcomposer sempat macet saat recovery
- Setelah restart container berulang, `sys.boot_completed` kosong dan `SurfaceFlinger` menunggu composer.
- Pemulihan: stop session+container, restart `cage`, start session ulang, tunggu `sys.boot_completed=1`, lalu `show-full-ui`.

## 10. Hasil

- Waydroid session RUNNING, container RUNNING.
- APK terpasang: `package:com.moviecine.movie_id`.
- `MJMainActivity` dapat dibawa ke foreground (dikonfirmasi lewat `dumpsys window mCurrentFocus`).
- Launcher desktop dibuat: `~/.local/bin/movie-pp-cine` + `~/.local/share/applications/movie-pp-cine.desktop`.

## Limitasi

- Bukan biner Linux native; ini wrapper runtime Android.
- Bergantung Waydroid + binder + compositor Wayland bertingkat.
- Perilaku jaringan/konten tergantung layanan backend aplikasi dan kepatuhan hukum setempat.
- Beberapa komponen iklan/analytics dimatikan/di-workaround untuk stabilitas.
