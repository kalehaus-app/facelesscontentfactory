# Workflow 04: Full-scene restyling (same motion and camera, new world and cast)

Status: **designed, not yet run.** Baselines: `templates/video_wan_vace_14B_v2v.json` (Wan 2.1 VACE control video),
`templates/templates_shane_video_restyle.json` (VACE + stylised reference image).

## When to use it
A licensed or generated performance with several people, real props and camera moves, turned into a different setting (office → Edwardian ballroom)
while keeping the choreography, contact and camera language. This is our best open-model hypothesis for jake_01-style multi-person action [H].

## Recipe (VACE control-video restyle)
1. **Source**: licensed performance or a generated driver (Workflow 06). 5–10 s, ≤50 MiB.
2. **Restyled first frame** (the look anchor): extract frame 1 → restyle it with **Qwen Image Edit 2511** or **FLUX.2 Dev** multi-reference
   (character sheets + environment plate as references) → this still defines the new world.
3. **Control video**: depth (Depth Anything V2/V3) and/or pose (DWPose) from the source. Depth keeps the set geometry and prop positions;
   pose keeps the people. Start with depth+pose blended [H].
4. **Generate**: Wan VACE (`wan2.1_vace_14B_fp16` or Wan 2.2 Fun VACE A14B high/low) with control video + reference image (the restyled frame 1) + prompt.
5. **Optional subject repair**: run Workflow 03 on the hero character afterwards for a tighter identity lock.
6. Workflow 07 finishing.

## Variants
- **Keep the background, change only objects/wardrobe**: `templates_shane_change_any_objects` (SAM3 mask by text prompt → VACE inpaint).
- **CG/mannequin driver → real**: VACE + `Wan21_14B_VACE_lora_ditto_sim2real` LoRA turns a Blender render into a photoreal plate (worth testing for Workflow 06) [H].
- **MiniMax H3 reference-to-video** (`video_minimax_h3_r2v`): up to 9 images + 3 videos + 3 audio clips → a new clip that follows the reference video's
  motion and camera. Less control than VACE, but one pass and it produces audio [D, untested].

## Limits
- VACE is Wan 2.1/2.2 generation quality: textures can go soft; plan an upscale.
- Fast motion and many small faces (crowds) degrade. Keep hero faces large in frame.
- Strong restyles fight the control signal; lower control strength if the new world won't "take", raise it if the motion drifts.
