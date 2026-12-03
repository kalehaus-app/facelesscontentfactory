# Inspiration reels (for analysis only, never used as generation input)

Drop downloaded reference reels here as `jake_01_<short-topic>.mp4` and so on. These files are gitignored.

For each reel I run `scripts/analyze_reference.sh references/inspiration/<file>.mp4 logs/analysis/<name>`, look at the contact
sheet and the per-shot keyframes, and write `logs/analysis/<name>/BREAKDOWN.md` with:
- duration, aspect ratio, resolution, fps, shot count and shot lengths
- camera (movement, height, lens feel), framing, character positions
- the motion (is it a known dance or trend? does a full body show?), lighting, environment, grade/texture
- audio (licensed track? original? SFX?), opening hook (frame 1), punchline, loop
- probable generation method, **labelled as hypothesis**: motion transfer vs replacement vs i2v vs compositing, with the visual evidence
  (e.g. "background stays pixel-identical while the subject changes → replacement or compositing")
- what we take from it (format) vs what we don't (likenesses, IP)

Then I add the cross-reel patterns to `concepts/FORMAT_AND_FIRST_FIVE.md` §1.
