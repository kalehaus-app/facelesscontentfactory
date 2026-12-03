# Model matrix: which model for which job

Last checked: 2026-12-03. Labels: **[V]** verified in our own tool calls · **[T]** read from an official template · **[D]** vendor docs/search,
not tested by us · **[H]** hypothesis. **Nothing below has been generated yet.** Update after each test.
File names and templates: `comfyui/MODEL_INVENTORY.md`. Workflow numbers: `WORKFLOWS.md`.

## Primary: Comfy Cloud (MCP connected and authenticated [V]; running jobs needs a paid plan)

| Job | Model (on Cloud [V]) | Template | Workflow | Notes |
|---|---|---|---|---|
| Character stills | **FLUX.2 Dev**, **Qwen Image 2.1** | `image_flux2`, `image_qwen_image_2_1_t2i` | 01 | Photo-caption prompts; fixed seed per character |
| Turnaround views / still edits | **Qwen Image Edit 2511** (int8) | `image_qwen_image_edit_2511_int8` | 01, 04 | Same person, new angle; restyles frame 1 for VACE |
| Still + driver → performance | **Wan Animate 2** (int8/bf16, distilled) | `video_wan_animate2`(`_distilled`) | 02 | Animation only, no replacement inputs [V]; no pose preprocessing needed [V] |
| Replace one performer, keep the plate | **Wan 2.2 Animate 14B** + relight LoRA | `template_purz_wan22_animate_auto_character_replace`, `video_wan2_2_14B_animate` | 03 | `background_video` + `character_mask` inputs [V] |
| Replace 2–3 performers / extra views | **SCAIL-2** (int8 + DPO LoRA) | `video_wan21_scail2_character_replacement_int8` | 03, 05 | `replacement_mode`, per-identity SAM3 masks [V] |
| Whole-scene restyle | **Wan 2.1 VACE 14B**, Wan 2.2 Fun VACE A14B | `video_wan_vace_14B_v2v`, `templates_shane_video_restyle` | 04 | Depth/pose control video + reference frame |
| CG/mannequin → photoreal | VACE + `ditto_sim2real` LoRA | (VACE template + LoRA) | 04, 06 | [H] untested |
| Driver generation | **Wan 2.2 14B T2V** (lightx2v 4-step), **Wan Dancer**, **MiniMax H3** | `video_wan2_2_14B_t2v`, `video_wan_dancer` | 06 | No real person in the driver |
| Image → video shots (establishing, reactions) | Wan 2.2 I2V, MiniMax H3 | Wan 2.2 I2V templates | 01→07 | Partner fallbacks below |
| Masks / tracking | SAM2, **SAM3** (text-prompted) | `utility_video_segment_sam3` | 03, 04, 05 | |
| Pose / face | ViTPose, DWPose, face detection | in the Wan 2.2 Animate templates | 03 | |
| Upscale / restore | **SeedVR2 3B int8**, RelayVSR | `utility_seedvr2_3b_int8_upscale_video` | 07 | Only on clips we keep |
| Partner APIs (same credits) | Kling 4.0 / O1, Veo, Seedance 2.0, Nano Banana, GPT Image… | `api_*` templates | fallback | Priced exactly by `estimate_credits`, e.g. Kling 4.0 T2V 10 s = **474 credits** [V] |

Cost basis: GPU time **0.266 credits/s**, about 211 credits = $1 [D/3P]. `estimate_credits` prices only partner nodes [V], so open-model runs
are estimated from GPU time and corrected from `get_billing_activity` after each run (INFRASTRUCTURE.md §4).

## Default picks (until tests say otherwise)

| Video type | First choice | Fallback |
|---|---|---|
| Unexpected talent, one character (dance, gesture) | WF02 Wan Animate 2 + WF06 generated driver | WF03 Wan 2.2 Animate replace on a licensed performance |
| Ball/prop-heavy action | WF03/WF04 on real or licensed footage (the prop is real pixels) [H] | Partner Kling O1 video edit |
| Several characters, same choreography | WF05 SCAIL-2 | One pass per character + composite (locked camera) |
| Cinematic establishing / reaction shots | WF01 still → Wan 2.2 I2V | MiniMax H3; partner Veo/Kling |
| Dialogue / lip sync | MiniMax H3 r2v with audio reference [D] | Shot/reverse-shot, minimal mouth movement |
| Full-scene parody of a real-footage shot | WF04 VACE restyle | WF03 SCAIL-2 replace |

## Not for this project's generations: Higgsfield (kept connected for other projects)
Per the user (2026-12-03), Higgsfield is **not used for this project's generations unless they ask**. The connection is not removed.
For the record, as checked 2026-12-03: Ultra plan, 4,628 credits; motion transfer `kling3_0_motion_control` (std 14 / pro 22 credits, quoted without media),
Genjutsu `hf_mult_motion_control`, Isekai `cameo` (20 credits, 2 free gens), `kling4_0` video-edit (25 for 720p 10 s), `seedance_2_5` video_edit (75),
`cinematic_studio_video_4_0` (128 for 8 s 1080p), `intone` + `sync_so` for dialogue. Its GPU catalog has no Wan Animate.
