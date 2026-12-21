#!/usr/bin/env bash
# Apply this project's local changes to upstream-sh1pc/ after a fresh clone.
# Safe to run again; it skips patches that are already applied.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UP="$ROOT/upstream-sh1pc"
PATCH="$ROOT/patches/silent-hill-pc-local-changes.patch"

if [ ! -d "$UP/.git" ] && [ ! -f "$UP/.git" ]; then
    echo "ERROR: upstream-sh1pc is not a git checkout." >&2
    echo "Run: git submodule update --init --recursive" >&2
    exit 1
fi

if git -C "$UP" apply --reverse --check "$PATCH" 2>/dev/null; then
    echo "Local patches already applied."
    exit 0
fi

if git -C "$UP" apply --check "$PATCH" 2>/dev/null; then
    git -C "$UP" apply "$PATCH"
    echo "Applied local patches to upstream-sh1pc/."
else
    echo "ERROR: patches do not fit the current upstream-sh1pc/ checkout." >&2
    echo "The upstream commit or local files changed. Check: git -C upstream-sh1pc status" >&2
    exit 1
fi
