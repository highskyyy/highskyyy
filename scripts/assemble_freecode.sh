#!/usr/bin/env bash
# Syntax-check freecode against a blank 4MiB pad (no real ROM).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
command -v asar >/dev/null || { echo "asar not on PATH"; exit 1; }
mkdir -p "$ROOT/build"
PAD="$ROOT/build/pad_4m.sfc"
python3 - "$PAD" <<'PY'
import sys
path = sys.argv[1]
open(path, "wb").write(b"\xff" * (4 * 1024 * 1024))
print("wrote", path)
PY
asar --no-title-check "$ROOT/patches/asar/main.asm" "$PAD"
echo "freecode-only assemble OK → $PAD"
