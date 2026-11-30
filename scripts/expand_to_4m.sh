#!/usr/bin/env bash
# Pad a 3 MiB (no-header) dump to 4 MiB with 0xFF. Output only under build/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IN="${1:-}"
if [[ -z "$IN" ]]; then
  echo "Usage: $0 <3MiB.sfc>"
  exit 2
fi
SIZE=$(wc -c < "$IN" | tr -d ' ')
if [[ "$SIZE" -ne $((3*1024*1024)) ]]; then
  echo "Expected exactly 3145728 bytes (no header 3MiB), got $SIZE"
  exit 1
fi
mkdir -p "$ROOT/build"
OUT="$ROOT/build/expanded_4m.sfc"
cp "$IN" "$OUT"
python3 - "$OUT" <<'PY'
import sys
path = sys.argv[1]
target = 4 * 1024 * 1024
with open(path, "ab") as f:
    cur = f.tell()
    f.write(b"\xff" * (target - cur))
print(f"padded to {target}")
PY
echo "Wrote $OUT"
