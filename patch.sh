#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_DIR="$SCRIPT_DIR/static"
OUTPUT_DIR="$SCRIPT_DIR/output"
IMAGE="nerdfonts/patcher"

mkdir -p "$OUTPUT_DIR"

docker pull "$IMAGE"

for font in "$INPUT_DIR"/GoogleSansCode-*.ttf; do
  filename="$(basename "$font")"
  # Skip macOS AppleDouble metadata files
  [[ "$filename" == ._* ]] && continue

  echo "Patching $filename ..."
  tmpdir="$(mktemp -d)"
  cp "$font" "$tmpdir/"
  docker run --rm \
    -v "$tmpdir:/in:ro" \
    -v "$OUTPUT_DIR:/out" \
    "$IMAGE" \
    --mono --complete
  rm -rf "$tmpdir"
done

echo "Done. Patched fonts are in: $OUTPUT_DIR"
