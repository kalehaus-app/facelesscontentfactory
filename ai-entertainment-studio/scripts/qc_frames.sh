#!/usr/bin/env bash
# QC helper for a generated clip: dense frame strip so foot/ball contact, hands and face drift can be inspected.
# Usage: scripts/qc_frames.sh <clip> [out_dir] [frames_per_second=4]
set -euo pipefail
IN="${1:?clip}"; OUT="${2:-logs/qc/$(basename "${IN%.*}")}"; R="${3:-4}"
mkdir -p "$OUT"
ffmpeg -hide_banner -loglevel error -y -i "$IN" -vf "fps=$R,scale=360:-2" -q:v 3 "$OUT/f_%04d.jpg"
ffmpeg -hide_banner -loglevel error -y -i "$IN" -vf "fps=$R,scale=270:-2,tile=6x4:padding=3" -frames:v 1 "$OUT/strip.jpg" || true
echo "frames: $(ls "$OUT"/f_*.jpg | wc -l) -> $OUT (strip.jpg = first 24 samples)"
