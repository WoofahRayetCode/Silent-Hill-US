#!/usr/bin/env bash
# Import Silent Hill (USA) from a Redump-style .zip into the port's gamedata.
# Usage: bash scripts/import_disc.sh ["/path/to/Silent Hill (USA).zip"]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GAMEDATA="$ROOT/Silent-Hill-PC/gamedata"
TARGET="$GAMEDATA/Silent Hill (USA).bin"
SRC="${1:-$ROOT/Silent Hill (USA).zip}"

if [ ! -f "$SRC" ]; then
    echo "ERROR: zip not found: $SRC" >&2
    echo "Usage: bash scripts/import_disc.sh [\"/path/to/Silent Hill (USA).zip\"]" >&2
    echo "Put the Redump zip in the project folder, or pass its path." >&2
    exit 1
fi

SIZE="$(wc -c < "$SRC" | tr -d ' ')"
if [ "$SIZE" -eq 0 ]; then
    echo "ERROR: $SRC is 0 bytes (empty)." >&2
    echo "Download Silent Hill (USA) again, then run this script." >&2
    exit 1
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

unzip -q -o "$SRC" -d "$TMP"

mapfile -t BINS < <(find "$TMP" -type f -iname "*.bin" | sort)
if [ "${#BINS[@]}" -eq 0 ]; then
    echo "ERROR: no .bin file inside $SRC" >&2
    exit 1
fi

mkdir -p "$GAMEDATA"
if [ "${#BINS[@]}" -eq 1 ]; then
    cp "${BINS[0]}" "$TARGET"
else
    # Multi-track Redump zip: a single raw .bin is the tracks in order.
    : > "$TARGET"
    for b in "${BINS[@]}"; do
        cat "$b" >> "$TARGET"
    done
fi

BYTES="$(wc -c < "$TARGET" | tr -d ' ')"
if [ $((BYTES % 2352)) -ne 0 ]; then
    echo "WARNING: $TARGET is $BYTES bytes, not a multiple of 2352 (raw sector size)." >&2
    echo "The port needs a raw 2352-byte-sector dump, not a 2048-byte ISO." >&2
fi

echo "Imported: $TARGET"
echo "Size: $BYTES bytes ($((BYTES / 1048576)) MB)"

# Redump: Silent Hill (USA), SLUS-00707 (http://redump.org/disc/137/)
DISC_USA_MD5="b52500eea7d7d04a6a81b0efe88955e1"
DISC_USA_SHA1="34278d31d9b9b12b3b5db5e45bcbe548991ecbc7"
GOT_MD5="$(md5sum "$TARGET" | cut -d' ' -f1)"
GOT_SHA1="$(sha1sum "$TARGET" | cut -d' ' -f1)"
if [ "$GOT_MD5" = "$DISC_USA_MD5" ] && [ "$GOT_SHA1" = "$DISC_USA_SHA1" ]; then
    echo "Hash: OK - matches Redump Silent Hill (USA) SLUS-00707"
else
    echo "WARNING: hash does not match the Redump USA disc."
    echo "  md5 $GOT_MD5"
    echo "  sha1 $GOT_SHA1"
    echo "The port can still run PAL/NTSC-J discs, but this project targets USA."
fi

echo "Run 'Silent Hill Launcher.bat' to pick the controller, resolution and"
echo "RetroAchievements account, or 'Play Silent Hill.bat' to start."
