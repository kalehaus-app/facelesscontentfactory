# AI Entertainment Studio

Deadpan, photorealistic absurd-comedy shorts. Claude Code + Higgsfield (generation) + Comfy Cloud (planned: Wan Animate) + FFmpeg (edit).

- `CLAUDE.md`: rules, creative direction, tool status, validated settings
- `workflows/MODEL_MATRIX.md`: which model for which job, with verified prices
- `workflows/WORKFLOWS.md`: workflows A–E
- `concepts/BACKLOG.md`: scored concept list
- `productions/001-office-soccer/PLAN.md`: first proof of concept

## Scripts
```bash
scripts/analyze_reference.sh ref.mp4 logs/analysis/ref          # specs, cuts, contact sheet, shot keyframes
scripts/prep_driving_clip.sh in.mp4 references/motion/drive.mp4 2.0 10 30 0.5
scripts/qc_frames.sh clip.mp4 logs/qc/clip 8
MODE=crop GRAIN=6 scripts/export_reel.sh edit.mp4 outputs/final.mp4
```
