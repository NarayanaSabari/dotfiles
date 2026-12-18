# Reverse a video

The result is a Cardboard project whose export matches the original frame for frame and stays editable. Build to the
Cardboard skill and `cb docs`, and work the way you normally would, with `cb`, ffmpeg (`cb doctor` prints Cardboard's
own), python and your own eyes. Rebuild the video as it is; remix it only when the person asks.

## The original decides the frame

1. `cb media probe <project> <video>`: its size, frame rate and length. Every time you write is frame ÷ fps rounded down
   (frame 83 at 30 fps is `2.766666`): `2.767` lands a frame late. The film's length is the video's frames ÷ fps, not
   the audio's length.
2. Every cut with its frame, including jump cuts and punch-ins inside one take, which a scene score alone misses: run
   `cb media scenes`, then confirm each one, and look for the ones it missed, by reading consecutive frames. Every shot
   starts at its listed time.
3. The sound is the original's: play it as one `<audio src="<video>">` over the whole film (no extracted or re-encoded
   track); every clip is muted.
4. Read consecutive frames wherever something changes: each cut, entrance, exit and transition, a few frames either side
   (`cb media grab <project> <video> --fps <fps> --from a --to b --crop x,y,w,h`, or `cb media filmstrip --at …`).
   Sheets a second or a quarter apart miss 1–3-frame timing, which way things enter and leave, blurs and dissolves at
   cuts, and one-frame flashes.

## Every layer

- **A component** (text, captions, stickers, cards, UI and screen recordings, charts, maps) is rebuilt as a `<code>`
  graphic.
- **A sub-asset** placed inside the frame (a photo, a clip, an album cover, a logo or app icon, the people in a photo or
  collage) is cut from the original on its own box: a still with `cb media grab --crop` then `cb media add`, or a clip
  as a muted `<clip>` of the original with `crop` and `transform` set to that box. A logo is cut where it is largest, or
  is the real mark; never drawn by hand.
- **A person on screen** is re-shot with `cb generate video` (with `--character` for someone who appears more than
  once), matched to the original's framing, wardrobe, setting, gestures and timing.
- **An animated or painted film:** each drawing is rebuilt as a graphic, or cut from the original on its own box when it
  is a still image placed in the frame.
- Never play the original's whole frame.

When the project follows a brand kit, rebuild the reference's structure, timing and motion, and take colors, typefaces,
logos and wording from the kit instead of the original (`cb docs brand`): name the kit's typefaces in the rebuilt
graphics where the original's faces were, and the kit's logo replaces the original's.

What decides whether drawn things match: text sized from its ink (measure the letters' height in pixels, not the box),
caption switch frames from the caption band's pixels, hard switches where the original switches hard, the backdrop's
exact colour or gradient, motion blur where the original blurs, and sweeping fills and outlines timed from consecutive
frames. Look at every large word through its whole life before you build it.

## Check once, at the end

Check from frames, never with `cb export`: an export covers the person's editor while it renders and spends one of their
plan's exports. Export only when they ask for the file.

1. While building, check a few moments: `cb look <project> --at t,t,…` beside `cb media grab` of the original at the
   same times.
2. When every shot has content: `cb verify` and fix its errors. Keep what the original itself does (its colours, its
   tiny text) even when a check flags it.
3. Compare the whole film frame by frame. Render the rebuild, up to 240 frames a call, with
   `cb look <project> --range a,b --every <s> --width 640 --out <dir>`; take the original's frames at the same times
   with ffmpeg, picked by frame number (time × fps, rounded to the nearest) and scaled to 640 wide; diff each pair with
   ffmpeg or python. Check the timeline's cuts against your cut list, its length against the film's, and that the
   original's sound starts at 0 untrimmed and runs the whole film, and look at the worst moments by per-frame
   difference, each beside the original's frame. Outside the app, `cb preview <project> --no-fast` renders the whole
   film to one 720p, 30 fps file to diff instead, and spends no export; use it only for a film at 30 fps, as it has no
   frames between those.
4. Fix what it names that you can see: a missing cut or element, a wrong time, size, weight or colour. Compare once
   more, then stop.

Work alone: one agent holding the whole film beats subagents that each re-watch it. Write a short `REVERSE.md` in
`.context/` at the end: what is rebuilt, cut and re-shot, what is approximate (a substituted font), and the last
comparison's numbers. It holds no prices or credit numbers.
