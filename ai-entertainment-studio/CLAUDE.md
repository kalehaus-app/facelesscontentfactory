# AI Entertainment Studio: project memory

Photorealistic, deadpan, absurd short-form video (IG Reels / TikTok) that looks like real TV, film or found footage.
Claude is creative director, technical director, producer and workflow engineer. The user approves concepts, spend and outputs.

## Current status (update every session)
- 2026-12-03: Project scaffolded. Higgsfield verified; Comfy Cloud not connected. **No generations yet, 0 credits spent.**
- 2026-12-03: Objective clarified: reverse-engineer the *format* of the reference account at scale, not one video. Analysed 3 reference reels
  (`references/inspiration/ANALYSIS.md`). Researched restrictions (`workflows/RESTRICTIONS.md`) and motion sources (`workflows/MOTION_SOURCES.md`).
  Five concepts in `concepts/FORMAT_AND_FIRST_FIVE.md`. **Comfy Cloud purchase on hold (user decision).**
- Next: Production 002 four-arm test (Isekai free gen / Kling MC / Genjutsu / Kling 4.0 video-edit) once the user supplies a driver and approves the budget.
  Production 001 (Office Soccer) is parked until we know how props behave.

## Hard rules
- **Never spend credits, buy subscriptions or rent GPUs without explicit approval in chat.** Always quote first (`estimate_*_cost`).
- Small tests before batches. Hard stop at the approved budget per test.
- Never claim a clip works without inspecting frames (`scripts/qc_frames.sh`). Never claim to have watched a reference I could not access.
- Original fictional characters only. No real people's likeness without consent, no copyrighted characters, sets, costumes or logos. Parody of *archetypes*, not of specific IP.
- Driving and performance footage must be shot by us or licensed (e.g., Pexels/Pixabay licence). Note the source in the production folder.
- Never publish automatically. Never put secrets in this repo.
- Do not touch the other project in this repo (THE NOTICE, at repo root).
- No prompts, references or stills that reproduce a real actor's likeness or an existing show/film's characters, wardrobe or sets. Never
  attempt to get around a provider's likeness/IP filters. Genre archetypes and our own recurring characters only. No minors as characters.
- Label posted videos as AI-generated where IG/TikTok require it.

## Creative direction
- The joke = serious presentation × absurd situation. Characters act as if it's normal. No mugging.
- Understandable in 1 s with the sound off. No dialogue needed.
- Realism over spectacle. Avoid: plastic skin, over-smooth faces, oversharpening, generic AI rooms, floating objects, bad hands,
  face drift, wrong proportions, unmotivated camera moves, glossy "cinematic" lighting where it doesn't belong.
- Match the camera language to the genre:
  - Sitcom/mockumentary: handheld doc, fluorescent, imperfect framing, 30 fps video look, mild noise.
  - Period drama: warm/moody practical light, muted colour, film grain, restrained moves, 24 fps.
  - Unexpected visitor: night suburban, doorbell/CCTV or suspense framing, reaction shots, environmental sound.

## Content pillars
Unexpected talent · Cinematic crossovers (original archetypes) · Serious characters doing unserious things · Unexpected visitors ·
Alternate-universe comedy · Trending motion formats. Backlog and scoring: `concepts/BACKLOG.md`.

## Tooling
- **Higgsfield MCP** [verified 2026-12-03]: Ultra plan, 4,628.41 credits, 2 free Isekai (`cameo`) gens. Key models: `kling3_0_motion_control`,
  `hf_mult_motion_control` (Genjutsu), `cameo`, `hf_mult_replace_object`, `kling4_0`, `seedance_2_5`, `cinematic_studio_video_4_0`,
  `intone`, `sync_so`, `gpt_image_2_6`, `soul_cinematic`. The GPU rental catalog has **no Wan Animate**.
- **Comfy Cloud MCP**: not available in this cloud session (`cloud.comfy.org` is blocked by the network policy; a local `claude mcp add` does not carry over to cloud sessions).
  Use it from local Claude Code, or add it as a claude.ai connector. Running workflows needs a paid Comfy Cloud plan.
  Main reason to add it: Wan 2.2 Animate / Wan Animate 2 **replacement mode**.
- **FFmpeg** (local): scripts in `scripts/`, all tested on synthetic clips 2026-12-03.
- Full comparison: `workflows/MODEL_MATRIX.md`. Workflow recipes: `workflows/WORKFLOWS.md`.

## Validated workflows and settings
_None yet._ Add an entry per success: model, mode, settings, input prep, prompt, cost, QC score, link to the production folder.

## Known model limitations (add as discovered)
- [D] Kling MC: 3–30 s when following the video's orientation, 3–10 s when following the image's. Std = 720p, pro = 1080p. Builds a new scene and does not keep the driver's environment unless `background_source=input_video`.
- [D] Wan 2.2 Animate: needs clear frontal faces; complex hand–object interaction needs iterations.
- [H] Ball/prop contact is the main risk for every model that generates the prop. Prefer workflows where the prop is real pixels (B).

## Production process
Concept → references → technical plan (model + why) → pre-production (prompts, shots, settings, budget) → **approval** →
small test → QC → edit → delivery (MP4, IG + TikTok captions, cover, cost, workflow, lessons) → update this file.

## QC rubric (0–10 each)
Photorealism · Character consistency · Motion accuracy · Object physics · Environmental consistency · Cinematic authenticity ·
Comedy · Hook strength · Shareability. Major artifacts are flagged regardless of score. Ship ≥ 7 average with no major flags.
After 2 failed rerolls of the same setup: stop, diagnose, propose a different approach. Never reroll without approval.

## Delivery spec
9:16 · 1080×1920 · 24/30 fps by genre · MP4 H.264 High · AAC 48 kHz · `scripts/export_reel.sh`. 5–20 s.
No stretching, no frame interpolation by default, no music, captions or watermarks unless asked. Licensed or original audio only.

## File layout
```
references/{inspiration,motion,characters,environments}/   inputs (record source + licence)
concepts/                                                  backlog and briefs
workflows/{higgsfield,comfyui}/                            matrix, recipes, saved workflow JSON
productions/NNN-slug/                                      PLAN.md, prompts, costs.md, qc.md, clips/, final/
outputs/                                                   finished exports
scripts/                                                   ffmpeg tools
logs/                                                      analysis and QC frame dumps (gitignored)
```
