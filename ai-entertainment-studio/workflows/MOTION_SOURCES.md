# Reusable motion-reference footage (driving videos) without filming every time

Researched 2026-12-03, mostly from search snippets; re-read each licence before buying or using. Record every clip's source and licence
in `references/motion/SOURCES.md`.

## Ranking for us

| Rank | Source | Why | Caveats |
|---|---|---|---|
| 1 | **3D mocap rendered as video**: Mixamo (free, Adobe), Rokoko Motion Library, ActorCore | No real person in the driver at all. Commercial renders allowed. Huge dance/sport/fight/gesture catalogues. Unlimited reuse; we control camera angle, framing and duration to match our character still exactly | Needs a render step (Blender: mannequin + animation + camera → MP4). Mixamo bans ML *training*; using renders as a generation input is a grey area per community answers [3P]. ActorCore excludes AI training. **[H] Motion-transfer models may read a mannequin less well than a real human. That's our first thing to test** |
| 2 | **Envato Elements** (subscription) | The only library found with explicit language that **AI-input use is allowed**, with output under the Elements licence [D] | Check the model release per clip. No redistribution |
| 3 | **Our own or commissioned performers** | Cleanest rights (release + choreography assignment + AI-processing consent); best for dance and sport | Costs a shoot. You said not for every production, so we keep it for hero pieces |
| 4 | **Higgsfield's own Genjutsu "Higgsfield" presets** | Curated driving videos inside the platform, already cleared for use there [V: gallery exists] | Fixed choreographies; other creators use them too. **Community presets are user-generated, so their rights are unknown and we don't use them** |
| 5 | Pexels / Mixkit (free) | Many dance clips, commercial use OK | No release for identifiable people in commercial use; no explicit AI-input permission. Only use clips where the performer is fully replaced and not identifiable; keep it low-stakes |
| ✗ | Pixabay, Storyblocks, Coverr (free tier) | Terms appear to forbid AI-tool/ML use (Storyblocks §2.8/2.9; Pixabay 2025 guide; Coverr snippet) | Avoid unless written clearance |
| ✗ | Bandai Namco mocap dataset | CC BY-NC (non-commercial) | Avoid |
| ✗ | Trending TikTok dances by identifiable choreographers | Choreography can be copyrighted (*Hanagami v. Epic*, 9th Cir. 2023, settled 2024); music rights are separate | Use generic, stock or mocap moves, or commission |

**Also an option, at no rights cost:** generate the performance itself with a video model (an anonymous dancer in a white studio, from
Kling 4.0/Seedance) and use *that* as the driver. Costs credits, quality unproven. Fallback only.

## Recommended setup
1. **Mixamo → Blender pipeline** for dance and gesture drivers. Blender isn't installed in this cloud container yet and mixamo.com is network-blocked here,
   so either you download FBX animations from Mixamo (free Adobe login) and I render them, or we run it on your Mac.
   Render settings: grey mannequin, plain mid-grey floor and back wall, 1080×1920, 24/30 fps, a camera matched to the character still.
2. **Envato Elements** if mocap renders transfer poorly (one subscription, needs your approval; nothing bought).
3. Hero pieces: a commissioned dancer, using a release template we'll draft.

## Network note
Pexels, Pixabay, Mixkit and Mixamo are all blocked from this cloud session. Either you download clips into `references/motion/`,
or you give me a direct HTTPS file URL and Higgsfield imports it server-side (`media_import_url`, free).
