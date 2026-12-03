# Workflow 02: Motion transfer (character still + driving video → the character performs it)

Status: **designed, not yet run.** Baseline graph: `templates/video_wan_animate2.json` (official Comfy template, downloaded 2026-12-03).
Model/node facts are [V] from the live catalog. Settings marked [T] come from the template; [H] values are our starting points to test.

## When to use it
One character (or a few, see limits) performs a motion from a driver clip, in **the world of the character still** (the still's background becomes the set).
This is the default for "unexpected talent" pieces: a period character dances, a knight skateboards (without a board, see limits).

## Pipeline
```
character still (Workflow 01)  ──┐
driving clip (Workflow 06)  ─────┼─► WanAnimate2ToVideo ─► KSampler (context windows) ─► VAE decode ─► CreateVideo ─► SaveVideo
prompts (character, motion) ─────┘                                                         └─► Workflow 07 (SeedVR2 upscale, grain, grade)
```
1. **Prep the driver locally** (`scripts/prep_driving_clip.sh`): trim, crop 9:16 without stretching, set fps, strip audio, keep it under 50 MiB.
   The template's driver is portrait 9:16 and 30 fps [T].
2. **Frame the still like the driver's first frame**: same subject size, camera height, full body if the driver is full body, similar stance.
   This is still the single biggest quality factor for every motion-transfer model [D].
3. Upload both with `upload_file` (→ `curl PUT`). Use the returned `name`s.
4. Run the template with overrides (no graph rebuild):
   - `input_overrides`: node `189` → `{"image": <still>}`, node `240` → `{"file": <driver>}` (the demo inputs stay in otherwise).
   - `slot_overrides` (subgraph `672`, "Motion Transfer (Wan Animate 2)"):

| Slot | Template default [T] | Our start [H] | Notes |
|---|---|---|---|
| `672.text_1` (character + background description) | cartoon demo | full description of the still: who, wardrobe, set | describe what must stay |
| `672.text_2` (motion prompt) | street-dance demo | the motion in plain verbs + "camera static, background stationary" | |
| `672.text` (negative) | Wan default (Chinese) | keep, append "extra limbs, morphing clothes, warped background, plastic skin" | |
| `672.resize_type.width / height` | 482 / 854 | **482 / 854** for the test; 720 / 1280 for the hero | keep 9:16, multiples of 16 work best |
| `672.value` (frames per window) | 81 | 81 | context windows handle longer clips (21-frame context, 8 overlap) [T] |
| `672.unet_name` | `wan_animate_2_int8_convrot.safetensors` | same (test) → `wan_animate_2_bf16` if detail is soft | distilled variant exists (`video_wan_animate2_distilled`) |
| `672.lora_name` | lightx2v 480p distill | same | low steps, cfg 1 |
| `672.pose_strength` | 1.0 | 1.0; 0.8 if limbs over-stretch to match a differently built driver | |
| `672.pose_end_percent` | 1.0 | 1.0; try 0.7 to loosen fine detail and keep the still's look | |
| `672.reference_image_strength` | 1.0 | 1.0; **1.2** if the face drifts | above 1 tightens identity |
| `672.switch` | false | false | template branch switch; leave |
| `291.*` (Video Stitch) | side-by-side driver+output preview | keep for QC; we use the clean output for the edit | |

5. `wait_for_job` → `get_output` → download → `scripts/qc_frames.sh` at 8 fps.

## Known limits (plan around them)
- **Animation only**: Wan Animate 2 has no replacement mode (no background/mask inputs) [V]. Background = the still's world, re-rendered each frame;
  a static camera in the driver is safest. For keeping a **real plate**, use `CHARACTER_REPLACEMENT.md`.
- **Multi-person**: no identity binding; people can blend in multi-subject drivers [D, arXiv 2026]. For 2+ characters use SCAIL-2 (per-identity masks).
- **Hands on objects** slide; generated props (balls, boards) are invented by the model [D]. No props in first tests.
- **Turns and back views** cause identity drift. SCAIL-2 accepts extra reference views (back/close-up); Wan Animate 2 takes one image.
- Output at 480p needs the upscale pass for 1080×1920 (Workflow 07).

## Alternatives on the same platform
| Need | Use |
|---|---|
| Faster/cheaper drafts | `video_wan_animate2_distilled` |
| Older but replacement-capable | `video_wan2_2_14B_animate` (`WanAnimateToVideo`, ViTPose/face preprocessing, relight LoRA) |
| Several characters, or extra reference views | SCAIL-2 (`video_wan21_scail2_character_replacement_int8`), animation mode |
