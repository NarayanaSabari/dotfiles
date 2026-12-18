# Cinematic looks

Ten creative looks, picked by the scene so the look complements the footage without overpowering it. They are 33-point
`.cube` LUTs, Rec.709 in and out, hosted by Cardboard: a grade names one by its address and the apply downloads it into
the project's `luts/` (`cb docs color-grading` has the rest of a grade).

The rule for every pick: **complement and enhance, never overpower**. Hold the exposure, keep skin red-orange, add no
clipping or crushed blacks, and move the overall cast only a little. When in doubt, choose the gentler look and a lower
intensity.

These are for "a cinematic look", "a film look" or "which LUT". "Warmer" and "cooler" mean color temperature, and
matching a reference or fixing a cast is a measured grade: both follow `cb docs color-grading`, not a look.

## 1. Read each scene first

Measure a few frames of every scene with `cb look <project> --at <s>,<s> --stats` and note what follows. Find the scenes
with `cb media scenes <media>`: it gives cut times in the source file, so a cut at source second `t` in a clip sits at
timeline second `start + (t - in)` (at normal speed); use timeline seconds for `--at` and for the adjustments.

1. **Indoors or outdoors.**
2. Outdoors: **weather and time** (sunny, cloudy, golden hour or afternoon, night) and the **sky color** in the top
   third (blue, white or grey, warm, no sky visible).
3. Indoors: **bright or dark** (luma median above 0.5 is bright, below 0.25 is dark). In between, pick by the cast
   (section 3, "The cast, in any scene").
4. The **color cast** of the mid-tones: warm (red minus blue above +0.03), cool (below -0.03), or neutral.

Log footage (Apple Log and other camera Log) is not Rec.709. Ask for the camera's Log to Rec.709 LUT, put it on the clip
as an input LUT (`lut: { file, stage: "input" }`), then add the look.

## 2. The ten looks

Every address starts with `https://assets.cardboard.ai/luts/`.

| #   | Look                  | File                                         | What it does                                            | Keep away from                                       |
| --- | --------------------- | -------------------------------------------- | ------------------------------------------------------- | ---------------------------------------------------- |
| 01  | Golden Olive          | `01-golden-olive-11de28ba1f99.cube`          | warm, green-olive bias, keeps contrast                  | cool or green-heavy scenes, bright warm interiors    |
| 02  | Icy Highlights        | `02-icy-highlights-784a213962e3.cube`        | pure blacks, warm shadows, cool clean highlights        | already-cool cloudy scenes (goes icy)                |
| 03  | Moody Teal and Orange | `03-moody-teal-and-orange-9f78bd8336a6.cube` | dark, teal shadows, orange skin, white capped at 0.85   | anything already dark; daylight exteriors            |
| 04  | Burnt Shadows         | `04-burnt-shadows-7e155706d089.cube`         | crushes blacks, caps white at 0.79, hot and dense       | nearly everything; a deliberate stylised choice only |
| 05  | Soft Matte Fade       | `05-soft-matte-fade-4f086394438e.cube`       | lifted blue-grey blacks, soft, pastel                   | dark scenes (turns milky), skin-heavy shots          |
| 06  | Gentle Teal Lift      | `06-gentle-teal-lift-53a6ffc76346.cube`      | light teal in shadows, mild warmth up top, soft S-curve | dark interiors (loses depth)                         |
| 07  | Golden Hour           | `07-golden-hour-72302cf0f303.cube`           | warm highlights, green-leaning, contrast untouched      | shots that must stay neutral or clinical             |
| 08  | Amber Warm            | `08-amber-warm-10fffd6bf240.cube`            | strong amber from the mids up, blues muted              | warm interiors (doubles the cast), night             |
| 09  | Faded Cyan Film       | `09-faded-cyan-film-91bd3ab9837b.cube`       | grey blacks at 0.09, cyan-green mids, archive feel      | dark scenes, skin close-ups                          |
| 10  | Muted Cool Matte      | `10-muted-cool-matte-0b0096145830.cube`      | lifted blacks, cool mids, restrained                    | dark interiors, night with little light              |

When the request says nothing more: 07 Golden Hour outdoors, 02 Icy Highlights at night and in dark rooms, 06 Gentle
Teal Lift or 10 Muted Cool Matte in bright rooms.

## 3. Pick by scene, best first

The numbers are scores from the ranking at the end: higher is better, and a small bonus can take one past 100. Take the
first look that fits the request; move to the next when it clashes with the clip's cast.

### Outdoors, sunny

- **Blue sky**: 07 (91), 02 (87); 01 or 08 (86) when the request wants a warmer summer feel.
- **White or hazy sky**: 06 (89), 07 (89), 02 (85).
- **Warm sky (afternoon, golden hour, sunset)**: 07 (102), 02 (94), 10 (82).
- **No sky in frame (street, beach close-ups)**: 02 (101), 10 (90), 07 (84).
- Avoid 04 and 03: both crush and oversaturate in daylight.

### Outdoors, cloudy or overcast

- **Grey or white sky**: 06 (82), 07 (74), 10 (71), 05 (71).
- **Blue breaks in the cloud**: 07 (86), 10 (86), 06 (82).
- **Clip already cool or blue**: 06 (80), 10 (75), 05 (74). Never 02 here (scored -5: cool on cool turns steel-blue).
- **Clip already warm**: 02 (86), 07 (84), 06 (78).
- Avoid 04 (5), and 09 on bright overcast (milky).

### Outdoors, night

- 02 (92) first: holds the blacks, keeps neon and street light clean.
- 07 (88) when the lights are warm sodium or tungsten and the request wants warmth.
- 06 (74) or 10 (72) for a cooler city feel on a mid-bright night (median above 0.25).
- Avoid 04 (-81), 09 and 05 (milky grey blacks), and 08 (crushes).

### Indoors, bright (median above 0.5)

- **Warm light (most rooms, tungsten, wood)**: 10 (89), 02 (87), 06 (86), 05 (83). They cool the cast a touch instead of
  stacking more warmth on it.
- **Neutral or daylight-lit room**: 06 (106), 10 (91), 05 (76).
- Avoid 01, 08, 03 and 04: all push a warm room to orange.

### Indoors, dark (median below 0.25)

- 02 (85) first in every cast: keeps true blacks, does not flatten.
- 01 (70) and 07 (68) when the request wants warmth; they lift gently without milkiness.
- 03 (43) only for a deliberately dark teal-and-orange request with a bright subject.
- Avoid 04 (-97, blocks to black), 05 (6, milky), 09, 08 and 10 (all lose the little contrast there is).

### The cast, in any scene

- **Warm clip**: a look that cools the highlights or stays neutral: 02, 10, 06. Not 08 or 01.
- **Cool clip**: a look that adds gentle warmth: 06, 07, 05. Not 02.
- **Neutral clip**: 06 or 07; 02 for crisp, 10 for muted.

## 4. Apply

Put the look on an `<adjustment>` in a `kind="adjustment"` track listed before the video tracks. One scene, one
adjustment: a video that moves between scenes (outdoors, then a dark room, then night) gets one adjustment per scene,
each picked for its scene, at one intensity so the video still reads as one piece. Never put two looks on the same
moment.

Intensity 0.7 to 0.9 for a first-choice look; 0.5 to 0.7 for 03, 04, 08 and 09 if they are used at all. Exposure and
white balance fixes for a single shot go on its `<clip>`, so every look sees consistent input.

```tsx
<track kind="adjustment" name="Looks">
  <adjustment
    start={0}
    end={12.4}
    colorGrade={{
      lut: {
        file: 'https://assets.cardboard.ai/luts/07-golden-hour-72302cf0f303.cube',
        intensity: 0.8,
      },
    }}
  />
</track>
```

The apply downloads the look into the project's `luts/` and rewrites the address to its `luts/…` path, which the
`timeline.tsx` header then lists by the look's name; reuse that path for the next scene with the same look. A single
shot gets its own adjustment spanning just that shot, not a look on its `<clip>`: one grade holds one LUT, so a look
there would replace a Log input LUT.

## 5. Check it

Before adding the look, measure a few frames of every scene with `cb look <project> --at <s>,<s>,<s> --stats`, with any
Log input LUT and shot fixes already on, and keep the numbers. Add the look, measure the same frames again (add
`--sheet grade.jpg` to see them), and compare. `--compare` is not the baseline here: it turns every grade off, the input
LUT and shot fixes included, so it measures against the raw footage.

- luma median within 0.04 of the source (0.06 on dark scenes);
- crushed (luma ≤ 0.02) and blown (≥ 0.98) shares from `clipped` no higher than before;
- skin hue still in the red-orange range;
- mid-tone cast moved by less than 0.03.

When a check fails, take the next look in the scene's list rather than fighting it with wheels or curves.

## How the ranking was made

Each look was applied to three frames from each of 50 Rec.709 stock clips (10 sunny, 10 cloudy, 10 bright indoors, 10
dark indoors, 10 night). Each result scored 100 minus penalties for exposure drift, new clipping or crushing, lifted
blacks above 0.06, dulled whites, saturation or contrast change outside 0.85 to 1.3 times, mid-tone cast shift, and skin
hue or saturation drift, plus a small bonus for added colorfulness and contrast within bounds. Sky color, cast and
brightness were measured from the source frames. The metric rewards restraint: it says which look enhances without
damage, not which is the most dramatic.

In a Cardboard project with one adjustment per scene over five test clips at 0.8 intensity, the import worked,
`cb verify` passed, and before-and-after measurement showed exposure held within 0.03, blown highlights gone (1.1% to
0%), saturation up about 15% and the mid-tone cast unchanged.
