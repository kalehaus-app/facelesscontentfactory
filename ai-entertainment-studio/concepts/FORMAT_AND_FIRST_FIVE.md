# The format we're reverse-engineering, and the first five concepts

Status: draft, written **before** analysing any of Jake's reels (none accessible yet). Section 1 is a hypothesis built from the brief
and the examples you described. Re-check it against the real reels with `scripts/analyze_reference.sh` once you drop them in
`references/inspiration/`.

## 1. The format, decomposed (hypothesis)

| Element | What it seems to be | How we reproduce it legitimately |
|---|---|---|
| **The hook** | One frame that is instantly "TV/film footage", with the wrong action in it | Genre codes do the recognition work: set, wardrobe, lighting, lens, grain, era. No real face needed |
| **Recognisability** | The original account leans on *recognisable* actors and characters. That's the part Higgsfield flags | **Archetypes, not people**: "the burned-out regional manager", "the stern dowager countess", "the gruff '90s detective". The viewer recognises the *genre*, not a person. See `../workflows/RESTRICTIONS.md` |
| **The motion** | Real human performance (dance, tricks) transplanted onto the character | Motion transfer (Kling MC / Genjutsu) or performer replacement (Isekai), driven by licensed stock or mocap footage |
| **Deadpan** | Everyone else behaves as if it's normal | Background characters stay still or keep working. Built into the character still/plate |
| **Authenticity** | Feels like a screengrab from a real show: imperfect framing, period-correct colour, sensor or film texture | Design the *character still* as a production still from that genre, then light grain/noise in export |
| **Length / loop** | 6–15 s, one or two shots, often a hard loop | Single shot; end on a pose that cuts cleanly back to frame 1 |
| **Sound** | Trending audio or the driver's music | Only licensed or original audio. Isekai keeps the source audio, so the source clip's licence must cover the audio too |

## 2. Five concepts (all original characters)

Scores out of 5: Hook · Instant read · Tech difficulty (5 = easy) · Scalability as a series.

### 1. "Her Ladyship Is Not Amused": period drama × modern dance ★ recommended first test
A stern dowager countess in black Edwardian mourning dress stands in a candlelit drawing room. Two footmen and a lady's maid
stand to attention. She performs a crisp, modern hip-hop/popping routine with an unchanged, disapproving expression. Nobody reacts.
- Look: warm practical candle/firelight, muted palette, 24 fps, 35 mm grain, restrained locked-off camera.
- Workflow: A (single-character motion transfer). Phase 2: Genjutsu makes the footmen join in on the last beat (multi-character).
- Driver: licensed stock clip of a solo dancer, full body, static camera.
- Scores: 5 · 5 · **4** · 5 (series: the butler, the vicar, the duke…)

### 2. "Quarterly Review": office × freestyle football
The regional manager from Production 001 juggles a ball between cubicles while staff keep typing.
- Look: early-2000s mockumentary, fluorescent, handheld, 30 fps video noise.
- Workflow: A or B. **The ball is the hard part**: generated props tend to drift (hypothesis, to test).
- Scores: 5 · 5 · **2** · 5

### 3. "Interview Room B": '90s cop drama × synchronized dance
A gritty interrogation room: steel table, one-way mirror, blinds, tungsten and fluorescent mix. The world-weary detective and the
suspect look at each other, then perform a perfectly synchronised dance routine. Cut back: they're seated, as if nothing happened.
- Look: 1990s 16:9 TV broadcast, cool-green fluorescent, slightly soft, crushed blacks, 30 fps interlaced feel.
- Workflow: D (Genjutsu, 2 subject images, 1 two-dancer driver) + a C insert for the "seated" bookends.
- Scores: 5 · 5 · **3** · 4

### 4. "The Visitor": doorbell cam × medieval knight
Ring-style doorbell camera, night, fisheye, IR-grey. A full plate-armoured knight walks up the path, rings, waits, and hands over a
misdelivered parcel with a small bow. The motion-sensor light clicks on mid-approach.
- Look: doorbell camera: 4:3 fisheye crop, timestamp overlay, compression blocking, IR monochrome.
- Workflow: C (i2v from a designed doorbell-cam still; Kling 4.0 or Cinematic 4.0) + FFmpeg fisheye/overlay compositing.
  No motion driver needed. The "footage" look comes from compositing.
- Scores: 5 · 5 · **4** · 5 (Grim Reaper, astronaut, Roman centurion, Victorian ghost…)

### 5. "Long Live the King": fantasy epic × skateboarding
A grim, crowned warlord-king in fur and mail, in a torch-lit stone great hall, kickflips down the throne steps and rolls past kneeling
courtiers, who don't look up.
- Look: prestige fantasy TV: smoky volumetric torchlight, desaturated, anamorphic, 24 fps.
- Workflow: A with a licensed skate driver. **The board is a generated prop**, the same risk as the ball.
- Scores: 5 · 5 · **2** · 4

## 3. Which concept validates the most capability

**Concept 1, "Her Ladyship Is Not Amused".**
- It tests the core skill (full-body motion transfer onto an original period character) with **no prop**, so a failure tells us
  about the model and not about ball physics.
- Dance drivers are the most plentiful legitimate footage (stock libraries, mocap). That makes it the most repeatable format.
- It exercises everything else we need: a non-AI "TV" aesthetic (candlelight, costume, grain), deadpan background characters,
  a loose costume (does the dress move believably?), and a natural phase 2 for multi-character (Genjutsu).
- The **same two inputs** (one character still and one driver clip) run on all three tools, so the comparison is fair.
- If it works, concepts 3 and 5 reuse the pipeline. Concept 2 (ball) and 5 (board) wait until we know how each tool handles props.
