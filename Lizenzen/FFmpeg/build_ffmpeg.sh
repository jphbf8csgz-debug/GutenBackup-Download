#!/bin/zsh
# Baut FFmpeg als reine LGPL-Version (ohne x264/x265/GPL) nach Vendor/FFmpeg-LGPL.
# Quellcode-Archiv: Vendor/FFmpeg-LGPL/source/ffmpeg-<VERSION>.tar.xz (muss vorhanden sein).
set -euo pipefail

VERSION="9.0.2"
SHA256="8c3850283eb25fa026482078a04051e0be17347b09ef81a0849bec15a96e002e"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$PROJECT_DIR/Vendor/FFmpeg-LGPL"
TARBALL="$OUT_DIR/source/ffmpeg-$VERSION.tar.xz"

if [ ! -f "$TARBALL" ]; then
    echo "❌ Quellcode fehlt: $TARBALL"
    echo "   Bitte von https://ffmpeg.org/releases/ffmpeg-$VERSION.tar.xz dort ablegen."
    exit 1
fi
echo "$SHA256  $TARBALL" | shasum -a 256 -c - >/dev/null || { echo "❌ Prüfsumme stimmt nicht."; exit 1; }

WORK="$(mktemp -d "${TMPDIR:-/tmp}/ffmpeg-lgpl.XXXXXX")"
mkdir "$WORK/src" "$WORK/build" "$WORK/stage"
tar -xJf "$TARBALL" -C "$WORK/src" --strip-components 1

export MACOSX_DEPLOYMENT_TARGET=15.0
MINVER="-mmacosx-version-min=15.0"

# Neutraler Prefix: keine persönlichen Pfade in den ausgelieferten Binaries.
CONFIGURE=(
    --prefix=/opt/ffmpeg-lgpl --install-name-dir=@rpath
    --arch=arm64 --cc=clang "--extra-cflags=$MINVER" "--extra-ldflags=$MINVER -Wl,-headerpad_max_install_names"
    --enable-shared --disable-static --enable-pthreads
    --disable-autodetect --enable-zlib --enable-videotoolbox --enable-audiotoolbox
    --disable-network --disable-ffplay --disable-doc --disable-debug
    --disable-encoder=prores,prores_aw,prores_ks
)
cd "$WORK/build"
"$WORK/src/configure" "${CONFIGURE[@]}"
grep -qE '^#define CONFIG_GPL 0' config.h && grep -qE '^#define CONFIG_NONFREE 0' config.h \
    || { echo "❌ Build ist nicht LGPL-rein."; exit 1; }
make -j"$(sysctl -n hw.ncpu)" >/dev/null
make install DESTDIR="$WORK/stage" >/dev/null

mkdir -p "$OUT_DIR"
for part in bin include lib; do
    ditto --norsrc "$WORK/stage/opt/ffmpeg-lgpl/$part" "$OUT_DIR/$part"
done
# Damit ffmpeg/ffprobe auch direkt aus Vendor laufen (Tests, CLI); im App-Bundle ersetzt build_app_bundle.sh die Pfade.
for tool in ffmpeg ffprobe; do
    install_name_tool -add_rpath "@executable_path/../lib" "$OUT_DIR/bin/$tool"
    codesign --force --sign - "$OUT_DIR/bin/$tool"
done
for f in LICENSE.md COPYING.LGPLv2.1 COPYING.LGPLv3 CREDITS; do
    cp "$WORK/src/$f" "$OUT_DIR/$f"
done
printf '%s\n' "${CONFIGURE[@]}" > "$OUT_DIR/CONFIGURE.txt"
echo "✅ FFmpeg $VERSION (LGPL) liegt in $OUT_DIR — Arbeitsordner: $WORK"
