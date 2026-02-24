#!/usr/bin/env bash
set -euo pipefail

# Renders a .mmd file to SVG using mermaid-cli (mmdc)
# Usage: render.sh <input.mmd> <output.svg> [--theme THEME] [--background COLOR] [--config FILE]
#
# Environment variables:
#   MMDC_VERSION  - mermaid-cli version to use (default: 11.12.0)

MMDC_VERSION="${MMDC_VERSION:-11.12.0}"

usage() {
  echo "Usage: $(basename "$0") <input.mmd> <output.svg> [OPTIONS]"
  echo ""
  echo "Options:"
  echo "  --theme THEME        Theme name (default, dark, forest, neutral, base)"
  echo "  --background COLOR   Background color (default: transparent)"
  echo "  --config FILE        Path to JSON config file"
  echo ""
  echo "Environment:"
  echo "  MMDC_VERSION         mermaid-cli version (default: $MMDC_VERSION)"
  exit 1
}

if [[ $# -lt 2 ]]; then
  usage
fi

INPUT="$1"
OUTPUT="$2"
shift 2

THEME=""
BACKGROUND="transparent"
CONFIG=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --theme)
      [[ $# -lt 2 ]] && { echo "Error: --theme requires a value" >&2; exit 1; }
      THEME="$2"
      shift 2
      ;;
    --background)
      [[ $# -lt 2 ]] && { echo "Error: --background requires a value" >&2; exit 1; }
      BACKGROUND="$2"
      shift 2
      ;;
    --config)
      [[ $# -lt 2 ]] && { echo "Error: --config requires a value" >&2; exit 1; }
      CONFIG="$2"
      shift 2
      ;;
    *)
      echo "Error: Unknown option: $1" >&2
      usage
      ;;
  esac
done

# Validate input
if [[ ! -f "$INPUT" ]]; then
  echo "Error: Input file not found: $INPUT" >&2
  exit 1
fi

if [[ ! -s "$INPUT" ]]; then
  echo "Error: Input file is empty: $INPUT" >&2
  exit 1
fi

# Build mmdc command
MMDC_ARGS=(-i "$INPUT" -o "$OUTPUT" -b "$BACKGROUND")

if [[ -n "$THEME" ]]; then
  MMDC_ARGS+=(-t "$THEME")
fi

if [[ -n "$CONFIG" ]]; then
  if [[ ! -f "$CONFIG" ]]; then
    echo "Error: Config file not found: $CONFIG" >&2
    exit 1
  fi
  MMDC_ARGS+=(-c "$CONFIG")
fi

# Run mmdc
if npx --yes -p "@mermaid-js/mermaid-cli@${MMDC_VERSION}" mmdc "${MMDC_ARGS[@]}"; then
  OUTPUT_ABS="$(cd "$(dirname "$OUTPUT")" && pwd)/$(basename "$OUTPUT")"
  SIZE=$(stat --printf="%s" "$OUTPUT_ABS" 2>/dev/null || stat -f%z "$OUTPUT_ABS" 2>/dev/null || echo "unknown")
  echo "Rendered: $OUTPUT_ABS ($SIZE bytes)"
else
  echo "Error: Render failed" >&2
  exit 2
fi
