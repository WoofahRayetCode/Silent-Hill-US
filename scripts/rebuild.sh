#!/usr/bin/env bash
# Rebuild the port from source (optional). The ready-to-play binaries are
# already in Silent-Hill-PC/. The project includes a portable MSYS2 in
# msys2/msys64 (set up by scripts/setup_msys2.sh). To use another install,
# set MSYS2_ROOT. Packages needed: mingw-w64-x86_64-gcc cmake ninja SDL2
# openal libjpeg-turbo pkgconf ffmpeg.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PC="$ROOT/upstream-sh1pc/pc_port"
if [ -z "${MSYS2_ROOT:-}" ]; then
    if [ -x "$ROOT/msys2/msys64/usr/bin/bash.exe" ]; then
        MSYS2_ROOT="$ROOT/msys2/msys64"
    else
        MSYS2_ROOT="C:/msys64"
    fi
fi
MSYS_BASH="$MSYS2_ROOT/usr/bin/bash.exe"
OUT="$ROOT/Silent-Hill-PC"

if [ ! -f "$PC/PsyCross/CMakeLists.txt" ]; then
    echo "ERROR: PsyCross submodule missing. Run: git -C '$ROOT/upstream-sh1pc' submodule update --init --recursive" >&2
    exit 1
fi

if [ ! -x "$MSYS_BASH" ]; then
    echo "MSYS2 not found at $MSYS2_ROOT."
    echo "Run 'bash scripts/setup_msys2.sh' to install portable MSYS2 into msys2/msys64,"
    echo "or set MSYS2_ROOT to an existing MSYS2 folder."
    echo "The prebuilt port in Silent-Hill-PC/ needs no build."
    exit 1
fi

# Fresh clones get the upstream source clean; apply this project's patches.
if [ -f "$ROOT/patches/silent-hill-pc-local-changes.patch" ] && command -v git >/dev/null 2>&1; then
    bash "$ROOT/scripts/apply_patches.sh"
fi

PC_UNIX="$(cygpath -m "$PC" 2>/dev/null || echo "$PC")"
MSYSTEM=MINGW64 "$MSYS_BASH" -lc "export PATH=/mingw64/bin:\$PATH; cd '$PC_UNIX' && ./build.sh"

if [ -f "$PC/build/SilentHillPC.exe" ]; then
    cp "$PC/build/SilentHillPC.exe" "$OUT/SilentHillPC.exe"
    echo "Copied SilentHillPC.exe to Silent-Hill-PC/"
    if ls "$PC/build/maps/"*.dll >/dev/null 2>&1; then
        cp "$PC/build/maps/"*.dll "$OUT/maps/"
        echo "Copied map DLLs to Silent-Hill-PC/maps/"
    fi
fi
echo "Rebuild done."
