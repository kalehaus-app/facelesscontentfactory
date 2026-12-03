#!/usr/bin/env bash
# Prepare a driving-motion clip for motion transfer (Kling Motion Control / Genjutsu / Wan Animate).
# Trims, crops to 9:16 without stretching, normalises fps, strips audio.
# Usage: scripts/prep_driving_clip.sh <in> <out.mp4> <start_s> <duration_s> [fps] [crop_x_center 0..1]
#   crop_x_center lets you keep the performer in frame when cropping a 16:9 source (default 0.5).
set -euo pipefail
IN="${1:?in}"; OUT="${2:?out}"; SS="${3:?start}"; T="${4:?duration}"
FPS="${5:-30}"; CX="${6:-0.5}"
ffmpeg -hide_banner -loglevel error -y -ss "$SS" -t "$T" -i "$IN" -an \
  -vf "crop='min(iw,ih*9/16)':'min(ih,iw*16/9)':'(iw-min(iw,ih*9/16))*$CX':'(ih-min(ih,iw*16/9))/2',scale=1080:1920:flags=lanczos,fps=$FPS,setsar=1" \
  -c:v libx264 -preset slow -crf 16 -pix_fmt yuv420p -movflags +faststart "$OUT"
ffprobe -v error -show_entries stream=width,height,r_frame_rate:format=duration -of default=nw=1 "$OUT"
