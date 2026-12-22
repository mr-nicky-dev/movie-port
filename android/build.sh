#!/usr/bin/env bash
# Build the MovieCine Android APK (Rust + egui, arm64-v8a).
# Requires: rustup with target aarch64-linux-android, Android SDK platform 35,
# build-tools 35.0.1, NDK 27.2.12479018, JDK 17+.
# Env overrides:
#   ANDROID_HOME (default /tmp/android-sdk)
#   ANDROID_NDK_HOME (default $ANDROID_HOME/ndk/27.2.12479018)
#   KEYSTORE / KEYSTORE_PASS / KEY_ALIAS / KEY_PASS (release signing)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID_DIR="$ROOT/android"
APP_DIR="$ANDROID_DIR/app/src/main"
ANDROID_HOME="${ANDROID_HOME:-/tmp/android-sdk}"
ANDROID_NDK_HOME="${ANDROID_NDK_HOME:-$ANDROID_HOME/ndk/27.2.12479018}"
BUILD_TOOLS="$ANDROID_HOME/build-tools/35.0.1"
PLATFORM="$ANDROID_HOME/platforms/android-35/android.jar"
TOOLCHAIN="$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64"
API=26

VERSION="$(grep -m1 '^version' "$ANDROID_DIR/Cargo.toml" | sed 's/.*"\(.*\)"/\1/')"
OUT_DIR="$ANDROID_DIR/build-output"
WORK="$OUT_DIR/work"
rm -rf "$WORK"
mkdir -p "$WORK" "$OUT_DIR"

export ANDROID_HOME ANDROID_NDK_HOME
export CC_aarch64_linux_android="$TOOLCHAIN/bin/aarch64-linux-android${API}-clang"
export AR_aarch64_linux_android="$TOOLCHAIN/bin/llvm-ar"
export CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER="$TOOLCHAIN/bin/aarch64-linux-android${API}-clang"
export RUSTFLAGS="-C link-arg=-Wl,-z,max-page-size=16384"

echo "==> Building Rust library (aarch64-linux-android)"
( cd "$ANDROID_DIR" && cargo build --release --target aarch64-linux-android )

SO="$ANDROID_DIR/target/aarch64-linux-android/release/libmain.so"
[ -f "$SO" ] || { echo "missing $SO"; exit 1; }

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
  "$WORK/res.zip"

echo "==> Compiling Java bridge"
mkdir -p "$WORK/classes"
javac -source 11 -target 11 -encoding UTF-8 \
  -classpath "$PLATFORM" \
  -d "$WORK/classes" \
  $(find "$APP_DIR/java" "$WORK/gen" -name '*.java')
"$BUILD_TOOLS/d8" --release --lib "$PLATFORM" --output "$WORK" \
  $(find "$WORK/classes" -name '*.class')

echo "==> Packaging APK"
mkdir -p "$WORK/apk/lib/arm64-v8a"
cp "$WORK/base.apk" "$WORK/unsigned.apk"
cp "$WORK/classes.dex" "$WORK/unsigned.apk.dex"
cp "$SO" "$WORK/apk/lib/arm64-v8a/libmain.so"
( cd "$WORK/apk" && zip -q -u "$WORK/unsigned.apk" "lib/arm64-v8a/libmain.so" )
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
    echo "ERROR: keystore tidak ditemukan dan gagal mengambil dari $KEYSTORE_REPO." >&2
    echo "Pastikan gh sudah login sebagai mr-nicky-dev (gh auth login) atau set GH_TOKEN." >&2
    exit 1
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
  --out "$OUT_DIR/MovieCine-v${VERSION}-arm64.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" verify --verbose "$OUT_DIR/MovieCine-v${VERSION}-arm64.apk" | head -5
echo "==> Done: $OUT_DIR/MovieCine-v${VERSION}-arm64.apk"
ls -lh "$OUT_DIR/MovieCine-v${VERSION}-arm64.apk"
