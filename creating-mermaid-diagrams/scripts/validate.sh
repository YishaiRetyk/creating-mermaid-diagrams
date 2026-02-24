#!/usr/bin/env bash
set -euo pipefail

# Validates mermaid syntax without producing output
# Usage: validate.sh <input.mmd>
#
# Environment variables:
#   MMDC_VERSION  - mermaid-cli version to use (default: 11.12.0)

MMDC_VERSION="${MMDC_VERSION:-11.12.0}"

if [[ $# -lt 1 ]]; then
  echo "Usage: $(basename "$0") <input.mmd>"
  exit 1
fi

INPUT="$1"

if [[ ! -f "$INPUT" ]]; then
  echo "Error: Input file not found: $INPUT" >&2
  exit 1
fi

if [[ ! -s "$INPUT" ]]; then
  echo "Error: Input file is empty: $INPUT" >&2
  exit 1
fi

TMPFILE="$(mktemp /tmp/mermaid-validate-XXXXXX.svg)"
trap 'rm -f "$TMPFILE"' EXIT

if STDERR=$(npx --yes -p "@mermaid-js/mermaid-cli@${MMDC_VERSION}" mmdc -i "$INPUT" -o "$TMPFILE" 2>&1); then
  echo "Valid mermaid syntax: $INPUT"
  exit 0
else
  echo "Syntax error in: $INPUT" >&2
  if [[ -n "$STDERR" ]]; then
    echo "$STDERR" >&2
  fi
  exit 2
fi
