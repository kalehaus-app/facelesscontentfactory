# Production 002 — "Her Ladyship Is Not Amused" (three-tool comparison test)

Status: **prepared, not run. 0 credits spent.** Waiting on (1) a driver clip and (2) your approval of the budget below.

> **Update 2026-12-03 (ComfyUI-first): superseded.** The four Higgsfield arms (Isekai, Kling MC, Genjutsu, Kling 4.0 video-edit) are not run, since
> Higgsfield is off for this project's generations unless the user asks. Comfy equivalents: T2/T3 → **WF02** Wan Animate 2; T1 → **WF03** Wan 2.2 Animate replace;
> T4 → **WF04** VACE restyle; phase 2 (the staff join in) → **WF05** SCAIL-2. The driver comes from **WF06** (generated), so the stock-clip step goes away.
> The first ComfyUI proof of concept is **Production 003**. Lady Agatha (an original character) stays in the backlog; 003 swaps in a public-domain
> character to keep recognition central (see its plan for the comparison).

## Goal
Run **identical inputs** through Higgsfield Isekai, Kling 3.0 Motion Control and Genjutsu, then score them on the CLAUDE.md
rubric to decide our default single-character pipeline.

## Inputs (shared by all three tests)

### I-1. Driver clip (licensed stock, in `references/motion/`)
I can't reach Pexels, Pixabay or Mixkit from this session (network-blocked), so either:
- (a) you download the file and drop it in `references/motion/`, or
- (b) you send me the clip's direct HTTPS file URL and I import it into Higgsfield with `media_import_url`
  (free, runs on Higgsfield's servers). I then also need a local copy for frame QC.

Selection checklist (and good search terms: *"woman dancing hip hop studio full body"*, *"popping dance white wall"*,
*"dancer solo static camera"*):
- One dancer, **full body head to feet the whole time**, static or tripod camera, no cuts
- 8–15 s of clean, readable moves (popping, locking, hip-hop grooves). Avoid floor work and spins over 180° for test 1
- Plain, uncluttered background, even light, no other people, no text or watermark
- Dancer roughly facing camera; the first frame is a neutral standing pose (this helps every model lock identity)
- Clothing that shows the limbs (avoid baggy). Our character's skirt is the "hard" part, so give the model clean leg data
- Licence check recorded in `references/motion/SOURCES.md` (see `workflows/MOTION_SOURCES.md`)
- **For the Isekai test only:** the source audio is kept, so the clip's music must be covered by the same licence, or we mute it

Prep: `scripts/prep_driving_clip.sh <in> references/motion/002_driver.mp4 <start> <dur> 24 <x_center>` (24 fps, matching the period look).

### I-2. Character still: "Lady Agatha Thornbury, Dowager Countess" (to generate, ~2 credits, needs approval)
Fictional. Generated with `gpt_image_2_6`, quality high, 2k, 9:16. **Framed to match the driver's first frame**
(same camera height, subject size and position, feet visible, similar stance). I'll write the final prompt after seeing the driver. Draft:

> Production still from a prestige British period drama, 1912. A severe, elderly dowager countess, about 70, stands full-length
> in the centre of a candlelit Edwardian drawing room, feet visible on a worn Persian rug, arms at her sides, facing camera,
> unimpressed expression. Black silk mourning gown with high lace collar and jet beading, silver hair in a tight chignon,
> cameo brooch. Behind her, two footmen in livery and a lady's maid stand rigidly to attention by the fireplace. Warm practical
> candle and firelight, deep shadows, muted green-and-ochre palette, 35 mm film grain, locked-off camera at chest height,
> natural skin texture. Not glossy, no shallow-depth bokeh, no modern objects.

## The three tests

| | T1 Isekai | T2 Kling 3.0 Motion Control | T3 Genjutsu |
|---|---|---|---|
| Model | `cameo` | `kling3_0_motion_control` | `hf_mult_motion_control` |
| What it does | Replaces the dancer **in** the stock video with Lady Agatha | Animates the Lady Agatha still with the driver's motion | Animates subjects in the image(s) with the driver's motion |
| Inputs | input_video = driver; images = [Lady Agatha still]; prompt: "Replace the dancer with @image1, keep her gown, hairstyle and expression" | image = still; video = driver; mode `std`; `background_source=input_image` | image_references = [still]; video_references = [driver]; 720p |
| Background | **The stock video's room** (so the period look is lost unless the clip has a matching interior) | **Drawing room from the still** ✓ | Drawing room from the still ✓ (expected) |
| What it isolates | Replacement fidelity: face, costume, real motion | Motion-transfer fidelity onto a new scene | Same as T2; also the base for the multi-character phase 2 |
| Cost | **Free gen 1 of 2** (otherwise 20 cr) | **14 cr** (pro: 22) quoted without media; I'll re-quote after upload | quoted after upload |

Note on T1: Isekai keeps the source environment by design. To get a period room *and* a real performance with Isekai,
the driver itself would have to be in a period-like interior (rare in stock). That is exactly where **Wan 2.2 Animate
replacement mode** (Comfy, on hold) or a T2-style motion transfer fits better. T1 still tells us whether Isekai holds face and costume
on a full-body dance.

### T4 (added after the reference analysis): whole-scene restyle of the driver
`kling4_0` mode `video-edit`, 720p: the driver clip + the Lady Agatha still as an image reference + a prompt that restyles the whole scene into the
candlelit drawing room. It keeps the real motion **and** changes the environment. This is the route most likely behind jake_01's multi-person shots
(see `references/inspiration/ANALYSIS.md`). Quote: **25 cr for 10 s** (Seedance 2.5 video_edit costs 75 cr, held back).

## Budget for approval
| Item | Credits |
|---|---|
| Character still ×2 variants (pick the best framing) | ~4 |
| T1 Isekai | 0 (free gen) |
| T2 Kling MC std | ~14 (re-quoted after upload) |
| T3 Genjutsu 720p | quoted after upload, expected tens of credits; I'll confirm before running |
| T4 Kling 4.0 video-edit 720p, 10 s | ~25 |
| **Total** | **~45 + Genjutsu quote**; hard cap **90 cr** without a new approval |

## QC (each clip)
`scripts/qc_frames.sh <clip> logs/qc/<name> 8` → score 0–10 on: photorealism, face consistency, costume consistency (does the gown
stay the gown?), limb accuracy vs driver, foot planting/sliding, hands, background stability, "looks like TV", comedy read.
Auto-reject: identity change, extra limbs, the gown morphing into modern clothes, background warping.

## Phase 2 (only if T2 or T3 passes)
Genjutsu with 3 subject images (countess + 2 footmen) and a 3-dancer driver for the "the staff join in" ending. Then edit:
5 s still (deadpan establishing) → dance → hard cut to the countess standing, unimpressed. Loop point = the first frame.
