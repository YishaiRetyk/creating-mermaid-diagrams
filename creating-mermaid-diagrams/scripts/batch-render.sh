#!/usr/bin/env bash
set -euo pipefail

# Renders all .mmd files in a directory to SVGs
# Usage: batch-render.sh <input-dir> <output-dir> [--theme THEME]
#
# Environment variables:
#   MMDC_VERSION  - mermaid-cli version to use (default: 11.12.0)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  echo "Usage: $(basename "$0") <input-dir> <output-dir> [OPTIONS]"
  echo ""
  echo "Options:"
  echo "  --theme THEME   Theme name (default, dark, forest, neutral, base)"
  exit 1
}

if [[ $# -lt 2 ]]; then
  usage
fi

INPUT_DIR="$1"
OUTPUT_DIR="$2"
shift 2

THEME_ARGS=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --theme)
      [[ $# -lt 2 ]] && { echo "Error: --theme requires a value" >&2; exit 1; }
      THEME_ARGS=(--theme "$2")
      shift 2
      ;;
    *)
      echo "Error: Unknown option: $1" >&2
      usage
      ;;
  esac
done

if [[ ! -d "$INPUT_DIR" ]]; then
  echo "Error: Input directory not found: $INPUT_DIR" >&2
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

SUCCESS=0
FAIL=0
FAILURES=()

while IFS= read -r -d '' file; do
  basename="$(basename "$file" .mmd)"
  output="$OUTPUT_DIR/${basename}.svg"
  echo "Rendering: $file -> $output"
  if "$SCRIPT_DIR/render.sh" "$file" "$output" "${THEME_ARGS[@]+"${THEME_ARGS[@]}"}"; then
    SUCCESS=$((SUCCESS + 1))
  else
    FAIL=$((FAIL + 1))
    FAILURES+=("$file")
  fi
done < <(find "$INPUT_DIR" -maxdepth 1 -name '*.mmd' -print0 | sort -z)

TOTAL=$((SUCCESS + FAIL))

if [[ $TOTAL -eq 0 ]]; then
  echo "No .mmd files found in: $INPUT_DIR"
  exit 0
fi

echo ""
echo "Batch complete: $SUCCESS succeeded, $FAIL failed (of $TOTAL)"

if [[ $FAIL -gt 0 ]]; then
  echo "Failed files:"
  for f in "${FAILURES[@]}"; do
    echo "  - $f"
  done
  exit 1
fi
