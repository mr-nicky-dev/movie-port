#!/usr/bin/env bash
# Build the MovieCine Android APK (pure Java, no native libs, no external deps).
# Requires: JDK 17+, Android SDK platform 35, build-tools 35.0.1.
# Env overrides:
#   ANDROID_HOME (default /tmp/android-sdk)
#   KEYSTORE / KEYSTORE_PASS / KEY_ALIAS / KEY_PASS (release signing)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID_DIR="$ROOT/android"
APP_DIR="$ANDROID_DIR/app/src/main"
ANDROID_HOME="${ANDROID_HOME:-/tmp/android-sdk}"
BUILD_TOOLS="$ANDROID_HOME/build-tools/35.0.1"
PLATFORM="$ANDROID_HOME/platforms/android-35/android.jar"
API=26

VERSION="$(sed -n 's/.*android:versionName="\([^"]*\)".*/\1/p' "$APP_DIR/AndroidManifest.xml" | head -1)"
OUT_DIR="$ANDROID_DIR/build-output"
WORK="$OUT_DIR/work"
rm -rf "$WORK"
mkdir -p "$WORK" "$OUT_DIR"

echo "==> Compiling resources"
"$BUILD_TOOLS/aapt2" compile --dir "$APP_DIR/res" -o "$WORK/res.zip"

echo "==> Linking resources + manifest"
"$BUILD_TOOLS/aapt2" link \
  -o "$WORK/base.apk" \
  -I "$PLATFORM" \
  --manifest "$APP_DIR/AndroidManifest.xml" \
  --java "$WORK/gen" \
  --min-sdk-version "$API" \
  --target-sdk-version 35 \
  -A "$APP_DIR/assets" \
  "$WORK/res.zip"

echo "==> Compiling Java sources"
mkdir -p "$WORK/classes"
javac -source 11 -target 11 -encoding UTF-8 \
  -classpath "$PLATFORM" \
  -d "$WORK/classes" \
  $(find "$APP_DIR/java" "$WORK/gen" -name '*.java')

echo "==> Converting to DEX"
"$BUILD_TOOLS/d8" --release --lib "$PLATFORM" --output "$WORK" \
  $(find "$WORK/classes" -name '*.class')

echo "==> Packaging APK"
cp "$WORK/base.apk" "$WORK/unsigned.apk"
( cd "$WORK" && zip -q -u unsigned.apk classes.dex )
"$BUILD_TOOLS/zipalign" -f -p 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"

KEYSTORE_REPO="${KEYSTORE_REPO:-mr-nicky-dev/keystore}"
KEYSTORE="${KEYSTORE:-$HOME/.android/moviecine-release.jks}"
PROPS_LOCAL="$HOME/.android/moviecine-keystore.properties"

gh_raw() {
  command -v gh >/dev/null 2>&1 || return 1
  gh api -H "Accept: application/vnd.github.raw" \
    "repos/$KEYSTORE_REPO/contents/$1?ref=main" 2>/dev/null
}

if [ ! -s "$KEYSTORE" ]; then
  echo "==> Keystore tidak ada di $KEYSTORE; mengambil dari repo privat $KEYSTORE_REPO"
  mkdir -p "$(dirname "$KEYSTORE")"
  if [ -n "${KEYSTORE_B64:-}" ]; then
    printf '%s' "$KEYSTORE_B64" | base64 -d > "$KEYSTORE"
  elif command -v gh >/dev/null 2>&1 && gh_raw "moviecine-release.jks" > "$KEYSTORE"; then
    :
  else
    rm -f "$KEYSTORE"
  fi
  if [ ! -s "$KEYSTORE" ]; then
    rm -f "$KEYSTORE"
    echo "==> Gagal mengambil dari $KEYSTORE_REPO; membuat keystore release baru di $KEYSTORE"
    mkdir -p "$(dirname "$KEYSTORE")"
    KEY_ALIAS="${KEY_ALIAS:-moviecine}"
    KEYSTORE_PASS="${KEYSTORE_PASS:-$(head -c 48 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 24)}"
    KEY_PASS="${KEY_PASS:-$KEYSTORE_PASS}"
    KEYTOOL="keytool"
    [ -x "${JAVA_HOME:-}/bin/keytool" ] && KEYTOOL="$JAVA_HOME/bin/keytool"
    "$KEYTOOL" -genkeypair -keystore "$KEYSTORE" -alias "$KEY_ALIAS" \
      -keyalg RSA -keysize 2048 -validity 10000 \
      -storepass "$KEYSTORE_PASS" -keypass "$KEY_PASS" \
      -dname "CN=MovieCine, O=mr-nicky-dev, C=ID" >/dev/null
    # Simpan kredensial lokal (mode 600). Selalu cadangkan ke repo privat
    # mr-nicky-dev/keystore setelah build.
    printf 'KEY_ALIAS=%s\nKEYSTORE_PASS=%s\nKEY_PASS=%s\n' \
      "$KEY_ALIAS" "$KEYSTORE_PASS" "$KEY_PASS" > "$PROPS_LOCAL"
    chmod 600 "$KEYSTORE" "$PROPS_LOCAL" 2>/dev/null || true
    echo "WARNING: keystore baru dibuat. Salin ke repo privat $KEYSTORE_REPO." >&2
    echo "WARNING: APK ini beda tanda tangan dari APK lama; pengguna harus pasang ulang." >&2
  fi
fi

if [ -z "${KEY_ALIAS:-}" ] || [ -z "${KEYSTORE_PASS:-}" ] || [ -z "${KEY_PASS:-}" ]; then
  PROPS=""
  for cand in "${KEYSTORE_PROPS:-}" "$PROPS_LOCAL" "$KEYSTORE.props"; do
    if [ -n "$cand" ] && [ -f "$cand" ]; then
      PROPS="$cand"
      break
    fi
  done
  if [ -z "$PROPS" ] && command -v gh >/dev/null 2>&1; then
    TMP_PROPS="/tmp/moviecine-keystore-$$.properties"
    if gh_raw "keystore.properties" > "$TMP_PROPS" && [ -s "$TMP_PROPS" ]; then
      PROPS="$TMP_PROPS"
    fi
  fi
  if [ -n "$PROPS" ]; then
    read_prop() { sed -n "s/^$1=//p" "$PROPS" | head -1; }
    : "${KEY_ALIAS:=$(read_prop KEY_ALIAS)}"
    : "${KEYSTORE_PASS:=$(read_prop KEYSTORE_PASS)}"
    : "${KEY_PASS:=$(read_prop KEY_PASS)}"
  fi
fi
[ -n "${KEY_ALIAS:-}" ] || KEY_ALIAS=moviecine
[ -n "${KEY_PASS:-}" ] && [ -n "${KEYSTORE_PASS:-}" ] || {
  echo "ERROR: KEYSTORE_PASS/KEY_PASS tidak ada. Set env atau sediakan keystore.properties dari repo $KEYSTORE_REPO." >&2
  exit 1
}
[ -n "${KEY_PASS:-}" ] || KEY_PASS="$KEYSTORE_PASS"
"$BUILD_TOOLS/apksigner" sign \
  --ks "$KEYSTORE" --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "pass:$KEYSTORE_PASS" --key-pass "pass:$KEY_PASS" \
  --out "$OUT_DIR/MovieCine-v${VERSION}.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" verify --verbose "$OUT_DIR/MovieCine-v${VERSION}.apk" | head -5
echo "==> Done: $OUT_DIR/MovieCine-v${VERSION}.apk"
ls -lh "$OUT_DIR/MovieCine-v${VERSION}.apk"

# Publish every build to GitHub Releases (mr-nicky-dev/movie-port).
RELEASE_REPO="${RELEASE_REPO:-mr-nicky-dev/movie-port}"
RELEASE_TAG="${RELEASE_TAG:-android-v${VERSION}}"
APK="$OUT_DIR/MovieCine-v${VERSION}.apk"
NOTES="MovieCine Android v${VERSION}: WebView langsung ke https://movie.nickystore.my.id/, tombol Cek Update di Profil, login Google, dan login akun."
if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR: gh tidak ditemukan. Build tidak dipublikasikan ke Releases." >&2
  exit 1
fi
echo "==> Publishing GitHub Release $RELEASE_TAG ($RELEASE_REPO)"
if gh release view "$RELEASE_TAG" --repo "$RELEASE_REPO" >/dev/null 2>&1; then
  gh release upload "$RELEASE_TAG" "$APK" --repo "$RELEASE_REPO" --clobber
  gh release edit "$RELEASE_TAG" --repo "$RELEASE_REPO" \
    --title "MovieCine Android v${VERSION}" --notes "$NOTES" --latest
else
  gh release create "$RELEASE_TAG" "$APK" --repo "$RELEASE_REPO" \
    --title "MovieCine Android v${VERSION}" --notes "$NOTES" --latest
fi
echo "==> Released: https://github.com/$RELEASE_REPO/releases/tag/$RELEASE_TAG"
