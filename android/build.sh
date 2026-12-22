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

KEYSTORE="${KEYSTORE:-$HOME/.android/moviecine-release.jks}"
KEY_ALIAS="${KEY_ALIAS:-moviecine}"
KEYSTORE_PASS="${KEYSTORE_PASS:-moviecine-release}"
KEY_PASS="${KEY_PASS:-$KEYSTORE_PASS}"
if [ ! -f "$KEYSTORE" ]; then
  echo "==> Creating release keystore at $KEYSTORE"
  mkdir -p "$(dirname "$KEYSTORE")"
  keytool -genkeypair -v -keystore "$KEYSTORE" -alias "$KEY_ALIAS" \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KEYSTORE_PASS" -keypass "$KEY_PASS" \
    -dname "CN=mr-nicky-dev, OU=MovieCine, O=mr-nicky-dev, L=-, ST=-, C=ID" >/dev/null 2>&1
fi
"$BUILD_TOOLS/apksigner" sign \
  --ks "$KEYSTORE" --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "pass:$KEYSTORE_PASS" --key-pass "pass:$KEY_PASS" \
  --out "$OUT_DIR/MovieCine-v${VERSION}-arm64.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" verify --verbose "$OUT_DIR/MovieCine-v${VERSION}-arm64.apk" | head -5
echo "==> Done: $OUT_DIR/MovieCine-v${VERSION}-arm64.apk"
ls -lh "$OUT_DIR/MovieCine-v${VERSION}-arm64.apk"
