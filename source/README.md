# Source (decompiled)

Ini **bukan source code asli** proyek (source asli tidak tersedia). Isi folder ini adalah hasil decompile/reverse-engineer dari `Movie PP Cine.apk` (`com.moviecine.movie_id` v2.12.0.3) untuk keperluan analisis/porting.

## Isi

- `AndroidManifest.xml`, `apktool.yml` — manifest dan config apktool.
- `res/` — resource Android (layout, drawable, values, dll) hasil decode apktool.
- `smali*/com/moviecine/` — smali (assembly Dalvik) untuk package aplikasi `com.moviecine.*` (1000 file). Ini sumber paling lengkap/akurat untuk package app dan bisa di-*rebuild* dengan apktool (bersama resource/manifest).
- `java/com_moviecine/` — decompile Java (JADX, best-effort, **parsial**: 243 file yang sempat terdecompile) untuk package app. Lebih mudah dibaca, tapi tidak lengkap/ tidak selalu bisa dikompilasi ulang.

## Yang tidak disertakan

- Smali/library pihak ketiga (AdMob, Firebase, Unity Ads, AppLovin, ExoPlayer, AppMetrica, dll) — sangat besar dan bukan kode app.
- `lib/` native `.so` (ARM-only, termasuk Jiagu-protected) — biner.
- `assets/` — aset aplikasi.
- Source asli/build system (Gradle) — tidak ada.

## Keterbatasan

- Nama class/method/field banyak yang ter-obfuscate (`a`, `b`, `c` ...).
- Sebagian kode diproteksi packer Jiagu; native lib ARM-only.
- Hasil decompile Java mungkin tidak kompilabel 100%.
- Untuk "port native" sungguhan, tetap dibutuhkan source asli atau reimplementasi klien berdasarkan analisis API/perilaku app.

## Cara pakai (analisis)

```bash
# baca Java decompile
ls source/java/com_moviecine/movieid/

# rebuild dari smali+res (eksperimen)
apktool b source -o rebuilt.apk   # perlu struktur apktool lengkap; lihat catatan di atas
```
