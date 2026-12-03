# Infrastructure decision: where ComfyUI runs

Decided 2026-12-03. **Recommendation: Comfy Cloud, Standard plan ($20/mo), driven from Claude Code through the official hosted MCP.**
Nothing has been bought. The plan is the only purchase needed for the first milestone.

Labels: **[V]** verified by our own tool calls this session · **[D]** vendor page or docs, via search snippets (re-check the live page before paying) · **[3P]** third-party review · **[H]** our estimate.

## 1. What we verified ourselves (2026-12-03)

| Check | Result |
|---|---|
| Comfy Cloud MCP connected to this Claude Code cloud session | **Yes** [V]: `https://cloud.comfy.org/mcp`, production, v0.93.0, `auth_state: authenticated (OAuth)`, 42 tools |
| Search models / templates / nodes, read workflow JSON, read node specs | **Yes** [V] (`search_models`, `search_templates`, `search_nodes`, `get_node`, `get_template`, `get_template_schema`, `cql`) |
| Create / modify / save workflows | Tools present (`save_workflow`, `apply_slots`, `submit_workflow` with `dry_run`). Not exercised yet: nothing saved |
| Upload reference images / driving videos | **Yes** [V]: test PNG uploaded via `upload_file` → `curl PUT` → returned input name. Limit **50 MiB per file**. Needed `cloud.comfy.org` added to this environment's network allowlist (done 2026-12-03, environment "claudeskills + CDN") |
| Execute workflows / check job status / retrieve outputs / download | Tools present (`run_template`, `submit_workflow`, `wait_for_job`, `get_job_status`, `get_output`, batch versions). **Not exercised**: running needs a paid plan. Download links are `cloud.comfy.org/api/s/<id>` shortlinks (same allowed host) [V by tool description] |
| Estimate cost | **Partly** [V]: `estimate_credits` prices **partner/API nodes** (e.g. Kling 4.0 T2V template = **474 credits**). It **cannot price GPU time** for open models (Wan, FLUX, SAM…); for those we estimate from GPU-seconds × rate and read actuals from `get_billing_activity` (`gpu_seconds` per job) after each run |
| Account state | Account created 2026-12-03 19:51 UTC. No usage, no subscription events, no saved workflows [V] |
| Required models on Cloud | **Yes**: Wan Animate 2, Wan 2.2 Animate, SCAIL-2, Wan 2.2 T2V/I2V, VACE, FLUX.2, Qwen Image 2.1 / Edit 2511, SAM2/3, DWPose/ViTPose, SeedVR2… See `MODEL_INVENTORY.md` |

Container network note: `cloud.comfy.org` is now allowed for this environment. If a new environment is used, add it again (Settings → environment → Allowed domains), or uploads/downloads fail with `403 … no rule allows this host`.

## 2. Comparison

| | **Comfy Cloud** | RunPod (pod or serverless worker-comfyui) | RunComfy | Dedicated GPU (own server) |
|---|---|---|---|---|
| Wan Animate 2 / 2.2 / SCAIL-2 | **Pre-installed** [V] | Install yourself (download ~30–60 GB weights) | Install yourself | Install yourself |
| Custom models | 2,408 files pre-loaded [V]. Civitai import on Creator+ [D/3P]. **Custom Builds** (own nodes+models+LoRAs, all paid plans, launched 2026-11-18) [D] | Anything | Anything | Anything |
| Custom nodes | Curated set (KJNodes, VHS, WanVideoWrapper, SAM3, SeedVR2…) [V]; own nodes via Custom Builds [D] | Anything | Anything | Anything |
| GPU | RTX PRO 6000 Blackwell 96 GB, not selectable [3P] | 4090 → H100/B200, selectable | 16 GB → H100 | You buy it |
| GPU cost | **0.266 credits/s ≈ $4.5/h** of active GPU only; ~211 credits ≈ $1 [D/3P]. Idle time is free | PRO 6000 ~$1.69/h community, $2.69/h secure; H100 $1.99–4.39/h [3P]. **Billed while the pod is up, idle included** | ~$0.99–7.49/h [3P] | $8–10k+ upfront for a 96 GB card |
| Storage | Included for base use; Custom Builds $0.20/GB/mo [D] | Network volume $0.07/GB/mo [3P] (~$4/mo for 60 GB of Wan weights) | Included tiers | Own disks |
| API | Same MCP + Comfy API deployments (per-second, PRO 6000 $3.49/h) [D] | REST (serverless) | Workflow-as-API | Self-built |
| **MCP for Claude Code** | **Official, hosted, verified working here** | Official `runpod-mcp` manages pods/endpoints, **not ComfyUI graphs**; we would still write upload/queue/download glue | A hosted MCP reported [3P], unverified | None |
| Batch / persistence | `submit_batch` (≤50 jobs), saved workflows, job history; concurrency 1 (Standard) / 3 (Creator) / 5 (Pro) [D] | Unlimited if you pay for workers | Yes | Yes |
| Per-job limit | **30 min (Standard/Creator), 1 h (Pro)** [D] | None | Plan-based | None |
| Setup effort from a Mac | **Zero**: sign in, subscribe, run | Docker image or volume, model downloads, node pinning, our own glue | Medium | High |
| Partner models (Kling, Veo, Seedance, FLUX Pro, Nano Banana) | Same credits [V/D] | Separate accounts/keys | Some | Separate |

## 3. Recommendation: Comfy Cloud **Standard** ($20/mo, 4,200 credits ≈ 4.4 GPU-hours)

Why one service and this one:
1. **It already works from Claude Code.** Search, upload, estimate and job tools were verified in this session. Only the plan is missing.
2. **Every model we need is pre-installed**, including the three motion-transfer/replacement models. On RunPod, getting Wan Animate 2 + SCAIL-2 + SAM3 + SeedVR2 working is a project in itself, and debugging it is not what we're testing.
3. **We pay for GPU seconds only.** Our usage is bursty (a few 5–10 s clips per day). A RunPod pod bills while it sits idle, which erases its lower hourly rate unless we automate start/stop.
4. **Partner models on the same credits** give us Kling/Veo/Seedance/Nano Banana as fallbacks without new accounts.
5. 30 min per job is plenty: a 5–10 s clip at 480–720p is minutes, not tens of minutes [H].

When to change:
- **Upgrade to Creator ($35/mo [3P])** when we need our own LoRA import (trained character LoRAs) or 3 parallel jobs.
- **Move heavy, repeatable batch work to RunPod serverless** only if monthly Comfy spend passes ~$100–150 and the workflows are frozen.
  The workflow JSON we save is portable ComfyUI, so nothing is lost.
- A Mac GPU stays out of the plan: 14B video models in bf16/fp8 need 24–96 GB of VRAM [D].

## 4. Cost model (to quote every job before running)

`credits ≈ GPU seconds × 0.266` (+ partner-node credits from `estimate_credits`). $1 ≈ 211 credits [3P, re-check on the billing page].

| Job (first-run estimates, **[H]** until measured) | GPU time | Credits | USD |
|---|---|---|---|
| FLUX.2 Dev / Qwen Image still, 1 image ~1–2 MP | 30–60 s | 8–16 | ~$0.05 |
| Wan 2.2 14B T2V driver, 5 s at 480p (4-step lightx2v) | 3–6 min | 50–100 | ~$0.25–0.50 |
| Wan Animate 2 (int8 + lightx2v), 8 s at 482×854 | 4–10 min | 65–160 | ~$0.30–0.75 |
| Same at 720×1280 | 10–20 min | 160–320 | ~$0.75–1.50 |
| SeedVR2 3B upscale → 1080×1920, 8 s | 3–8 min | 50–130 | ~$0.25–0.60 |
| Kling 4.0 T2V 10 s (partner) | — | **474** [V quote] | ~$2.25 |

After each real run, record the actual `gpu_seconds` from `get_billing_activity` in the production's `costs.md` and replace these guesses.

## 5. Account settings to apply when you subscribe
- Plan: **Standard**. No top-ups until the first milestone is done.
- Spending: every paid run goes through the MCP spend prompt; I quote it in chat first (rule in `CLAUDE.md`).
- Keep OAuth sign-in. Don't paste API keys into chat.
