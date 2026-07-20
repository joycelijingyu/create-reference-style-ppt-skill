#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <deck.pptx>" >&2
  exit 2
fi

deck="$1"
if [ ! -f "$deck" ]; then
  echo "PPTX not found: $deck" >&2
  exit 1
fi

skill_dir="${CODEX_HOME:-$HOME/.codex}/skills/builtins/presentations"
validator="$skill_dir/container_tools/slides_test.py"

if [ ! -f "$validator" ]; then
  echo "Presentation validator not found: $validator" >&2
  exit 1
fi

python3 "$validator" "$deck"

