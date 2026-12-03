# Production workflows 01–08 (ComfyUI-first)

Updated 2026-12-03. Engine: **Comfy Cloud**, driven from Claude Code through the hosted MCP (`comfyui/INFRASTRUCTURE.md`).
Status of each workflow is in `comfyui/WORKFLOW_REGISTRY.json`. **Every ComfyUI workflow is "designed" (never run)** until a production log
says otherwise. Model file names: `comfyui/MODEL_INVENTORY.md`. Labels: [V] verified by our tool calls · [T] from the official
template · [D] vendor docs · [H] our hypothesis.

Higgsfield is **not used for this project's generations** unless the user asks. The connection stays for other projects.

## Standard run procedure (every workflow)
1. Start from the official template in `comfyui/templates/`. Change inputs with `run_template` + `input_overrides` / `slot_overrides`;
   don't rebuild the graph. If a graph must change, save the edited API-format JSON as `comfyui/saved/<WF>_v<N>.json`.
2. Prep inputs locally (FFmpeg) and upload with `upload_file` (≤50 MiB per file, returned `curl PUT`).
3. **Quote before running.** Partner nodes: `estimate_credits`. Open models: GPU seconds × 0.266 credits (table in INFRASTRUCTURE.md §4).
   Post the quote in chat and wait for approval.
4. `wait_for_job` → `get_output` → download → `scripts/qc_frames.sh <clip> logs/qc/<name> 8`. Look at the frames before judging.
5. Log the seed, parameters, actual `gpu_seconds` (`get_billing_activity`), cost and QC score in the production folder, then update the registry.

---

## Workflow 01
### Character reference creation
One hero still per character, framed for the driver, plus turnaround views (front, ¾, profile, back, full body) to keep the character consistent.
- **Models:** FLUX.2 Dev (`image_flux2`, multi-reference) or Qwen Image 2.1 (`image_qwen_image_2_1_t2i`) for the hero still.
  Qwen Image Edit 2511 (`image_qwen_image_edit_2511_int8`) makes the other views from the hero ("same person, turn to profile, same wardrobe and light").
- **Recipe:** write the prompt like a photo caption (wardrobe, era, set, lens, light), never "cinematic, 8k". Frame it like the driver's first
  frame (same camera height, subject size and stance). Fix the seed per character.
- **Later (Creator plan):** train a character LoRA once a recurring character is settled.
- **QC:** skin texture, hands, period-correct fabric and props, no text artefacts, **no resemblance to any real actor**.

## Workflow 02
### Motion transfer (still + driver → performance)
Full recipe: `comfyui/MOTION_TRANSFER.md`. **Wan Animate 2** (`video_wan_animate2`); the distilled variant for drafts.
The still's world becomes the set, and a static driver camera is safest. Draft at 482×854, hero at 720×1280, then Workflow 07.

## Workflow 03
### Video character replacement (keep the plate, swap the performer)
Full recipe: `comfyui/CHARACTER_REPLACEMENT.md`. Wan 2.2 Animate replacement mode (auto SAM2 mask + relight LoRA) for one person;
SCAIL-2 replacement mode for several people or extra reference views. The source footage must be ours or licensed for AI processing.

## Workflow 04
### Scene restyling (same motion and camera, new world and cast)
Full recipe: `comfyui/SCENE_RESTYLING.md`. Wan VACE with a depth+pose control video and a restyled first frame (Qwen Edit / FLUX.2).
Variants: object or wardrobe swap with SAM3; a sim2real LoRA for CG drivers.

## Workflow 05
### Multi-character scenes
1. **Same choreography, 2–3 people:** SCAIL-2 with a per-identity coloured SAM3 mask and one reference image per identity [V node / H quality].
2. **Different actions, locked camera:** one pass per character on the same background plate, composited in ComfyUI
   (SAM3 mask + `ImageCompositeMasked`) or with an FFmpeg overlay. A locked camera is required.
3. **Crowds and extras:** keep them in the background still (Workflow 01) and let motion transfer animate them lightly. Avoid small faces.
4. **Dialogue:** shot/reverse-shot from separate stills with matched light; talking motion from MiniMax H3 r2v with an audio reference [D, untested].
- Known risk: Wan Animate 2 blends identities in multi-person drivers [D]. Don't use it for two or more people.

## Workflow 06
### Driving footage generation (our own drivers, no stock-licence questions)
Detail and sources: `MOTION_SOURCES.md`.
- **Wan 2.2 14B T2V** (`video_wan2_2_14B_t2v`, 4-step lightx2v): an anonymous performer in a plain studio, locked camera, full body,
  9:16, plain clothes. The prompt names the motion in verbs and tempo. Cheapest route [H: ~50–100 credits per 5 s].
- **Wan Dancer** (`video_wan_dancer`): music-driven dance generation [D, untested].
- **MiniMax H3** (open weights on Cloud): one pass, can follow an audio reference [D].
- Partner fallback: Kling 4.0 T2V, 474 credits per 10 s (live quote).
- Later: Blender mannequin + mocap → VACE `ditto_sim2real` LoRA → photoreal driver (a Workflow 04 variant).
- **Driver QC:** full body in frame for the whole clip, no cuts, no camera move unless intended, clean limbs, no props unless needed.

## Workflow 07
### Cinematic finishing
1. **Upscale** to 1080×1920 with SeedVR2 3B int8 (`utility_seedvr2_3b_int8_upscale_video`); RelayVSR as an alternative. Only on clips we keep.
2. **Temporal clean-up** if it flickers: a low-denoise second pass, or FFmpeg `deflicker`/`tmix` locally [H].
3. **Grade and texture locally:** `scripts/export_reel.sh` (`GRAIN=4..8`, crop, encode) plus a genre LUT or curves in FFmpeg.
   Don't oversharpen: SeedVR2 can over-crisp skin, so check pores and hair at 100%.
4. Generate at the genre frame rate (24 period, 30 sitcom). No interpolation by default.

## Workflow 08
### Automated editing and export (local FFmpeg). Tested on synthetic clips.
- `scripts/analyze_reference.sh`: specs, cut list, contact sheet, a keyframe per shot.
- `scripts/prep_driving_clip.sh`: trim, crop to 9:16 without stretching, set fps, strip audio. Keep the output under 50 MiB for upload.
- `scripts/qc_frames.sh`: dense frame strips for inspection.
- `scripts/export_reel.sh`: 1080×1920 H.264 High, AAC 48 kHz, faststart; `MODE=crop|pad`, `GRAIN=0..20`.
- House rules: hard cuts, room tone under everything, no burned-in captions or music unless asked.

---

## Map from the old A–E workflows (Higgsfield era)
| Old | New |
|---|---|
| A: motion transfer (Kling MC) | **02** Wan Animate 2 |
| B: replacement (Isekai) | **03** Wan 2.2 Animate replace / SCAIL-2 |
| B2: whole-scene restyle (Kling 4.0 / Seedance video-edit) | **04** Wan VACE |
| C: cinematic scene from a still | **01** still → Wan 2.2 I2V or MiniMax H3; partner Kling/Veo only if needed |
| D: multi-character | **05** |
| E: FFmpeg editing | **08** (unchanged) |
