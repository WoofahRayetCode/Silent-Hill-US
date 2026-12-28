#!/usr/bin/env bash
# Apply this project's local changes to upstream-sh1pc/ after a fresh clone.
# Safe to run again; it skips patches that are already applied.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UP="$ROOT/upstream-sh1pc"
PATCH="$ROOT/patches/silent-hill-pc-local-changes.patch"
PSYCROSS="$UP/pc_port/PsyCross"
PSYCROSS_PATCH="$ROOT/patches/psycross-local-changes.patch"

if [ ! -d "$UP/.git" ] && [ ! -f "$UP/.git" ]; then
    echo "ERROR: upstream-sh1pc is not a git checkout." >&2
    echo "Run: git submodule update --init --recursive" >&2
    exit 1
fi

if [ ! -f "$PSYCROSS/CMakeLists.txt" ]; then
    echo "ERROR: PsyCross submodule is missing." >&2
    echo "Run: git -C upstream-sh1pc submodule update --init --recursive" >&2
    exit 1
fi

apply_one() {
    local repo="$1" patch="$2" name="$3"

    if [ ! -f "$patch" ]; then
        echo "ERROR: patch file missing: $patch" >&2
        exit 1
    fi

    if git -C "$repo" apply --reverse --check "$patch" 2>/dev/null; then
        echo "$name patches already applied."
        return 0
    fi

    if git -C "$repo" apply --check "$patch" 2>/dev/null; then
        git -C "$repo" apply "$patch"
        echo "Applied $name patches."
        return 0
    fi

    echo "ERROR: $name patches do not fit the current checkout ($repo)." >&2
    echo "The upstream commit or local files changed. Check: git -C '$repo' status" >&2
    exit 1
}

apply_one "$UP" "$PATCH" "upstream-sh1pc"
apply_one "$PSYCROSS" "$PSYCROSS_PATCH" "PsyCross"
