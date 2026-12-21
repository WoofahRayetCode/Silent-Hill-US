#!/usr/bin/env bash
# Install portable MSYS2 into msys2/msys64 and add the packages needed to
# build SilentHillPC.exe. Safe to run again; it skips work already done.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MSYS_DIR="$ROOT/msys2"
MSYS64="$MSYS_DIR/msys64"
URL="https://github.com/msys2/msys2-installer/releases/download/nightly-x86_64/msys2-base-x86_64-latest.tar.xz"
PACKAGES=(
    mingw-w64-x86_64-gcc
    mingw-w64-x86_64-cmake
    mingw-w64-x86_64-ninja
    mingw-w64-x86_64-SDL2
    mingw-w64-x86_64-openal
    mingw-w64-x86_64-libjpeg-turbo
    mingw-w64-x86_64-pkgconf
    mingw-w64-x86_64-ffmpeg
)

if [ ! -x "$MSYS64/usr/bin/bash.exe" ]; then
    echo "Downloading portable MSYS2 base..."
    mkdir -p "$MSYS_DIR"
    curl -L --fail -o "$MSYS_DIR/msys2-base.tar.xz" "$URL"
    tar -xf "$MSYS_DIR/msys2-base.tar.xz" -C "$MSYS_DIR"
    rm -f "$MSYS_DIR/msys2-base.tar.xz"
fi

echo "Installing build packages..."
"$MSYS64/usr/bin/bash.exe" -lc "pacman -Sy --noconfirm --needed ${PACKAGES[*]}"

if [ -x "$MSYS64/mingw64/bin/gcc.exe" ] && [ -x "$MSYS64/mingw64/bin/cmake.exe" ]; then
    echo "MSYS2 is ready at $MSYS64"
    echo "Now run: bash scripts/rebuild.sh"
else
    echo "ERROR: MSYS2 setup did not complete." >&2
    exit 1
fi
