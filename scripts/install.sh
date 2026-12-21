#!/bin/bash
# Instalasi launcher Movie PP Cine di Linux (user saat ini).
# Prasyarat: waydroid + cage + xwayland sudah terpasang dan diinisialisasi.
set -euo pipefail

PREFIX="${HOME}/.local"
install -Dm755 "$(dirname "$0")/movie-pp-cine" "$PREFIX/bin/movie-pp-cine"
install -Dm644 "$(dirname "$0")/../desktop/movie-pp-cine.desktop" "$PREFIX/share/applications/movie-pp-cine.desktop"

if [ -f "$(dirname "$0")/../desktop/movie-pp-cine.png" ]; then
  install -Dm644 "$(dirname "$0")/../desktop/movie-pp-cine.png" "$PREFIX/share/icons/movie-pp-cine.png"
fi

echo "Terpasang. Jalankan: $PREFIX/bin/movie-pp-cine"
echo "Catatan: pastikan waydroid sudah di-init dan APK com.moviecine.movie_id sudah di-install."
