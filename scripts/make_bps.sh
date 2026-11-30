#!/usr/bin/env bash
# Create a BPS patch from original → patched. Prefers flips, then beat.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ORIG="${1:-}"
PATCHED="${2:-}"
OUT="${3:-$ROOT/build/srw4-battle-skip.bps}"
if [[ -z "$ORIG" || -z "$PATCHED" ]]; then
  echo "Usage: $0 <original.sfc> <patched.sfc> [out.bps]"
  exit 2
fi
mkdir -p "$(dirname "$OUT")"
if command -v flips >/dev/null 2>&1; then
  flips --create --bps "$ORIG" "$PATCHED" "$OUT"
elif command -v beat >/dev/null 2>&1; then
  beat "$ORIG" "$PATCHED" "$OUT"
else
  echo "Install flips or beat to emit BPS"
  exit 1
fi
echo "Wrote $OUT"
