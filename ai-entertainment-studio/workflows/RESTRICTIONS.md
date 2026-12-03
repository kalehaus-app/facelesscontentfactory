# Why recognisable actors and characters get flagged, and the legitimate route

Researched 2026-12-03 (web, mostly search snippets; re-verify before relying on any single clause). [V] verified by our own tool
calls · [D] documented by the vendor · [3P] third-party report · [H] hypothesis.

## The short answer
The flags are **deliberate policy, not a model quirk**. They come from several layers at once: the hosting platform, the
model provider and the law/social platforms behind them. Switching models or platforms changes *how strict the filter is*, not
*whether the use is permitted*. Depicting a real actor (or a studio-owned character) without consent needs the person's consent
(right of publicity) and the IP owner's licence, whichever tool renders it. That includes open-weight Wan on a self-rented GPU,
which has no filter.

**Our policy (updated 2026-12-03):** recognition stays central to the format, so we use characters we have the right to use:
(1) **public-domain characters** in their public-domain form, (2) **licensed** characters or likenesses, (3) **consenting** performers with an
AI-processing release, and (4) our own original recurring characters. Parody is allowed as a *copyright* argument for transformative
commentary, but we don't rely on it for real people (see below). We do not build or document ways around a provider's safeguards.
No real actor's likeness, ever, unless licensed. Details and the territory checks: the last section of this file.

## Where each restriction lives

| Layer | Who | What it restricts | Where the check happens |
|---|---|---|---|
| Platform | **Higgsfield** (Isekai, Genjutsu, Kling MC on Higgsfield) | User is responsible for IP and likeness (ToS). Isekai's own model card: "only use photos of people who agreed… you must own the photos or have permission" [V]. Team-plan *content scoring* flags similarity to celebrities, characters, logos and artworks [D] | Input image screening + output similarity scoring + reports [D/3P] |
| Model provider | **Kling** (Kuaishou) | Community Policy: respect others' likeness, privacy and reputation; public-figure inputs get high-risk screening [D/3P] | Automated + human review of inputs/outputs [3P] |
| Model licence | **Wan 2.2 Animate / Wan Animate 2** (Apache 2.0, open weights) | No built-in filter; the licence disclaims outputs but you are accountable; Apache does **not** clear rights to the face or body you put in [D] | Nowhere: all responsibility moves to us |
| Hosts of open models | fal, WaveSpeed, Comfy Cloud (we're running here now; its AUP was **not found** in our 2026-12-03 search, so we read it before the first paid run and treat the fal/WaveSpeed rules as the minimum) | Written consent required for identifiable people; non-consensual likeness/deepfakes banned [D] | AUP + enforcement |
| Law | US right of publicity (state), NO FAKES Act (passed Senate Judiciary June 2026, floor status unconfirmed), EU AI Act Art. 50 deepfake disclosure (since 2 Aug 2026) | Commercial use of identity without consent; undisclosed deepfakes. **Fair use/parody is a copyright defence, not a publicity-rights defence** | Courts/regulators |
| Distribution | Instagram/Meta, TikTok | Realistic AI must carry an AI label; misleading depictions of public figures banned; undisclosed AI profiles lose reach (Meta, Aug 2026) | Upload classifiers + labels + reports |

So, to the question of what drives the difference between tools: mostly the **platform and provider layer** (Higgsfield/Kling screen
inputs and score outputs; a self-hosted Wan has none). The **generation method** matters only in that replacement (Isekai)
and motion transfer both start from a face image, which is where input screening applies. The **reference asset** itself is what
gets matched. None of this changes the legal and platform rules downstream.

## How to get "instantly recognisable" without real people (the legitimate playbook)
1. **Genre codes carry the recognition**: set dressing, wardrobe silhouettes, lighting, lens, grain, aspect ratio, era-correct colour.
   "Edwardian drawing room + black mourning silk + candlelight" reads as *period drama* in one frame. No actor needed.
2. **Public-domain characters and archetypes, not lookalikes**: we never prompt "looks like <actor>" and never copy a protected
   *adaptation's* look (a studio's costume design, makeup, set or logo). A public-domain character (Sherlock Holmes, Dracula) is used in
   its **original-text / original-illustration** form with an original face. We also keep our own recurring characters (Lady Agatha, Gerald).
3. **Licensed likeness** when a real face is wanted: a consenting actor or creator (release covering AI processing), or an
   official licensing deal. Isekai is built for exactly that: "replace the people in a video with the people in photos" *who agreed*.
4. **Label it** as AI on IG/TikTok. It's required, and it doesn't hurt this format (the joke depends on it being impossible).

## Stock footage: the performer is a real person too
Driving clips show real people. Pexels/Pixabay don't cover identifiable people for commercial or promotional use without a release,
and Pixabay's 2025 terms say content can't be "incorporated into AI generation tools" (ambiguous, so treat it as a no). See
`MOTION_SOURCES.md` for the ranking. Mocap renders on a neutral mannequin avoid this entirely.

## Recognisable characters we can use (researched 2026-12-03; re-check per territory before each production)
[D/3P] from search snippets and public-domain summaries. **Not legal advice.** For anything commercial or high-stakes, check with a lawyer.

### The rules that decide it
- **Public domain is territorial.** A character can be free in the US and protected in the UK/EU (life + 70 years). We publish worldwide,
  so a character must be clear in the **US, UK and EU** to count as safe.
- **Only the public-domain version is free.** Later additions (a film's costume, a sequel's traits, a studio's design) can still be protected.
  Work from the original text and its period illustrations.
- **Trademarks don't expire with copyright.** Names and designs still used as brands (Mickey Mouse, Popeye, Tarzan) carry trademark risk
  when used in a way that suggests endorsement. Never use them as a brand or logo.
- **Parody** is a copyright defence (strong in the US, narrower in the UK/EU "caricature, parody or pastiche" exceptions). It is **not** a
  defence against right of publicity, passing-off, trademark or platform likeness rules.
- **Real people:** no real actor's or public figure's likeness without a licence or consent. Historical figures long dead are generally lower
  risk, but no defamation and nothing that reads as genuine footage.

### Character list
| Status | Characters | Notes |
|---|---|---|
| **Safe in US/UK/EU** [D] | Sherlock Holmes & Dr Watson, Dracula, Frankenstein's creature (not the Universal flat-head/bolts look), Dr Jekyll & Mr Hyde, Dorian Gray, Mr Darcy & the Bennets, Ebenezer Scrooge, Robin Hood, King Arthur & the knights, the Three Musketeers, the Phantom of the Opera (Leroux original), Alice (Tenniel illustrations), Captain Nemo, the Invisible Man (Wells), Count of Monte Cristo, Greek/Norse myth figures, long-dead historical figures | Holmes: US-free since 2023, UK long before; Doyle estate claims are over. Use the **Sidney Paget** look (deerstalker and Inverness cape come from Paget/illustrations, not from a film) |
| **US-only, avoid** | Winnie-the-Pooh (UK copyright until 2027), Tintin (EU until 2053), Miss Marple / Poirot (Christie: UK until 2046), early Mickey/Popeye/Tarzan (trademarks) | Not safe for a worldwide account |
| **Special case** | Peter Pan | UK: Great Ormond Street Hospital holds a perpetual royalty right for performances/adaptations; avoid |
| **Licensed only** | Any modern franchise, any studio's version of a classic, any living or recently dead actor | Needs a deal in writing |

### How recognition carries without risk
Classic silhouette from the original illustrations + era-accurate set + the character's canonical traits (Holmes's violin, pipe, magnifier,
deduction). The face is always original and the character sheet is ours. The joke comes from the situation, not from impersonation.
