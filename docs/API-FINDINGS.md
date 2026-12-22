# Catatan temuan API dan reverse engineering

Dokumen ini mencatat temuan yang sudah diverifikasi selama proses porting.
APK sumber: `Movie PP Cine.apk` (package `com.moviecine.movie_id`, v2.12.0.3).
APK tidak disimpan di repo.

## 1. API mobile (aplikasi Android)

Bootstrap: `GET https://ssh2.ie2y.com/api/public/init` (dengan header mobile).
Respons terenkripsi: base64 + AES-128-CBC/PKCS5, key `0123456789123456`,
IV `2015030120123456`, isi JSON.

Nilai penting dari `sys_conf`:

- `api_url2` = `https://cinemaid.t62nds.com/`
- `browser_site` = `https://enbbu.k5ca.com/`
- `vod_domain` = `http://*.q2w7.com/`, `pic_domain` = `https://*.q2w7.com/`
- `p2p_config`:
  - `ck=92b991dfcf878f362f6044f3d6e013255c0726617e4d17858890ecdab1d291c7`
  - `p2p_tracker_addr=47.253.51.203:7202`
  - `p2p_stunserver_addr=stun.l.google.com`
  - `backup_domain=http://147.124.216.142`
- `error_m3u8_url` = `http://vz8tdhu4otr8hod.ruqgfx353.com/vod/fwd/index5.m3u8`

Header mobile:

```
app_id: movieid
package_name: com.moviecine.movie_id
version: 30003
sys_platform: 2
channel_code: movieid_sh_1000
device_id, gaid, androidid, mob_mfr, mobmodel, sysrelease
cur_time: milidetik
token: dari init
sign: MD5("47Q8tBqO4YqrMHf4" + device_id + cur_time).upper()
is_vvv, is_language, is_display, app_language, en_al
```

Hasil uji endpoint (klien `native/moviecine.py`):

- Berhasil: `init`, `channel/get_list`, `channel/get_info`, `search/result`,
  `search/hot_search`, `search/suggest`, `search/recommend`, `search/screen`,
  `topic/list`, `type/get_list`.
- Berhasil: `/api/vod/info_new` dengan `vod_id=659701755`, `cur_time` (ms),
  `sign = MD5("Zox882LYjEn4Rqpa" + androidid + vod_id + cur_time).upper()`,
  `audio_type=0` -> `code: 10000`, berisi `vod_collection[].vod_url`.
  Header `cur_time` boleh sama dengan body atau terpisah; keduanya diuji.
- Endpoint `/sunshine/video/*` -> `error1`.
- URL m3u8 langsung dari `vod_url` -> HTTP 403. Proxy P2P SDK belum
  direproduksi.

## 2. API web (situs `browser_site`)

Situs `https://enbbu.k5ca.com/` (app "Freecine") memakai API:

- Base: `https://albd.h4c5.com/api`
- Header web:
  - `app_id: ppcineweb`
  - `channel_code: ppcinewebb_1000`
  - `device_id: MD5("1111111") = 7fa8282ad93047a4d6fe6111c93b308a`
  - `sign: MD5("ppcineweb123" + device_id + cur_time).upper()`
  - `version: 30006`, `sys_platform: 3`, `domain: enbbu.k5ca.com`,
    `app_language: en`, `en_al: 0`, `token: ""`
- Endpoint yang berhasil:
  - `GET /channel_web/get_list?date=YYYYMMDD`
  - `GET /channel_web/get_info?channel_id=...&date=YYYYMMDD`
  - `GET /vod/info_web_get?vod_id=544304&audio_type=0&date=YYYYMMDDHH<0|1|2|3|4|5>`
    (`date` = jam + `floor(menit/10)`)
- Hasil `vod/info_web_get` berisi metadata lengkap (judul, tahun, episode,
  `vod_collection`), tetapi `vod_url` hanya placeholder
  `https://www.freecine.cn/` dengan `is_p2p: 1`.
- Endpoint web lain yang terlihat di JS: `/topic/list`, `/topic/vod_list`,
  `/type/get_list`, `/search/screen`, `/search/result`, `/search/hot_search`,
  `/search/suggest`, `/public/feedback`.
- Klien web di browser memakai `API_BASE_URL = http://127.0.0.1:9700/api`
  (proxy di dalam aplikasi browser khusus) dan `API_BASE_URL_OUTER =
  https://albd.h4c5.com/api` untuk beberapa panggilan.
- Tombol play di web memanggil bridge native
  `startPlaying({is_ad:1, collection_id, vod_name})`, bukan URL m3u8 langsung.

Uji silang: `/vod/info_new` di `albd.h4c5.com` dengan header mobile -> error;
`/vod/info_web_get` di `cinemaid.t62nds.com` -> `error1`.

ID film di API web berbeda dari ID film di API mobile. Contoh: judul
"The Hunger Games: Sunrise on the Reaping" ber-ID `544304` di web, tetapi
`1161084925` di pencarian mobile. "Mr. Robot - Season 1" ber-ID `659701755`
di pencarian mobile. Karena itu uji sign harus memakai ID hasil pencarian
mobile.

## 3. Mekanisme pemutaran di APK

- APK membungkus URL stream lewat proxy lokal P2P SDK:
  `http://127.0.0.1:<AppApplication.port>/resource.m3u8?src=<base64(vod_url)>&type=12&tb=<tb>&te=<te>`
  (lihat `ha.e.B`, `ha.f` = Base64Util, `com.moviecine.movieid.netbean.TKBean`).
- Nilai `sign` + `cur_time` untuk `/api/vod/info_new` diminta aplikasi dari
  SDK native `libpp_hls.so` lewat endpoint lokal. Di
  `VideoPlayDetailActivity.getSignInfo()` URL yang dibuat adalah
  `/control?msg=verify&device_id=<androidid><vod_id>&ts=<ms>` (ID video
  ditempel langsung setelah android id, tanpa parameter `vod_id`).
  Callback-nya memanggil `VIDEOPLAYDETAILVIEWMODEL.S0(vod_id, ts, sign, audio_type)`.
- SDK dimuat dari `assets/pp_hlsProtected.dat` oleh
  `libjiagu_sdk_pp_hlsProtected.so` (proteksi Jiagu).

## 3.1 Unpack 2026 `libpp_hls.so` dan sign verify

`libpp_hls.so` 2026 (hash `2c3b7daf...`) memakai packer 360 yang sama dengan
2022: section `.bmp` (18x18 BMP) berisi key yang di-decode dengan bit-parity
`(b ^ b>>2 ^ b>>4 ^ b>>6) & 1` (bit pertama jadi MSB), lalu `.mips` didekripsi
RC4 varian (`i += 2`, `j += S[i] + 1`, output `S[S[i]+S[j]]`) dengan counter
awal `i=3, j=5`, lalu `zlib.decompress` setelah 4 byte ukuran. Hasil unpack
berisi ELF dalam (mulai offset `0x50429`) dan config default SDK:

```
device_encrypt_key=Zox882LYjEn4Rqpa
ck=92b991dfcf878f362f6044f3d6e013255c0726617e4d17858890ecdab1d291c7
player_listen_port=7000
```

Kode verify 2026 (ELF dalam, sekitar `0xc9ba0`): format `"%s%s%s"` dengan
`config+0x38` (`device_encrypt_key`), parameter `device_id` dari URL (di app =
`androidid + vod_id`), dan `ts`; lalu MD5 dan hex. Uji live menunjukkan server
menerima **hex uppercase**. Rumus: `sign = MD5(key + androidid + vod_id + ts)`
(upper). Nilai `device_id` di URL sama dengan `androidid` + `vod_id` di body.

Yang diuji: analisis statis (REA/Capstone/Androguard), unpack `.mips`/`.bmp`,
live `POST /api/vod/info_new` sukses (`code 10000`).

### 3.2 Sign URL stream (`wsSecret`/`wsTime`)

Fungsi `hls_source::source_get_request_uri` (ELF dalam `0xcc4a4`, mode
`ck_t % 10 == 1` dan `ck_tf == 16` di `0xcca1c`) memakai:

```
key      = sim_sek_decode_str(ck, ck_p)
         = RC4(ASCII(table[ck_p]), hex_decode(ck))
wsTime   = hex(unix_time_seconds)                    # huruf kecil
wsSecret = MD5(key + url_path_tanpa_query + wsTime)  # huruf kecil
```

Tabel 64 kunci 32 karakter ada di vaddr `0x2de370` (file offset `0x2ce370`
pada ELF dalam 2026). Untuk `ck_p=0`, key yang didapat dari `ck` di config
adalah `00b5f05c40b4f1d91dbc9b3fd8a059ef`.

- Playlist: `url?wsSecret=<...>&wsTime=<hex>`.
- Segmen `.ts`: segmen sudah punya query `?sz=...&m8=...`, jadi tambahkan
  `&wsSecret=<...>&wsTime=<hex>`; path md5 hanya path `.ts` tanpa query.
- Hasil uji live (2026-12-22): playlist `http://79ee7.q2w7.com/vod/1/2025/06/24/7d3d1366a2ad/index5.m3u8`
  HTTP 200 (300 segmen), segmen pertama HTTP 206 dengan byte awal `47 40 11 10`
  (MPEG-TS).
- Implementasi ada di `native/moviecine.py` (`derive_ws_key`,
  `sign_stream_url`, `StreamProxy`).

Yang belum diuji: menjalankan SDK/APK di perangkat Android (sesuai AGENTS.md
tidak memakai emulator), dan protokol P2P peer/tracker penuh (stream didapat
langsung dari CDN tanpa peer P2P).

## 4. Analisis native dengan REA + Kuna

Alat yang dipasang di mesin ini:

- `rea-agents` 7.2.0 global (`/usr/bin/rea`)
- skill `reverse-engineer-anything` di `~/.agents/skills/`
- Kuna 1.1000 di `~/.local/bin/kuna` (`REA_KUNA_COMMAND` disimpan di config REA)

Hash artefak:

```
2c3b7daf4a319b23de259a9b18904ebf082f1690ba832ba954ddc0417b19e9b0  libpp_hls.so (2.8 MB)
137b70530423379b1a6827b2e602c831ddfb1821e0d80e860281c1488ef77494  libjiagu_sdk_pp_hlsProtected.so (742 KB)
a6de1af9a360a2915ff06ed4528c0998587f2cabcf35b95f6517ece63ea4dfec  assets/pp_hlsProtected.dat (27 KB)
```

Hasil `rea analyze /tmp/apk/lib/arm64-v8a/libpp_hls.so --provider kuna`:

- 9870 procedure, 21214 string.
- Pencarian string `verify`, `control`, `device_id`, `vod_id`, `msg=`,
  `resource`, `http`, `.m3u8`, `loopback` -> 0 hasil.
- String `Md536UlH2ZK4j` ditemukan di alamat `0x5b07a`.
- Artinya string/real code kemungkinan di-unpack saat runtime dari
  `pp_hlsProtected.dat` oleh `libjiagu_sdk_pp_hlsProtected.so`.
- Brute force sign `/api/vod/info_new` (berbagai urutan `device_id`,
  `vod_id`, `ts` dengan kunci `ck`, `47Q8...`, `Md536...`, dll; MD5/SHA1/
  SHA256/HMAC) belum ada yang diterima server. Percobaan awal memakai
  `vod_id=544304` (ID web) sehingga tidak valid untuk API mobile; percobaan
  ulang memakai `vod_id=659701755` (mobile) dan `cur_time` yang di-refresh.
- Uji brute force tahap 1 (14.688 kandidat) dan tahap 2 (8.352 kandidat)
  selesai tanpa hasil; kunci `device_encrypt_key` belum diketahui saat itu.
- Setelah unpack 2026, sign `MD5(key + androidid + vod_id + ts).upper()`
  diterima server (`code 10000`).

## 4.1 Catatan pengujian

- Diuji: analisis statis, unpack lib 2026, live API `/api/vod/info_new`,
  sign URL `wsSecret`/`wsTime`, playlist 200, segmen 206, decode `ffmpeg`
  8 detik (exit 0), dan pemutaran `ffplay` pada `DISPLAY=:0` untuk
  Mr. Robot Season 1 Episode 1 (`vod_id=659701755`); video tampil.
- Diuji audio: track AAC 48 kHz mono terdeteksi, `volumedetect` mean -26.8 dB
  dan max -8.7 dB; stream `ffplay` aktif ke PipeWire/PulseAudio (`PULSE_SERVER`
  + `XDG_RUNTIME_DIR` dideteksi otomatis). VM hanya punya sink `Dummy Output`
  tanpa kartu suara fisik, jadi suara tidak terdengar di VM ini.
- Tidak diuji: eksekusi APK/SDK di Android atau emulator (dilarang AGENTS.md),
  protokol P2P penuh, dan output suara ke perangkat keras nyata.

## 5. Status

- Browse/search/channel via API mobile: berfungsi.
- Metadata detail via API mobile (`/api/vod/info_new`): berfungsi dengan sign
  P2P yang sudah ditemukan.
- Metadata detail via API web: berfungsi, tetapi `vod_url` placeholder.
- Streaming nyata: berhasil dengan sign `wsSecret`/`wsTime` dan proxy HLS
  lokal. `vod_url` tanpa sign tetap 403. Video Mr. Robot Season 1 Episode 1
  sudah diputar di VM ini. Audio sudah mengalir ke PipeWire/PulseAudio, tetapi
  VM hanya punya sink `Dummy Output` sehingga suara tidak bisa didengar di sini.
