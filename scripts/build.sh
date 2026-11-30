#!/usr/bin/env bash
# Apply Asar to a user-owned dump. Requires !APPLY_HOOKS=1 and calibrated PCs.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ROM_IN="${1:-}"
if [[ -z "$ROM_IN" ]]; then
  echo "Usage: $0 <input.sfc>"
  echo "For freecode syntax check without ROM: scripts/assemble_freecode.sh"
  exit 2
fi
command -v asar >/dev/null || { echo "asar not on PATH"; exit 1; }
"$ROOT/scripts/check_crc.sh" "$ROM_IN" || true
mkdir -p "$ROOT/build"
OUT="$ROOT/build/patched.sfc"
# Expand to 4MiB if still 3MiB (freecode at $F08000)
SIZE=$(wc -c < "$ROM_IN" | tr -d ' ')
WORK="$ROM_IN"
if [[ "$SIZE" -eq $((3*1024*1024)) ]]; then
  "$ROOT/scripts/expand_to_4m.sh" "$ROM_IN"
  WORK="$ROOT/build/expanded_4m.sfc"
fi
cp "$WORK" "$OUT"
asar --no-title-check "$ROOT/patches/asar/main.asm" "$OUT"
echo "Wrote $OUT"
