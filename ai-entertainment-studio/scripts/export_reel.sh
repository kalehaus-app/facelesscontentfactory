#!/usr/bin/env bash
# Final delivery export: 1080x1920, H.264 High, yuv420p, AAC 48k, faststart.
# Never stretches: crops to 9:16 (MODE=crop, default) or blur-pads (MODE=pad).
# Optional subtle film grain for "real footage" texture (GRAIN=0..20, default 0).
# Usage: [MODE=crop|pad] [FPS=30] [GRAIN=6] scripts/export_reel.sh <in> <out.mp4>
set -euo pipefail
IN="${1:?in}"; OUT="${2:?out}"
MODE="${MODE:-crop}"; FPS="${FPS:-30}"; GRAIN="${GRAIN:-0}"
if [ "$MODE" = "pad" ]; then
  VF="split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,gblur=sigma=30[bg];[b]scale=1080:1920:force_original_aspect_ratio=decrease[fg];[bg][fg]overlay=(W-w)/2:(H-h)/2"
else
  VF="scale=1080:1920:force_original_aspect_ratio=increase:flags=lanczos,crop=1080:1920"
fi
[ "$GRAIN" != "0" ] && VF="$VF,noise=alls=$GRAIN:allf=t"
VF="$VF,fps=$FPS,setsar=1,format=yuv420p"
HAS_AUDIO=$(ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "$IN" | head -1)
if [ -n "$HAS_AUDIO" ]; then AIN=(); AMAP="0:a"; else AIN=(-f lavfi -i anullsrc=r=48000:cl=stereo); AMAP="1:a"; fi
ffmpeg -hide_banner -loglevel error -y -i "$IN" "${AIN[@]}" -filter_complex "[0:v]$VF[v]" -map "[v]" -map "$AMAP" -shortest \
  -c:v libx264 -profile:v high -preset slow -crf 17 -maxrate 12M -bufsize 24M \
  -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUT"
ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate:format=duration,size -of default=nw=1 "$OUT"
