# Model matrix: which model for which job

Last checked: 2026-12-03. Labels: **[V]** verified in our own tool calls · **[D]** from vendor docs/search, not yet tested by us · **[H]** hypothesis.
Higgsfield prices are live quotes from `estimate_video_cost` (credits). Nothing below has been generated or tested yet. Update after each test.

## Higgsfield (connected, Ultra plan, 4,628 cr on 2026-12-03) [V]

| Job | Model id | Inputs | Notes | Quote |
|---|---|---|---|---|
| Image + driving video → motion transfer | `kling3_0_motion_control` | 1 image + 1 video | modes std/pro; `background_source` input_image or input_video. [D] 3–30 s following the video's orientation, 3–10 s following the image's; std 720p, pro 1080p; element binding for the face | std 14 / pro 22 (no media attached, so the length assumed is unknown; re-quote with real media) |
| Same, legacy tool | `motion_control` tool | image_id + motion_video_id | Kling 3.0 MC wrapper; `scene_control` image/video, 720p/1080p | — |
| Multi-subject motion transfer | `hf_mult_motion_control` (Genjutsu, 1–49 images), `_flash` Genjutsu Lite (1–10 images, output ≤15 s) | images + 1 video | Several characters driven by one video; 480/720/1080p | quote needs real media |
| Replace people in a video (Workflow B) | `cameo` (Higgsfield Isekai) | own 4–30 s video + 1–10 photos | Keeps the source motion, framing **and sound**. Consent needed for every face. **2 free gens on the account** | 20 |
| Replace an object/garment/person | `hf_mult_replace_object` (+`_flash`) | images + 1 video | e.g. swap the ball, swap the outfit | quote with media |
| **Whole-scene restyle of a real performance (B2)** | `kling4_0` video-edit (720p 10 s: **25**), `seedance_2_5` video_edit (720p 10 s: **75**) | video + image refs | keeps the real motion and props, changes the people and world; likely route for multi-person scenes | 25–75 |
| Edit a video from a prompt | `kling4_0` mode `video-edit`, `kling_video_edit`, `flux_3_video_edit`, `seedance_2_5` mode `video_edit` | video (+refs) | background or wardrobe changes on an existing shot | Kling 4.0 1080p 8 s: 30 |
| Cinematic scene (Workflow C) | `cinematic_studio_video_4_0` (camera/era/genre/color controls), `seedance_2_5` (default, multi-shot, ≤30 s, 4k), `kling4_0` (≤30 s), `kling3_0` | text, start/end frames, refs | Seedance/Cinematic 4.0 1080p 8 s cost 128; Kling 4.0 costs 30 | 30–128 |
| Two characters talking | `intone` | character images + location + audio | dialogue scenes; `sync_so` for lip sync | — |
| Character stills | `gpt_image_2_6` (photo default), `soul_cinematic`, `soul_2`, `nano_banana_2_1` | text + refs | ~0.1–2 cr each | 0.12–2 |
| Post | `video_deflicker`, `topaz_video`, `video_upscale`, `reframe` | video | only on a clip we keep | — |
| Rented GPU | `gpu_*` tools: Wan 2.2 T2V, Wan 2.1 I2V, LTX, MiniMax H3 | — | **No Wan Animate in the GPU catalog** [V]. Billed hourly, so it needs approval | — |

## Comfy Cloud (not connected to this session) [D]

- Hosted MCP at `https://cloud.comfy.org/mcp`, public beta. The old GitHub repo is archived; slash commands live in `Comfy-Org/comfy-skills` (`comfy-cloud` plugin).
- Tools (the docs don't fully agree): `search_templates`, `search_models`, `search_nodes`, `upload_file`, `submit_workflow`, `get_job_status`, `get_output` (a short-lived signed URL; our agent downloads the file), `list_saved_workflows`.
- Auth: browser OAuth in Claude Code, or an `X-API-Key` (`comfyui-…`) from platform.comfy.org for headless clients.
- **Running workflows needs a paid Comfy Cloud subscription** (from $20/mo, 4,200 credits). GPU time is about 0.266 credits/s. Each run is capped at 30 min on Standard and 1 h on Pro.
- Relevant templates:
  - **Wan 2.2 Animate**: Character Animation **and Replacement** (official; replacement mode keeps the original scene and camera and relights the character).
  - **Wan Animate 2** (open release 2026-08-07, native ComfyUI support; whether it is live on Cloud is **unverified**).
  - **SCAIL-2** (animation + replacement with SAM3 tracking; Cloud status unverified).
  - **Kling 2.6 / 3.0 Motion Control** as partner API nodes. These are the same family we already have on Higgsfield, so there's no reason to pay twice.
- **Why it matters for us:** Wan Animate **replacement mode** is the one capability Higgsfield lacks. It keeps the original footage's environment and camera and swaps only the performer, relit to match. That is Workflow B at a lower level than Isekai, with masks under our control. **[H]** It is worth a subscription only if Isekai fails our Workflow B tests.

## Default picks (until tests say otherwise)

| Video type | First choice | Fallback |
|---|---|---|
| Unexpected talent: dance, sport, skate (one character) | Kling 3.0 MC (A) **vs** Isekai on an authorised performance (B): test both | Genjutsu; Wan 2.2 Animate on Comfy Cloud |
| Ball/prop-heavy moves | Isekai on a real performance (the prop is real pixels) **[H]** | Wan Animate replace mode **[H]** |
| Several characters doing the same choreography | Genjutsu `hf_mult_motion_control` | shot-by-shot + composite |
| Cinematic establishing / reaction shots | `cinematic_studio_video_4_0` or `kling4_0` i2v from a still | `seedance_2_5` |
| Dialogue between characters | `intone` + `sync_so` | shot/reverse-shot from stills |
| Unexpected visitor (night, suburban) | Cinematic 4.0 from a designed start frame | Seedance 2.5 multi-shot |
