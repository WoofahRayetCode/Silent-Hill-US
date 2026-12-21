#!/usr/bin/env bash
# Check the packaged port and the disc image, without starting a window.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PC="$ROOT/Silent-Hill-PC"
FAIL=0

check_file() {
    if [ -f "$1" ]; then echo "OK   $2"; else echo "MISS $2"; FAIL=1; fi
}

check_file "$PC/SilentHillPC.exe" "SilentHillPC.exe"
check_file "$PC/SilentHillPC_Launcher.exe" "SilentHillPC_Launcher.exe"
check_file "$PC/SDL3.dll" "SDL3.dll"
check_file "$PC/SDL2.dll" "SDL2.dll"
check_file "$PC/gamecontrollerdb.txt" "gamecontrollerdb.txt"
check_file "$PC/maps/map0_s01.dll" "maps/map0_s01.dll"
check_file "$PC/gamedata/ra/sym.bodyprog.txt" "RetroAchievements symbols"

if [ -x "$PC/SilentHillPC.exe" ]; then
    if (cd "$PC" && ./SilentHillPC.exe --help >/dev/null 2>&1); then
        echo "OK   SilentHillPC.exe --help exits 0"
    else
        echo "FAIL SilentHillPC.exe --help"
        FAIL=1
    fi
fi

if grep -aq "RetroAchievements" "$PC/SilentHillPC.exe"; then
    echo "OK   RetroAchievements code is in the exe"
else
    echo "FAIL RetroAchievements code missing from exe"
    FAIL=1
fi

# Redump: Silent Hill (USA), SLUS-00707 (http://redump.org/disc/137/)
DISC_USA_MD5="b52500eea7d7d04a6a81b0efe88955e1"
DISC_USA_SHA1="34278d31d9b9b12b3b5db5e45bcbe548991ecbc7"

DISC="$PC/gamedata/Silent Hill (USA).bin"
if [ -f "$DISC" ]; then
    BYTES="$(wc -c < "$DISC" | tr -d ' ')"
    if [ "$BYTES" -gt 0 ] && [ $((BYTES % 2352)) -eq 0 ]; then
        echo "OK   disc image present ($BYTES bytes, raw 2352-byte sectors)"
        GOT_MD5="$(md5sum "$DISC" | cut -d' ' -f1)"
        GOT_SHA1="$(sha1sum "$DISC" | cut -d' ' -f1)"
        if [ "$GOT_MD5" = "$DISC_USA_MD5" ] && [ "$GOT_SHA1" = "$DISC_USA_SHA1" ]; then
            echo "OK   disc hash matches Redump Silent Hill (USA) SLUS-00707"
        else
            echo "FAIL disc hash is not the Redump USA disc"
            echo "     md5 $GOT_MD5, sha1 $GOT_SHA1"
            echo "     PAL/NTSC-J may still run, but this package targets USA."
            FAIL=1
        fi
    else
        echo "FAIL disc image size $BYTES is not a raw 2352-byte-sector dump"
        FAIL=1
    fi
else
    echo "MISS disc image: $DISC"
    echo "     A fresh clone has no disc image. Put your own Redump zip in the project"
    echo "     folder, then run: bash scripts/import_disc.sh"
    echo "     Or copy a raw 2352-byte .bin to: Silent-Hill-PC/gamedata/Silent Hill (USA).bin"
    FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "ALL CHECKS PASSED"; else echo "CHECKS FAILED"; fi
exit "$FAIL"
