#!/usr/bin/env bash
# Reverse-engineer a reference video: specs, shot cuts, contact sheet, per-shot keyframes.
# Usage: scripts/analyze_reference.sh <video> [out_dir] [scene_threshold]
# Output: <out_dir>/specs.txt, cuts.txt, contact_sheet.jpg, shots/shot_XX.jpg
set -euo pipefail
IN="${1:?usage: analyze_reference.sh <video> [out_dir] [scene_threshold]}"
OUT="${2:-logs/analysis/$(basename "${IN%.*}")}"
THRESH="${3:-0.30}"
mkdir -p "$OUT/shots"

# 1. Specs
ffprobe -v error -show_entries \
  format=duration,bit_rate:stream=codec_type,codec_name,width,height,r_frame_rate,sample_rate,channels \
  -of default=noprint_wrappers=1 "$IN" > "$OUT/specs.txt"
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$IN")

# 2. Shot boundaries (scene-change detection)
ffmpeg -hide_banner -nostats -i "$IN" -filter:v "select='gt(scene,$THRESH)',showinfo" -an -f null - 2>&1 \
  | grep -o 'pts_time:[0-9.]*' | cut -d: -f2 > "$OUT/cuts.txt" || true
{
  echo "duration_s=$DUR"
  echo "cuts_detected=$(wc -l < "$OUT/cuts.txt") (threshold $THRESH)"
  prev=0; i=1
  while read -r t; do printf 'shot %02d: %6.2fs -> %6.2fs (%.2fs)\n' $i "$prev" "$t" "$(echo "$t-$prev" | bc -l)"; prev=$t; i=$((i+1)); done < "$OUT/cuts.txt"
  printf 'shot %02d: %6.2fs -> %6.2fs (%.2fs)\n' $i "$prev" "$DUR" "$(echo "$DUR-$prev" | bc -l)"
} >> "$OUT/specs.txt"

# 3. Contact sheet: 4x4 grid sampled evenly across the clip
N=16
FPS=$(echo "$N/$DUR" | bc -l)
ffmpeg -hide_banner -loglevel error -y -i "$IN" \
  -vf "fps=$FPS,scale=320:-2,tile=4x4:padding=4:margin=4" -frames:v 1 "$OUT/contact_sheet.jpg"

# 4. One keyframe from the middle of each shot
prev=0; i=1
for t in $(cat "$OUT/cuts.txt") "$DUR"; do
  mid=$(echo "($prev+$t)/2" | bc -l)
  ffmpeg -hide_banner -loglevel error -y -ss "$mid" -i "$IN" -frames:v 1 -q:v 3 "$OUT/shots/shot_$(printf %02d $i).jpg"
  prev=$t; i=$((i+1))
done

cat "$OUT/specs.txt"
echo "-> $OUT"
