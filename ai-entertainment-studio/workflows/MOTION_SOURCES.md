# Motion-reference footage (driving videos) without filming every time

Updated 2026-12-03, mostly from search snippets: re-read each licence before buying or using. Record every clip's source and licence
in `references/motion/SOURCES.md`. The generation side is Workflow 06 in `WORKFLOWS.md`.

## Ranking for us (ComfyUI-first)

| Rank | Source | Why | Caveats |
|---|---|---|---|
| 1 | **AI-generated drivers on Comfy Cloud** (Workflow 06): Wan 2.2 14B T2V, Wan Dancer, MiniMax H3 (open weights); Kling 4.0 T2V as a partner fallback (474 credits per 10 s [V quote]) | No real person, no stock licence, and the framing is made to match our character still (full body, locked camera, 9:16, plain studio). Cheap: [H] ~50–100 credits per 5 s on Wan 2.2 | Quality unproven: limbs can smear in fast moves, and the motion is only as good as the prompt. QC every driver before using it (WORKFLOWS.md, Workflow 06) |
| 2 | **Our own or commissioned performers** | Cleanest rights (release + choreography assignment + AI-processing consent); the best for real props, contact and sport | Costs a shoot. Hero pieces only |
| 3 | **3D mocap rendered in Blender** (Mixamo, Rokoko, ActorCore) + VACE `ditto_sim2real` LoRA to make it photoreal | Unlimited motions, exact camera control | **Grey area:** Mixamo forbids ML *training*, and using renders as generation input isn't addressed; ActorCore excludes AI training [3P]. Needs Blender + downloads (blocked here). Motion-transfer models may read a mannequin less well [H] |
| 4 | Pexels / Mixkit (free) | Many dance clips, commercial use OK | No release for identifiable people; no explicit AI-input permission. Only clips where the performer is fully replaced and unidentifiable; low-stakes |
| ✗ | **Envato Elements** | **Changed 2026-12-03:** the current terms **forbid using items as input to AI tools** [D]. This reverses our earlier note | Don't use |
| ✗ | Pixabay, Storyblocks, Coverr (free tier) | Terms appear to forbid AI-tool/ML use | Avoid unless cleared in writing |
| ✗ | Bandai Namco mocap dataset | CC BY-NC (non-commercial) | Avoid |
| ✗ | Trending dances by identifiable choreographers | Choreography can be copyrighted (*Hanagami v. Epic*, 9th Cir. 2023); music rights are separate | Use generic moves, generated drivers or commissions |
| ✗ | Higgsfield Genjutsu presets | Not used for this project (Higgsfield is off for this project's generations unless the user asks) | |

## Driver spec (what every driver must look like)
- 9:16 portrait, 24 or 30 fps (genre), 5–10 s, one continuous shot, **locked camera** unless the shot needs a move.
- Full body in frame for the whole clip, nothing cut off at the feet or hands, plain background, plain fitted clothes.
- The first frame's stance and subject size match the character still (or we make the still match the driver).
- No props unless the shot needs them, since generated props slide.
- Prep with `scripts/prep_driving_clip.sh`, under 50 MiB, audio stripped.

## Also available on Comfy Cloud [V model present, untested]
- **SAM 3D Body**: body-mesh recovery from a video. Useful later for retargeting a performance to a CG body.
- DWPose / ViTPose for pose-only control videos (VACE).

## Network note
`cloud.comfy.org` is now allowed in this cloud environment (added 2026-12-03), so uploads to Comfy work from here. Pexels, Pixabay, Mixkit and
Mixamo are still blocked. Either the user drops files into `references/motion/`, or we generate drivers on Comfy (Workflow 06).
