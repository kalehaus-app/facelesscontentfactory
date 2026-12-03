# Workflow 03: Video character replacement (keep the plate, swap the performer)

Status: **designed, not yet run.** Baselines: `templates/template_purz_wan22_animate_auto_character_replace.json` (Wan 2.2 Animate, auto mask),
`templates/video_wan2_2_14B_animate.json` (official, manual inputs), `templates/video_wan21_scail2_character_replacement_int8.json` (SCAIL-2).

## When to use it
The source video already has what we can't generate well: **real camera movement, a real environment, real prop physics, real contact**.
We only swap who is in it. That is the route the reference analysis points to for ball/prop action (`references/inspiration/ANALYSIS.md`, jake_01).
The source performance must be ours or licensed for AI processing (`../MOTION_SOURCES.md`, `../RESTRICTIONS.md`).

## Option A: Wan 2.2 Animate, replacement mode (one person)
Node `WanAnimateToVideo` [V] inputs: `reference_image` (new character), `pose_video` + `face_video` (from ViTPose/face detection of the source),
**`background_video`** (the source with the person masked out), **`character_mask`** (where to paint the new person), `continue_motion` (chunking).
The auto template builds the mask with **SAM2 + ViTPose + `GrowMaskWithBlur` + `BlockifyMask`** and relights with `WanAnimate_relight_lora_fp16` [T].

| Setting | Template [T] | Start [H] |
|---|---|---|
| Model | `Wan2_2-Animate-14B_fp8_e4m3fn_scaled_KJ.safetensors` + relight LoRA + lightx2v LoRA | same |
| Resolution | width/height slots 720×720 → scaled 832×480 | **480×832 portrait** test, 720×1280 hero |
| Frames per chunk | 77 (`continue_motion_max_frames` 5) | 77 |
| Sampler | KSampler 6 steps, cfg 1, euler/simple; ModelSamplingSD3 shift 8 | same |
| fps | from source (`344.fps`) | 24 or 30 to match the genre |
| Prompt `344.text` | "the person is dancing" | describe the new character + action |

Mask tips: grow the mask enough to cover the source performer's silhouette **plus loose clothing** (a gown or cape wider than the source body
needs a bigger mask or the old outline shows) [H]. Check the mask preview output before judging the result.

## Option B: SCAIL-2, replacement mode (multi-character, extra views)
Node `WanSCAILToVideo` [V]: `replacement_mode=true` expects a **white-background, per-identity coloured SAM3 mask video** (`pose_video_mask`);
`reference_image` batch = primary reference + extra views (back, close-up, occluded background) with matching coloured `reference_image_mask`s;
chunk extension with `previous_frames` (5-frame anchor, 81-frame chunks). Template defaults: 512×896, 65 frames, 6 steps, cfg 1, shift 5,
`wan2.1_14B_SCAIL_2_int8_convrot` + `wan2.1_SCAIL_2_DPO_lora_bf16` + lightx2v 0.8 [T]. A replacement relighting LoRA exists upstream [D].
Use for: 2–3 people swapped at once, or one character whose back/side must stay on-model.

## Option C: partner fallbacks (credits per generation)
`api_kling_omni_v2v` (Kling O1 video edit with reference images), Seedance 2.0 character-swap template (Gemini + GPT Image + Seedance; expensive, multi-node).
Use only if A and B fail QC on a given shot.

## QC specific to replacement
- Camera move, parallax and background identical to the source? (Diff a background patch away from the person.)
- Hands on real objects still touching? Shadows and contact on the floor plausible?
- Old performer's outline leaking at the mask edge? Other people in frame untouched?
- Relighting: does the new character's light direction match the plate?
