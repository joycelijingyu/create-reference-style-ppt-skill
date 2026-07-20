#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <rendered-slide-dir> <output-dir>" >&2
  exit 2
fi

input_dir="$1"
output_dir="$2"

if ! command -v montage >/dev/null 2>&1; then
  echo "ImageMagick montage is required." >&2
  exit 1
fi

mkdir -p "$output_dir"
mapfile -t slides < <(find "$input_dir" -maxdepth 1 -type f -name 'slide-*.png' | sort)

if [ "${#slides[@]}" -eq 0 ]; then
  echo "No slide-*.png files found in $input_dir" >&2
  exit 1
fi

group=1
for ((i=0; i<${#slides[@]}; i+=4)); do
  chunk=("${slides[@]:i:4}")
  output_file="$output_dir/preview-$(printf '%02d' "$group").png"
  montage "${chunk[@]}" -tile 2x2 -geometry 640x360+14+14 -background '#D9D9D4' "$output_file"
  echo "$output_file"
  group=$((group + 1))
done

