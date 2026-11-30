#!/usr/bin/env bash
# Apply Asar patch to a working copy under build/. Requires calibrated hooks.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ROM_IN="${1:-}"
if [[ -z "$ROM_IN" ]]; then
  echo "Usage: $0 <input.sfc>"
  echo "Writes build/patched.sfc (gitignored)."
  exit 2
fi
command -v asar >/dev/null || { echo "asar not on PATH"; exit 1; }
mkdir -p "$ROOT/build"
OUT="$ROOT/build/patched.sfc"
cp "$ROM_IN" "$OUT"
asar --no-title-check "$ROOT/patches/asar/main.asm" "$OUT"
echo "Wrote $OUT"
