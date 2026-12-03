# Production 003: "The Game Is Afoot" (first ComfyUI proof of concept)

Status: **proposed, awaiting approval. Nothing generated, 0 credits spent.** Running it needs (1) the user's approval of the concept and
budget and (2) a Comfy Cloud **Standard** subscription ($20/mo), which only the user can buy.
Milestone this serves: **one excellent video made entirely without Higgsfield.**

## Concept
Baker Street, 1895. Sherlock Holmes, in the classic Sidney Paget look (deerstalker, Inverness cape, pipe in the breast pocket), stands
by the fireplace in his cluttered sitting room: chemistry bench, violin on the armchair, gaslight, fog at the window. He looks at the camera,
expressionless, then performs a crisp, precise hip-hop routine: bounce, arm wave, body roll, a sharp freeze. Then he is still again, as if
nothing happened. No mugging, no smile.

- **Hook in 1 s with the sound off:** the instantly recognisable Holmes silhouette in a Victorian room + a modern dance. The joke is the situation.
- **Length:** 6–8 s, one locked shot. **9:16, 1080×1920, 24 fps** (period look), MP4 H.264.
- **Look:** a prestige period-drama still come to life. Warm gas and firelight, deep shadows, muted green-brown palette, 35 mm grain,
  locked-off camera at chest height. Not glossy, no shallow bokeh.

### Why Holmes (and how this compares with Production 002)
| | 002 Lady Agatha (original) | **003 Sherlock Holmes (public domain)** |
|---|---|---|
| Recognition in 1 s | Genre only ("period drama") | **Character + genre**: the silhouette alone names him |
| Rights | Ours | **Public domain in the US, UK and EU** (`workflows/RESTRICTIONS.md`). We use the Paget illustration look, an original face, and no film or TV version |
| Fit with the reference format | Partial: it misses the recognition hook | **Close: recognisable character, wrong action, played straight** |
| Wardrobe risk for motion transfer | High (a full skirt hides the legs) | Medium (the cape swings; legs are visible) |

Holmes keeps recognition central without copying protected IP or any actor. It is a swap of the *character*, not a move to a generic one.
Same-format alternatives if you prefer another character: Count Dracula (Stoker's text, not the Universal/Hammer look) or Ebenezer Scrooge in his nightgown.

## Pipeline (Comfy Cloud only + local FFmpeg)
```
WF01 still (FLUX.2 Dev)  ──────────────┐
WF06 driver (Wan 2.2 14B T2V) ─► prep ─┼─► WF02 Wan Animate 2 (draft 482×854 → hero 720×1280) ─► WF07 SeedVR2 → 1080×1920 ─► WF08 grade/grain/export
```

## Assets
| # | Asset | How | Notes |
|---|---|---|---|
| A1 | Holmes hero still, 9:16, full body, feet visible | WF01, `image_flux2` (FLUX.2 Dev), 2–4 seeds | Framed to match the driver's first frame. Original face: lean, sharp-featured, about 40, clean-shaven, **not resembling any actor who played him** |
| A2 | (optional) side view for QC reference | WF01, Qwen Image Edit 2511 | Only if A3 shows identity drift on turns |
| A3 | Driver: anonymous dancer, plain studio | WF06, `video_wan2_2_14B_t2v`, 2 seeds | A man in plain fitted dark clothes, full body, light-grey studio, locked camera, 9:16. Stands still ~1 s → groove → freeze. No props |
| A4 | Room tone / gas hiss, optional fire crackle | Local (synthesised) or licensed SFX | **No music in the PoC.** A licensed or original track can come later |

### Draft prompts
**A1 (FLUX.2):**
> Production still from a prestige British period drama, London 1895. Sherlock Holmes stands full-length beside the fireplace of his
> cluttered Baker Street sitting room, feet visible on a worn Turkey rug, arms at his sides, facing camera, utterly expressionless.
> Deerstalker cap and grey Inverness cape over a dark Victorian suit, in the style of the Sidney Paget illustrations. A lean, sharp-featured man
> of about forty with an original face. Chemistry bench with flasks, violin on an armchair, gaslight, coal fire, fog at the window.
> Warm practical light, deep shadows, muted green and brown palette, 35 mm film grain, locked-off camera at chest height, natural skin texture.
> Not glossy, no bokeh, no modern objects, no text.

**A3 (Wan 2.2 T2V):**
> Full-body shot of a man in plain fitted dark clothes in an empty light-grey studio. He stands still facing the camera for one second, then performs
> a crisp, precise hip-hop groove: bouncing on the beat, an arm wave, a smooth body roll, then a sharp freeze pose. Locked-off camera at chest height,
> even soft light, his whole body in frame at all times, vertical 9:16.
> Negative: camera movement, cuts, props, extra people, blurred limbs, cropped feet.

**WF02 slots:** `672.text_1` = A1 description (who, wardrobe, room; "camera static, room stationary");
`672.text_2` = "he bounces on the beat, waves his arms, does a body roll and freezes in a sharp pose; his cape moves naturally; camera static, background stationary";
`672.text` = the template's negative + "extra limbs, morphing clothes, cape turning into a coat, warped background, plastic skin, smiling".

## Parameters (starting values, from `workflows/comfyui/MOTION_TRANSFER.md`)
| Step | Setting |
|---|---|
| A1 | FLUX.2 Dev template defaults, ~1088×1920 (9:16) or the nearest supported size; 4 seeds; pick one |
| A3 | Wan 2.2 14B T2V template (4-step lightx2v), 480×832 portrait [H], template length (~5 s); 2 seeds; pick one |
| A3 prep | `scripts/prep_driving_clip.sh` → 9:16, 24 fps, audio stripped, <50 MiB. [H] Wan 2.2 renders at 16 fps; check the motion survives resampling, or keep 16 fps for the driver and set the output fps on the WF02 side |
| WF02 draft | `video_wan_animate2`: width/height 482/854, `value` 81, `pose_strength` 1.0, `pose_end_percent` 1.0, `reference_image_strength` 1.0 (1.2 if the face drifts), int8 + lightx2v. 2 drafts max |
| WF02 hero | Same, 720/1280, best settings from the draft, 1 run |
| WF07 | SeedVR2 3B int8 → 1080×1920; then `GRAIN=5 MODE=crop scripts/export_reel.sh` |

## Budget (estimates [H]; open-model runs are billed by GPU time, which `estimate_credits` can't price)
| Item | Runs | Credits (est.) |
|---|---|---|
| A1 Holmes stills, FLUX.2 Dev | 4 | 30–60 |
| A3 drivers, Wan 2.2 T2V 5 s | 2 | 100–200 |
| WF02 drafts, 482×854 | 2 | 130–320 |
| WF02 hero, 720×1280 | 1 | 160–320 |
| WF07 SeedVR2 upscale | 1 | 50–130 |
| **Total** | | **≈ 470–1,030 credits (≈ $2.20–4.90)**. Hard cap: **1,500 credits (≈ $7)** without a new approval |

That fits inside one month of the Standard plan (4,200 credits). After every run I record the actual `gpu_seconds` from `get_billing_activity` in
`costs.md` and correct the estimate. If the first draft costs more than 2× its estimate, I stop and re-quote.

## Known limitations going in
- **The cape:** loose cloth over arm waves may smear or turn into a coat. Mitigation: `text_2` names the cape; if it fails, a fitted frock-coat variant of A1.
- **Turns:** identity drift on a full turn. The routine is front-facing only; no spins in the driver.
- **No props:** the pipe stays in the pocket and the violin stays on the chair. Generated props slide.
- **Background re-rendering:** Wan Animate 2 repaints the room every frame, so the fire and fog can shimmer. A locked camera helps; check the static edges in QC.
- **Generated driver quality is unproven.** If both A3 takes fail QC, the fallback is a licensed or commissioned driver, which needs your input.
- **Nothing here has been run on this account yet.** Execution, output retrieval and download are untested until the plan is active.

## QC (before anything counts as done)
`scripts/qc_frames.sh <clip> logs/qc/003_<name> 8`, then score on the CLAUDE.md rubric (0–10, ship at ≥7 average with no major flags):
- **Auto-reject:** face changes identity, extra or missing limbs, the cape or deerstalker morphs or disappears, the background warps or swims,
  any resemblance to a known Holmes actor, a smile or mugging.
- **Check:** feet planted (no sliding), hands clean in the arm waves, fire and window stable, period texture (grain, no plastic skin),
  the dance reads as crisp rather than floaty, the hook reads in 1 s with the sound off, the freeze lands.
- Compare the hero side by side with the driver (the template's Video Stitch output) for motion accuracy.

## Run order (after approval)
A1 ×4 → pick → A3 ×2 → pick → prep → WF02 draft ×1 → QC → (draft 2 with adjusted settings if needed) → hero → SeedVR2 → export → QC → deliver
MP4 + captions + cost + settings, and record the workflow as "validated" in `workflows/comfyui/WORKFLOW_REGISTRY.json` if it passes.
