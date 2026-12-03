# AI Entertainment Studio

Deadpan, photorealistic absurd-comedy shorts in the style of recognisable characters doing the wrong thing, played straight.
Stack: **Claude Code** (production agent) + **ComfyUI on Comfy Cloud** (generation, via the hosted MCP) + **FFmpeg** (edit and export).

- `CLAUDE.md`: rules, creative direction, tool status, validated settings
- `workflows/WORKFLOWS.md`: workflows 01–08 and the standard run procedure
- `workflows/comfyui/`: `INFRASTRUCTURE.md` (decision and costs), `MODEL_INVENTORY.md`, `MOTION_TRANSFER.md`, `CHARACTER_REPLACEMENT.md`,
  `SCENE_RESTYLING.md`, `WORKFLOW_REGISTRY.json`, and `templates/` (official baseline graphs)
- `workflows/MODEL_MATRIX.md`: which model for which job
- `workflows/RESTRICTIONS.md`: rights policy, including which public-domain characters are clear worldwide
- `workflows/MOTION_SOURCES.md`: where driving footage comes from
- `references/inspiration/ANALYSIS.md`: the reference-reel analysis and its ComfyUI mapping
- `productions/003-holmes-groove/PLAN.md`: first ComfyUI proof of concept (awaiting approval)

## Scripts
```bash
scripts/analyze_reference.sh ref.mp4 logs/analysis/ref          # specs, cuts, contact sheet, shot keyframes
scripts/prep_driving_clip.sh in.mp4 references/motion/drive.mp4 2.0 10 30 0.5
scripts/qc_frames.sh clip.mp4 logs/qc/clip 8
MODE=crop GRAIN=6 scripts/export_reel.sh edit.mp4 outputs/final.mp4
```
