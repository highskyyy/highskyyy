#!/usr/bin/env bash
# Verify a local ROM dump CRC32. Does not modify the file.
set -euo pipefail

TARGET_V11="63883E1E"
TARGET_V10="BE764D4C"

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <path-to.sfc>"
  exit 2
fi

ROM="$1"
if [[ ! -f "$ROM" ]]; then
  echo "Not found: $ROM"
  exit 1
fi

SIZE=$(wc -c < "$ROM" | tr -d ' ')
# Strip optional 512-byte copier header for hashing note
OFFSET=0
if [[ "$SIZE" -eq $((3*1024*1024 + 512)) ]] || [[ "$SIZE" -eq $((4*1024*1024 + 512)) ]]; then
  OFFSET=512
  echo "Note: 512-byte header detected; CRC below is of payload after header."
fi

if command -v crc32 >/dev/null 2>&1; then
  if [[ "$OFFSET" -eq 0 ]]; then
    CRC=$(crc32 "$ROM" | awk '{print toupper($1)}')
  else
    CRC=$(dd if="$ROM" bs=1 skip="$OFFSET" status=none | crc32 /dev/stdin | awk '{print toupper($1)}')
  fi
elif command -v python3 >/dev/null 2>&1; then
  CRC=$(python3 - "$ROM" "$OFFSET" <<'PY'
import sys, zlib
path, off = sys.argv[1], int(sys.argv[2])
with open(path, "rb") as f:
    if off:
        f.seek(off)
    data = f.read()
print(f"{zlib.crc32(data) & 0xffffffff:08X}")
PY
)
else
  echo "Need crc32 or python3"
  exit 1
fi

echo "Size: $SIZE bytes"
echo "CRC32: $CRC"
case "$CRC" in
  "$TARGET_V11") echo "Match: v1.1 (default patch target)" ;;
  "$TARGET_V10") echo "Match: v1.0 (hooks differ; not default)" ;;
  *) echo "Unknown CRC — confirm dump / header / version before patching" ;;
esac
