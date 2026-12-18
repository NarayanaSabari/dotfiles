# Transitions

The detail behind the Transitions skill. Its steps, questions and rules hold throughout; each numbered section adds to
the skill's step of the same number.

## 1. Read the video

Read the whole timeline, transcript, on-screen text and music. Work out, without asking:

- **Category**: talking head (also tutorials, explainers, podcasts, corporate), film edit, travel vlog, vlog,
  aftermovie, fitness, wedding, sports, music video, real estate, documentary. Ads and promos follow talking head for
  text and product safety with travel vlog energy. Memorials and news follow documentary, calmer, with no flashes. A
  mixed video uses each section's category.
- **Pace**: calm, balanced or energetic, from shot length, music and motion. Words in the request ("chill", "punchy")
  decide it.
- **Music**: measure beats, downbeats, phrase ends, drops and silences from the audio (music facts or the waveform), not
  by guessing. **Speech**: sentence ends and pauses.
- **Where text and faces are**: every span with captions or on-screen text, every speaking face, letterbox bars.
- **Existing transitions**: if clips are cut to the beat, those cuts are the user's style; land transitions on them.

## 2. Sort every cut

Classify each cut by the biggest change across it. Unsure, pick the lighter one.

- **Continuous** (same moment, new angle, reaction, B-roll and back, next speaker): a cut, a push or wipe, or a J/L-cut.
- **Beat** (next step or example, new place same activity, short time skip, shot change inside a montage): a light to
  medium transition is the norm; keep the cut when it already lands on motion or the beat, or the run needs a breath.
- **Break** (new section, big time jump, new place and activity, memory, tonal reversal, hook to body, build to drop,
  the reveal): a stronger transition. The reveal gets the strongest one, finishing as the reveal lands.
- **Bookend**: short-form opens on a hard cut and ends on a cut or loop; long-form or cinematic can fade.

While sorting, look for the one cut where an AI transition would clearly beat everything else (see AI transitions).

## Presets

Leave `duration` out to use the preset's own length.

| Preset id          | Default | Options                            | Says                             | Check                                                          |
| ------------------ | ------- | ---------------------------------- | -------------------------------- | -------------------------------------------------------------- |
| `whip-pan`         | 0.4 s   | direction                          | Fast travel, energy              | Direction follows the motion in the footage                    |
| `white-flash`      | 0.6 s   |                                    | Hit, reveal, euphoria            | Light captions still readable at the white peak                |
| `inverted-flash`   | 0.1 s   |                                    | Shock, a signature hit           | Never on a speaking face; captions readable                    |
| `three-rectangles` | 0.85 s  | variant `vertical` or `horizontal` | A structured, graphic reveal     | Boxes show the subject, not empty sky; clear of captions/faces |
| `rectangular-zoom` | 0.5 s   | variant `in` or `out`              | Step into or out of a detail     | Grows from frame centre, so not over a face                    |
| `grid-reveal`      | 0.7 s   |                                    | Next, structured                 | Lists, steps, stats; cells clear of captions                   |
| `thermal-flash`    | 0.32 s  | variant `warm` or `cool`           | Heat, a punchy stylised hit      | Never on a speaking face; doesn't fight a strong grade         |
| `mask-glitch`      | 0.22 s  |                                    | A subject bursts in              | Needs a clear person in the incoming video                     |
| `cutout-whip`      | 0.45 s  | direction                          | The next subject whips in        | Needs a clear person in the incoming video                     |
| `mask-zoom-in`     | 0.45 s  |                                    | Fly into the subject, out of it  | A clear subject near the centre of the outgoing video          |
| `mask-zoom-out`    | 0.55 s  |                                    | The last shot was inside this    | A clear subject near the centre of the incoming video          |
| `object-wipe`      | 1 s     | direction `left` or `right`        | Someone passing reveals the shot | Someone in the incoming video crosses the frame that way       |
| `push`             | 0.5 s   | direction                          | Next, continuity                 | Direction follows the motion                                   |
| `wipe`             | 0.5 s   | direction                          | Slide to the next thing          | Direction follows the motion                                   |
| `cross-zoom`       | 0.5 s   |                                    | Zoom through, energy             | Needs a subject or detail to push into                         |
| `film-burn`        | 0.6 s   |                                    | Warmth, nostalgia                | Middle frame isn't a muddy grey                                |
| `dissolve`         | 0.6 s   |                                    | Gentle link, time passing        | Needs media past the cut on both clips                         |
| `fade`             | 0.5 s   |                                    | Dip to black: an ending, a break | Long-form or bad news; never opens a short-form video          |
| `glitch`           | 0.35 s  |                                    | Digital tear                     | Only for tech, data, AI, sci-fi or screens; at most 2          |

- `whip-pan`, `push`, `wipe` and `cutout-whip` take `direction`: `left`, `right`, `top` or `bottom`. `object-wipe` takes
  `left` or `right`, the way the person in the incoming video moves.
- `whip-pan`, `white-flash`, `inverted-flash`, `three-rectangles`, `rectangular-zoom`, `grid-reveal`, `thermal-flash`,
  `cutout-whip`, `mask-zoom-in`, `mask-zoom-out` and `object-wipe` are timed to their default length and ignore easing.
  Change their duration only to land on a beat.
- **Subject transitions** cut the subject out of a clip: `mask-zoom-in` out of the outgoing clip; `mask-glitch`,
  `cutout-whip`, `mask-zoom-out` and `object-wipe` out of the incoming one. That clip must be a video with a clear
  person or object. A new cut-out takes a minute or two and a few credits; it needs no approval, and these are not AI
  transitions. The mask zooms push into the centre of the frame, so a subject far off-centre drifts out of view.
- Other presets in the panel (light leak, chromatic aberration, fly, scale, zoom, radial wipe, ink bleed) are outside
  this skill; use them only when the user asks.

## Category table

Each preset in **Main** carries the category, **Yes** is free to use, **Capped** gives the most per 30 s of video (scale
for longer ones), and anything not listed is off. `glitch` is tech-only everywhere, and music video may use it freely.
"Mask zooms" means `mask-zoom-in` and `mask-zoom-out`, counted together. Every category may also cut, match cut, smash
cut and J/L-cut.

| Category     | Main       | Yes                                                                                                                                        | Capped                                                                                                |
| ------------ | ---------- | ------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------- |
| Talking head | push, wipe | whip-pan, white-flash, mask-glitch, object-wipe, cross-zoom, film-burn, fade                                                               | grid-reveal 2, cutout-whip 1, dissolve 1                                                              |
| Film edit    |            | whip-pan, white-flash, thermal-flash, mask-glitch, cutout-whip, mask zooms, object-wipe, push, wipe, cross-zoom, film-burn, fade           | inverted-flash 2, three-rectangles 1, rectangular-zoom 1, dissolve 1                                  |
| Travel vlog  |            | all but inverted-flash and dissolve                                                                                                        | inverted-flash 1, dissolve 1                                                                          |
| Vlog         |            | whip-pan, white-flash, thermal-flash, mask-glitch, cutout-whip, mask zooms, object-wipe, push, wipe, cross-zoom, film-burn, dissolve, fade | inverted-flash 2, three-rectangles 1, rectangular-zoom 1, grid-reveal 1                               |
| Aftermovie   |            | whip-pan, white-flash, thermal-flash, mask-glitch, cutout-whip, mask zooms, object-wipe, push, wipe, cross-zoom, film-burn, fade           | inverted-flash 2, grid-reveal 2, three-rectangles 1, rectangular-zoom 1, dissolve 1                   |
| Fitness      |            | whip-pan, white-flash, mask-glitch, cutout-whip, object-wipe, push, wipe, cross-zoom, film-burn, fade                                      | three-rectangles 2, grid-reveal 2, thermal-flash 2, rectangular-zoom 1, inverted-flash 1, mask zoom 1 |
| Wedding      | dissolve   | fade, film-burn, object-wipe, push, wipe, cross-zoom (soft)                                                                                | white-flash 2 (rings, exit), mask zoom 2; party only: whip-pan, mask-glitch 1, cutout-whip 1          |
| Sports       |            | whip-pan, white-flash, mask-glitch, cutout-whip, mask zooms, object-wipe, rectangular-zoom, push, wipe, cross-zoom, fade                   | inverted-flash 2, thermal-flash 2, three-rectangles 1, grid-reveal 1 (stats), dissolve 1, film-burn 1 |
| Music video  |            | all but three-rectangles and grid-reveal                                                                                                   | three-rectangles 2, grid-reveal 1                                                                     |
| Real estate  | push, wipe | dissolve, cross-zoom, mask zooms (doors, windows), object-wipe, fade                                                                       | whip-pan 2 (slow), film-burn 2, rectangular-zoom 1, white-flash 1, grid-reveal 1 (room list)          |
| Documentary  | dissolve   | fade, object-wipe, push, wipe                                                                                                              | cross-zoom 2, whip-pan 1, white-flash 1, mask-glitch 1, mask zoom 1, grid-reveal 1, film-burn 1       |

- **Mask Glitch is a go-to**: in film edits, aftermovies, travel vlogs, fitness and vlogs, use it once or twice where a
  clear person enters or the music drops. On a talking head, once on the hook or a key line.
- **Talking heads** draw from the whole allowed set: pushes and wipes in all four directions, whips both ways, film
  burn, white flash, grid reveal for lists, object wipe where someone walks through the B-roll, mask glitch or a cut-out
  whip on the hook. Use at least four different presets.
- **Wedding**: soft and flowing; energy only in the party. **Sports**: whip in the direction of the play; biggest
  transitions on goals and the final whistle; keep the score readable. **Real estate**: smooth and premium, no colour
  flashes on rooms. **Documentary**: mostly cuts and dissolves; nothing that makes real footage look staged.

## 4. Decide

- **Pick the set first**: a section transition, a time transition, one or two beat transitions, an energy transition for
  drops if the pace calls for it, and the bookends. Four to six presets is typical; they should feel like one family.
- **Vary**: the stylised presets (inverted flash, thermal flash, grid reveal, three rectangles, rectangular zoom, the
  mask zooms) about twice each.
- **Direction** follows motion in the footage. With none, choose by meaning: next = right, back = left, rise or reveal =
  up, drop = down.
- **How many**: film edit, travel vlog, aftermovie, fitness, sports and music video get a transition on most beat cuts
  (60–80%), every section change and the drop. Vlog: every section or place change and most beat cuts in music-led
  parts. Talking head: every B-roll entry and exit, every topic change, the key lines. Wedding, real estate,
  documentary: every section or room change and the key moments.

## Timing

| Pace      | Length                 |
| --------- | ---------------------- |
| Calm      | 0.5–0.8 s (fades ~1 s) |
| Balanced  | 0.3–0.5 s              |
| Energetic | 0.15–0.3 s             |

- For the presets that take easing: arriving `ease-out`, leaving `ease-in`, across `ease-in-out`.
- Reveals finish on the beat's hit, they don't start on it.
- Don't cover the next speaker's first word.
- A transition draws the incoming clip from before its in point. When either clip has little media past the cut, use a
  short preset (`white-flash`, `inverted-flash`, `thermal-flash`, `mask-glitch`, `glitch`) or keep the cut. No frozen or
  repeated frames.

## Legibility

- White or light captions vanish on white frames. On captioned videos keep the white peak to 1–2 frames, or place it
  between caption lines. The same goes for inverted flash, three rectangles and grid reveal.
- Don't let a flash wash out the stressed word (a number, a name, the punchline).
- Letterbox bars stay black.

## Sound effects

Use Cardboard's sound library, matched to the transition: whip, push, wipe, cut-out whip, object wipe = whoosh or swish;
zoom, mask zoom = rising whoosh; thermal flash = a hit or static crackle on the cut; flash, reveal = riser into it, hit
or shimmer on it; glitch = static or data blip; grid and steps = click or pop; fade = low boom; film burn = shimmer or
soft swell.

- Leave many lighter transitions silent.
- The hit lands on the frame the new shot arrives; a whoosh starts about 0.4 s before.
- Sit about 3 dB under the voice and music, never louder than either, and never over a word.

## AI transitions

- Only at the cut the person approved. Elevator (a drop or rise to another level) or AI interpolation (this becomes
  that) for shots no preset can bridge.
- Grab A's last frame and B's first frame and run
  `cb generate video --image <A's last frame> --end-image <B's first frame>` with the movement in one sentence and what
  must not change (people, product, framing, grade). It uses Kling 3; quote the cost from `cb generate models`. Generate
  once: no drafts, retries or batches.
- Choose a preset for that cut too. If the result flickers, ghosts, drifts in identity or product, or clashes in colour,
  use the preset instead. Real estate and documentary: never anything that changes what is real.

## 5. Check

Beyond the skill's checks on each transition: whip peak not mirrored, boxes show the subject, film burn not muddy, and
cut-out edges have no halo, gap or doubled body edge. Then the whole video: duration and sync unchanged, the drop has
its transition.

## Reply

The counts are transitions, sounds and cuts kept; say what the check found and what you fixed. Offer changes as: "Done:
N transitions added. Want any changes?" [Faster] [Slower] [More] [Fewer] [Different type] [Undo all].
