# Why recognisable actors and characters get flagged, and the legitimate route

Researched 2026-12-03 (web, mostly search snippets; re-verify before relying on any single clause). [V] verified by our own tool
calls · [D] documented by the vendor · [3P] third-party report · [H] hypothesis.

## The short answer
The flags are **deliberate policy, not a model quirk**. They come from several layers at once: the hosting platform, the
model provider and the law/social platforms behind them. Switching models or platforms changes *how strict the filter is*, not
*whether the use is permitted*. Depicting a real actor (or a studio-owned character) without consent needs the person's consent
(right of publicity) and the IP owner's licence, whichever tool renders it. That includes open-weight Wan on a self-rented GPU,
which has no filter.

**Our policy:** original characters built from **genre archetypes**, plus licensed or consenting likenesses only. We do not build or document
ways around a provider's safeguards. The upside: an account built on original recurring characters can't be taken down for
likeness/IP claims, and it owns its characters (series, merch, brand deals). Leaning on celebrity faces gives neither.

## Where each restriction lives

| Layer | Who | What it restricts | Where the check happens |
|---|---|---|---|
| Platform | **Higgsfield** (Isekai, Genjutsu, Kling MC on Higgsfield) | User is responsible for IP and likeness (ToS). Isekai's own model card: "only use photos of people who agreed… you must own the photos or have permission" [V]. Team-plan *content scoring* flags similarity to celebrities, characters, logos and artworks [D] | Input image screening + output similarity scoring + reports [D/3P] |
| Model provider | **Kling** (Kuaishou) | Community Policy: respect others' likeness, privacy and reputation; public-figure inputs get high-risk screening [D/3P] | Automated + human review of inputs/outputs [3P] |
| Model licence | **Wan 2.2 Animate / Wan Animate 2** (Apache 2.0, open weights) | No built-in filter; the licence disclaims outputs but you are accountable; Apache does **not** clear rights to the face or body you put in [D] | Nowhere: all responsibility moves to us |
| Hosts of open models | fal, WaveSpeed, (Comfy Cloud: AUP not found yet) | Written consent required for identifiable people; non-consensual likeness/deepfakes banned [D] | AUP + enforcement |
| Law | US right of publicity (state), NO FAKES Act (passed Senate Judiciary June 2026, floor status unconfirmed), EU AI Act Art. 50 deepfake disclosure (since 2 Aug 2026) | Commercial use of identity without consent; undisclosed deepfakes. **Fair use/parody is a copyright defence, not a publicity-rights defence** | Courts/regulators |
| Distribution | Instagram/Meta, TikTok | Realistic AI must carry an AI label; misleading depictions of public figures banned; undisclosed AI profiles lose reach (Meta, Aug 2026) | Upload classifiers + labels + reports |

So, to the question of what drives the difference between tools: mostly the **platform and provider layer** (Higgsfield/Kling screen
inputs and score outputs; a self-hosted Wan has none). The **generation method** matters only in that replacement (Isekai)
and motion transfer both start from a face image, which is where input screening applies. The **reference asset** itself is what
gets matched. None of this changes the legal and platform rules downstream.

## How to get "instantly recognisable" without real people (the legitimate playbook)
1. **Genre codes carry the recognition**: set dressing, wardrobe silhouettes, lighting, lens, grain, aspect ratio, era-correct colour.
   "Edwardian drawing room + black mourning silk + candlelight" reads as *period drama* in one frame. No actor needed.
2. **Archetypes, not lookalikes**: we never prompt "looks like <actor>" or reproduce a specific character's signature costume, props
   or set. We design our own recurring characters (Lady Agatha, Gerald the regional manager) and keep them consistent.
3. **Licensed likeness** when a real face is wanted: a consenting actor or creator (release covering AI processing), or an
   official licensing deal. Isekai is built for exactly that: "replace the people in a video with the people in photos" *who agreed*.
4. **Label it** as AI on IG/TikTok. It's required, and it doesn't hurt this format (the joke depends on it being impossible).

## Stock footage: the performer is a real person too
Driving clips show real people. Pexels/Pixabay don't cover identifiable people for commercial or promotional use without a release,
and Pixabay's 2025 terms say content can't be "incorporated into AI generation tools" (ambiguous, so treat it as a no). See
`MOTION_SOURCES.md` for the ranking. Mocap renders on a neutral mannequin avoid this entirely.
