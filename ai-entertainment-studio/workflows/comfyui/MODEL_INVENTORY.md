# Comfy Cloud model inventory (what is actually there)

Checked **2026-12-03** through the Comfy Cloud MCP (`search_models`, `search_templates`, `search_nodes`, `get_node`) on the production server
(`cloud.comfy.org`, MCP v0.93.0). Catalog: 2,433 model files (2,408 open-weight assets + 25 partner/API models), 815 templates, 3,939 nodes.
Labels: **[V]** seen in the live catalog by us · **[T]** used by an official template we downloaded · **[H]** hypothesis. **Nothing has been run yet.**
"In the catalog" ≠ "works for us". A model becomes **validated** only after a test in `productions/` passes QC.

Exact file names matter: Comfy loaders take the file name verbatim. Copy them from here.

## 1. Motion transfer / character animation / replacement

| Model | File(s) on Comfy Cloud [V] | What it does | Template [T] |
|---|---|---|---|
| **Wan Animate 2** (newest) | `wan_animate_2_bf16.safetensors`, `wan_animate_2_int8_convrot.safetensors`, `wan_animate_2_distill_bf16.safetensors`, `wan_animate_2_distill_int8_convrot.safetensors` | Image + driving video → the image's character performs the video's face, body and hand motion. **Reads raw video frames, no pose/skeleton preprocessing.** Node `WanAnimate2ToVideo` (core): `pose_strength`, `pose_start/end_percent`, `reference_image_strength`, `continue_motion` for chunked long clips. **No `background_video` / `character_mask` inputs, so it is animation-only: no replacement mode** [V via `get_node`] | `video_wan_animate2`, `video_wan_animate2_distilled` |
| **Wan 2.2 Animate 14B** | `wan2.2_animate_14B_bf16.safetensors`, `wan2.2_animate_14B_int8_convrot.safetensors`, `Wan2_2-Animate-14B_fp8_e4m3fn_scaled_KJ.safetensors` (+ e5m2 / v2 variants) | Animation **and replacement**. Node `WanAnimateToVideo` takes `face_video`, `pose_video`, **`background_video`, `character_mask`**. Replacement keeps the source plate and camera and swaps the masked person | `video_wan2_2_14B_animate`, `template_purz_wan22_animate_auto_character_replace` (SAM2 + ViTPose auto-mask), `templates_purz_wan22_animate_auto_full_scene` (uses a paid Nano Banana node) |
| Wan Animate relight LoRA | `WanAnimate_relight_lora_fp16.safetensors` (+ `_resized_…_dynamic_22`) | Relights the inserted character to match the plate (replacement mode) | used in the 2.2 templates |
| **SCAIL-2** (Wan 2.1 14B base) | `wan2.1_14B_SCAIL_2_fp16 / _fp8_scaled / _int8_convrot / _mxfp8 / _nvfp4_mxpf8_mix.safetensors`, LoRA `wan2.1_SCAIL_2_DPO_lora_bf16.safetensors` | Animation **and replacement** (`replacement_mode`), **multi-identity** via per-identity coloured SAM3 masks, **extra reference views** (back, close-up) per identity, chunk extension. The most capable open option for 2+ characters [V via `get_node WanSCAILToVideo`] | `video_wan21_scail2_character_replacement`, `…_int8` |
| Speed LoRA | `lightx2v_I2V_14B_480p_cfg_step_distill_rank64_bf16.safetensors` | 4–8-step, cfg 1 sampling. Every Animate template ships with it | all |
| Shared encoders | `umt5_xxl_fp8_e4m3fn_scaled.safetensors` (text), `clip_vision_h.safetensors`, `Wan2_1_VAE_bf16.safetensors` / `wan_2.1_vae.safetensors` | — | — |

Preprocessing nodes present [V]: `PoseAndFaceDetection`, `DrawViTPose`, `OnnxDetectionModelLoader` (`vitpose-l-wholebody.onnx`, `yolov10m.onnx`),
`PoseDetectionVitPoseToDWPose`, `FaceComposite`, SAM2 (`DownloadAndLoadSAM2Model`), the SAM3 pack (14 nodes), DWPose (6 model files).

## 2. Video generation (scenes, establishing shots, AI driving footage)

| Model | Files / route | Notes |
|---|---|---|
| Wan 2.2 A14B T2V / I2V | `Wan2_2-T2V-A14B-HIGH/LOW_fp8_*_KJ`, `Wan2_2-I2V-A14B-HIGH/LOW_fp8_*_KJ`, 4-step lightx2v variant | Open weights, GPU-billed. Template `video_wan2_2_14B_t2v` |
| Wan 2.2 TI2V 5B | `Wan2_2-TI2V-5B_fp8_*_KJ` | Cheaper, lower quality |
| **MiniMax H3** (open weights on Cloud) | `minimax_h3_*_pruned_int8_convrot` (t2v, i2v, **ref2va**, fl2va), `minimax_h3_character_swap_v1.1_ref2va_fro` LoRA, turbo LoRAs, ControlNet-union patch, latent upscaler | Templates `video_minimax_h3_t2v` / `_i2v` / **`_r2v`** (up to 9 images + 3 videos + **3 audio** refs → video **with audio**). Candidate for the jake_02 "performs a song" format |
| Wan 2.2 S2V 14B | `wan2.2_s2v_14B_fp8_scaled` | Speech/audio-driven video |
| Wan 2.2 Dancer | `wan2.2_dancer_14b_global/local_fp8_scaled` | Template `video_wan_dancer`: music + reference image → dance video. **A driving-footage generator** |
| Partner (API) video | `bfl/flux-3-video`, `minimax/hailuo-03-t2v`, `byteplus/seedance-2.0-t2v` (tiers incl. Seedance 2.5 / Flash), `kling/kling-v3-t2v`, `kling/kling-3.0-turbo-t2v`, `ltx/ltx-2-5-t2v`, `veo/veo-3-t2v` (3.1 / fast / lite) | Billed per generation in Comfy credits (spend-gated). I2V and R2V variants run as templates (`api_wan3_0_i2v`, `api_bytedance_seedance2_5_flash_i2v`, `api_kling_o3_i2v`, `api_kling_omni_v2v`, …) |
| Higgsfield Genjutsu as a partner node | template `api_higgsfield_genjutsu_motion_transfer` | **Not used**: project rule, no Higgsfield generations unless you ask |

## 3. Image generation and editing (character + environment references)

| Model | Files / route | Use |
|---|---|---|
| **FLUX.2 Dev** | `flux2-dev.safetensors`, `flux2_dev_fp8mixed.safetensors` | Photoreal stills with **multi-reference consistency**. Template `image_flux2` |
| FLUX.2 Klein 4B / 9B | `flux-2-klein-*` | Fast drafts, image edit (`image_flux2_klein_image_edit_9b_*`) |
| FLUX.3 Klein | `flux3_image_klein_bf16`, `_int8`, `_nvfp4` | Newest BFL open image weights [V]; no template checked yet |
| FLUX.1 family | `flux1-dev`, `flux1-krea-dev_fp8_scaled` (good photo realism), `flux1-dev-kontext` (edit), `flux1-fill-dev` (inpaint), canny/depth dev | Krea Dev is a strong "not-plastic" photo model **[H]** |
| **Qwen Image 2.1** | `qwen_image_2.1_bf16 / _int8`, `_turbo_*` | T2I + edit in one checkpoint. Templates `image_qwen_image_2_1_t2i`, `image_qwen_image_2_1_image_edit` (2 reference images) |
| **Qwen Image Edit 2511 / 2509** | `qwen_image_edit_2511_bf16 / _fp8mixed / _int8_convrot`, lightning variant | **Character-consistent edits**: turnarounds, outfits, angle changes. Templates `image_qwen_image_edit_2511_int8`, `image_qwen_image_edit_2509` (+ControlNet), `…_relight` |
| MiniMax H3 Image | `minimax_h3_image_pruned_*`, character-swap LoRA | `image_minimax_h3_image_character_swap`: put a reference character into a photo's pose and lighting |
| Partner images | `bfl/flux-2-pro`, `flux-2-max`, `flux-pro-1.1-ultra`, `flux-kontext-pro/max`, `vertexai/nano-banana-2 / -pro`, `openai/images-generations` (gpt-image), `qwen/qwen-image-3`, `byteplus` Seedream, `xai/grok-image-*`, `ideogram` | Per-image credits. `templates-character_sheet` (360° turnaround, Nano Banana Pro) |

LoRA: 797 LoRA files on Cloud. Importing **our own** trained character LoRAs depends on the plan (see `INFRASTRUCTURE.md`).

## 4. Supporting models

| Job | Available [V] | Template |
|---|---|---|
| Segmentation / video masks | SAM3 (`sam3`), SAM2 (12 files), EVF-SAM, BiRefNet, RMBG-1.4, BEN, vitmatte, face_parsing, Grounding-DINO, YOLO | `utility_video_segment_sam3`, `utility_image_segment_sam3` |
| Pose | DWPose, ViTPose-L wholebody, MediaPipe, **SAM 3D Body** (3D human mesh from video) | `utility_sam3d_body` |
| Depth | Depth Anything V2 / **V3**, Lotus, NormalCrafter | — |
| Video inpaint / control / restyle | Wan 2.1 VACE 14B, **Wan 2.2 Fun VACE A14B** (high/low), Wan 2.2 VACE T2V, **`Wan21_14B_VACE_lora_ditto_sim2real`** (CG→real LoRA) | `video_wan_vace_14B_v2v`, `video_wan_vace_inpainting`, `templates_shane_video_restyle`, `templates_shane_change_any_objects` (SAM3 + VACE) |
| ControlNet (image) | 45 ControlNet files; Qwen 2509 ControlNet; FLUX canny/depth | — |
| Video upscale | **SeedVR2** (11 files incl. 3B int8), **RelayVSR** 2×/4×, FlashVSR, Real-ESRGAN, 4x-UltraSharp, 4x-ClearReality, skin-detail 1× | `utility_seedvr2_3b_int8_upscale_video`, `utility_relayvsr_video_x2_upscale`, partner Topaz Starlight/Astra |
| Frame interpolation | RIFE, FILM, GIMM-VFI | — |
| Lip sync | LatentSync, LivePortrait, partner MiniMax H3 Max lipsync | `api_minimax_h3_max_lipsync` |
| Audio | ACE-Step 1.5 music, MiniMax Music 3, Qwen3-TTS, Chatterbox, partner ElevenLabs SFX | — |

Custom-node packs on Cloud include KJNodes, VideoHelperSuite, WanVideoWrapper, WanAnimatePreprocess, ImpactPack, ControlNet preprocessors, SAM2/SAM3, SeedVR2, FlashVSR,
LivePortrait, Frame-Interpolation, Masquerade, essentials. Arbitrary new custom nodes cannot be installed (curated set, see `INFRASTRUCTURE.md`).

## What is **not** there / caveats
- No "Wan Animate 2" **replacement** mode. For replacement use Wan 2.2 Animate or SCAIL-2.
- Template defaults are 480p-class (Wan Animate 2: 482×854 portrait, 81-frame windows with context windows; SCAIL-2: 512×896, 65 frames).
  720p is possible (the node takes any size) but costs more GPU time; 1080×1920 comes from an upscale pass (SeedVR2/RelayVSR), not native generation.
- Templates ship demo inputs (e.g. `street_dance_drive.mp4`). Always override **both** the image and the video, or the demo stays in.
