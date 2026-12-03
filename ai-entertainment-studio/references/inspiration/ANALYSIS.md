# Reference reel analysis: 3 reels supplied 2026-12-03

Method: `scripts/analyze_reference.sh` (specs, scene cuts at 0.30 and 0.12), 16-frame contact sheets, full-resolution stills at 7 s,
audio level and silence detection. **I could not listen to the audio**; audio notes come from levels only.
Video files are local and gitignored (`jake_01..03.mp4`); frames are in `logs/analysis/` (gitignored).
"Method" lines are **hypotheses** from visual evidence. Nothing here identifies the people shown; I describe them only as "recognisable".

## jake_01: office football (15.1 s)
- **Specs:** 720×1280 (9:16), 24 fps, H.264, AAC 44.1 kHz. One continuous take, no cuts detected even at 0.12.
- **Picture:** a handheld camera follows the action at chest height, reframing, with a small zoom-out at the end to reveal a goal and a woman on the floor.
  Fluorescent open-plan office, blinds, beige desks, filing cabinets, grey carpet. Natural TV colour, soft contrast, mild compression.
- **Action:** a man in a dark suit dribbles and juggles; a second man in a brown suit dives and tackles; a third man in shirt and tie challenges;
  a woman slides to the floor. **Several people interact with each other and the ball**: tackles, falls, a near-header.
- **Ball:** stays round and consistent in size; contacts look plausible at contact-sheet resolution. At 7 s the ball sits right at the foot with no visible float.
- **Recognisability:** the cast, wardrobe and set appear to reproduce an **existing, well-known TV show**. That's the part platforms flag.
- **Audio:** continuous, loud (mean −17.7 dB, no silences), most likely music or a mix [can't verify the content].
- **Method (H):** the multi-person contact, falls and a ball that stays coherent through a moving handheld camera are hard for single-subject motion transfer.
  More consistent with **whole-scene video-to-video**: a *real* football or futsal performance with several players and a real ball, restyled with
  reference images of the characters and set (a reference-driven video-edit model such as a Seedance/Kling/Wan-VACE class "video edit"),
  or a strong reference-to-video model. The real-footage origin would explain why the ball physics hold.
- **Takeaway:** the ball physics we worried about may come *from the source footage*, not from the model. That points to
  **Workflow B (whole-scene restyle of a licensed real performance)**, not A, for prop-heavy multi-person action.

## jake_02: period gangster drama, lead dances and raps to camera (28.2 s)
- **Specs:** 1276×718 (**16:9**, posted letterboxed or cropped), 24 fps. Possible cuts or whip-moves at 3.2, 4.0, 12.5, 20.5, 22.5 and 24.5 s (only at the 0.12 threshold, so likely fast handheld moves rather than hard cuts).
- **Picture:** handheld, close to the lead at times (wide-ish lens, face fills the frame), with 10+ extras in flat caps and three-piece suits in an early-20th-century pub or club;
  arched windows, warm-teal grade, high-end-TV look, shallow depth.
- **Action:** the lead holds a tin cup and gestures, points, raps or sings to camera, then dances; extras cheer, clap and react. **The lead's mouth movement implies lip sync to the track.**
- **Recognisability:** the lead and the world appear to reproduce an **existing, well-known series** and its lead actor.
- **Audio:** continuous, loud (mean −15 dB) → a music track carries it, almost certainly a recognisable song.
- **Method (H):** a performer's to-camera dance/rap video as the driver (motion + lip sync), with the lead's likeness and world applied, either
  motion transfer with background from a still plus a lip-sync pass, or a reference-to-video model that takes an **audio reference**
  (Seedance-class models accept audio references) and generates a lip-synced performance. The crowd reacting coherently suggests the whole scene was generated, not composited.
- **Takeaway:** a "serious character performs a modern song to camera" format. Our version: an original character, an original or licensed track, Seedance 2.5 omni-reference with
  character image + audio reference, or motion transfer + `sync_so` lip sync.

## jake_03: child on a racing boat (10.1 s, 2 shots)
- **Specs:** 720×1280, 24 fps; cut at 6.75 s (wide → medium-close). Low audio level (mean −22.8 dB).
- **Picture:** a long lens, compressed perspective; a dragon-boat-style race on a lake with dozens of rowers and a crowd behind; overcast, filmic 1990s colour and grain.
- **Action:** a small child in a bobble hat, scarf and parka stands barefoot on the prow, doing small dance or balance moves while adults paddle.
- **Recognisability:** the child appears to reproduce **a well-known film character**, played by a then-minor actor.
- **Method (H):** a busy scene with many consistent rowers and a crowd points to i2v/t2v from a designed still or a whole-scene restyle, plus a separate tighter shot.
  The second shot (bigger in frame) is where the dance moves read, so motion-driven generation of the close shot is plausible.
- **Takeaway:** the structure is "establishing wide that sets the absurd situation → closer shot that sells the action", a **2-shot micro-edit**.
  We would not use a child character or any minor's likeness.

## Patterns across the three (the format, as actually observed)
1. **Hook = recognition.** All three rely on instantly recognisable existing characters, actors and sets. **We cannot and will not copy this part** (see `workflows/RESTRICTIONS.md`).
   We replace it with **recognisable genres** + our own recurring characters, and accept the trade-off: slower initial recognition, owned IP.
2. **Wrong action, played straight**: football, rapping, dancing; nobody breaks character; extras react as if it's normal (or join in).
3. **Real-footage DNA:** handheld or long-lens camera language from the source genre, natural or period grade, real-looking crowds. No "AI glow".
4. **Length 10–28 s**, 1–2 shots, music-driven. 24 fps in all three.
5. **Multi-person scenes are the norm** (2–15 people). Single-subject motion transfer alone won't cover the format; we need
   whole-scene video-to-video and reference-to-video in the toolkit as well as A/B.
6. **Prop physics come from real footage (H).** The ball in jake_01 behaves like a real ball because it probably *is* one.

## What this changes in our plan
- Add **Workflow B2: whole-scene restyle of a licensed real performance** (Higgsfield: `kling4_0` video-edit, `seedance_2_5` video_edit /
  omni_reference with `video_references`, `kling_video_edit`; Comfy fallback: Wan VACE / Wan Animate replace). This is the most likely route to jake_01-style multi-person action with real ball physics.
- The 002 three-tool test stays (it answers the single-character question cheaply). Add a fourth arm: **Seedance 2.5 / Kling 4.0 video-edit restyle of the same driver**.

---

## Phase 4 update (2026-12-03): how each reel maps onto a ComfyUI workflow
The analysis above is unchanged. These are **our hypotheses** about the closest open-model route on Comfy Cloud. **We do not know which tools
the creator actually used** and nothing here claims to. Point 1 of the patterns section is now superseded by the recognition policy in
`workflows/RESTRICTIONS.md`: public-domain, licensed or consented characters keep recognition central without copying protected IP or real actors.
Workflow numbers refer to `workflows/WORKFLOWS.md`.

| Reel | Hypothesis about the original | Our ComfyUI route | What would most likely fail first |
|---|---|---|---|
| jake_01 office football | Whole-scene V2V of real multi-person football footage | **WF04 VACE restyle** (depth+pose control, restyled frame 1) of footage we own or license; **WF03 SCAIL-2 replace** if we keep the real plate and swap 2–3 people | Identity drift on the fast-moving faces; the ball is safe only because it stays real pixels |
| jake_02 pub rap/dance | A to-camera performance driver + lip sync, the crowd generated with the scene | **WF02 Wan Animate 2** for the lead (the still holds the pub and crowd) → **MiniMax H3 r2v with an audio reference** for lip-synced takes [D, untested]; or a separate lip-sync pass | Lip sync quality; the crowd stays frozen or loops; 16:9 → 9:16 reframing |
| jake_03 boat, 2 shots | Establishing wide from a designed still + a tighter motion-driven shot | **WF01 still → Wan 2.2 I2V** for the wide; **WF02** for the close shot; cut in **WF08**. Adult characters only | Many small rowers' faces in the wide; keep them distant and soft |

The format we will build first: **one character, one motion, one locked shot (WF02)**. It's the simplest reel type to get excellent, and it tests the core
engine before the multi-person routes (WF03/04/05).
