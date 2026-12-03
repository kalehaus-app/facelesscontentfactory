# Production workflows A–E

Status of each: **untested** until a production log says otherwise. Model choices are in `MODEL_MATRIX.md`.

## A: Image-to-video motion transfer
Character still + driving video → the character performs the motion.
1. `scripts/prep_driving_clip.sh` to trim to the best 5–12 s, crop to 9:16 (no stretch), 30 fps, strip audio.
2. Generate the character still **framed like the driving clip's first frame** (same camera height, full body, similar pose and lens). This matters most for quality.
3. Upload both (`media_upload` → PUT → `media_confirm`), then quote and get approval.
4. `kling3_0_motion_control` std (`background_source=input_image` for a new set; `input_video` to keep the driver's room) → QC → pro only if std is close.
5. QC with `scripts/qc_frames.sh <clip> logs/qc/<name> 8`.

## B: Video-to-video character replacement
Authorised performance video + character photo → same performance, new performer.
- Higgsfield `cameo` (Isekai): 4–30 s source, 1–10 photos, keeps motion, framing and sound. Consent is required for every real face; we only use generated fictional characters or consenting people.
- Fallback: Wan 2.2 Animate **replace** mode on Comfy Cloud (needs a subscription and approval). `hf_mult_replace_object` for wardrobe or prop swaps.
- Check: camera move kept? shadows and contact? hands on objects? second person untouched?

## B2: Whole-scene restyle of a licensed real performance
Licensed real footage (several people, a real prop) → the same motion, camera and prop physics, with new original characters and a new world.
- Higgsfield `kling4_0` mode `video-edit` (cheapest), `seedance_2_5` mode `video_edit`/`omni_reference` with `video_references`, `kling_video_edit`.
- Comfy fallback: Wan VACE / Wan Animate replace (on hold).
- Best for: multi-person action, ball/board props, crowds. The source footage needs rights for AI processing (see `MOTION_SOURCES.md`).

## C: Cinematic scene generation
Concept + start frame (a still we designed) + camera/lighting direction → a clip that looks like part of a real show.
- Start from a still made with `gpt_image_2_6` / `soul_cinematic`, then i2v with `kling4_0` (cheap) or `cinematic_studio_video_4_0` (cost 128 for 8 s at 1080p; use it for hero shots).
- Prompt structure: format/era · lens/camera behaviour · light source · action (one verb) · what must NOT happen.

## D: Multi-character interactions
- Same choreography for several people → Genjutsu (1–49 subject images, one driver).
- Dialogue → `intone` (characters + location + audio), or shot/reverse-shot from separate stills with matched lighting, cut in the edit.
- Fallback: generate each character in its own pass on the same plate, then composite (FFmpeg overlay with mask) only when the camera is locked.

## E: Automated editing (local FFmpeg)
- `scripts/analyze_reference.sh`: specs, cut list, contact sheet, a keyframe per shot.
- `scripts/prep_driving_clip.sh`: motion-input prep.
- `scripts/qc_frames.sh`: dense frame strips for inspection.
- `scripts/export_reel.sh`: 1080×1920 H.264 High, AAC 48 kHz, faststart; `MODE=crop|pad`, `GRAIN=0..20` for a light sensor-noise texture.
- House rules: no transitions, no captions burned in, no music by default, hard cuts only, room tone under everything.
