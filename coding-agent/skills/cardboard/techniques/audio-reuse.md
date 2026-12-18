# Reuse and separate existing audio

Use for a recipe's music, a reference soundtrack, removing a speaker from a bed, vocal/instrumental splitting, or a
longer edit that should keep the same music. Read the recipe brief and media table first: use its separate music and SFX
assets when supplied. The recipe preview can contain speech mixed with music; it is not automatically a clean bed.

## Choose the output

`cb audio process` accepts audio or video media already in the project. Import an attached source with `cb media add`
first if needed. It extracts the soundtrack automatically; detaching an audio track or changing its volume does not
separate the sounds mixed inside it.

| Intent                             | Command                                                              | Output to place |
| ---------------------------------- | -------------------------------------------------------------------- | --------------- |
| Music without a reference speaker  | `cb audio process <project> <media> --workflow remove-music --json`  | `music`         |
| Speech without background music    | Same `remove-music` command                                          | `no_music`      |
| Instrumental without singing       | `cb audio process <project> <media> --workflow split-vocals --json`  | `no_vocals`     |
| Singing vocals alone               | Same `split-vocals` command                                          | `vocals`        |
| Speech without environmental noise | `cb audio process <project> <media> --workflow voice-cleanup --json` | `voice`         |

Both outputs are new media assets, not timeline edits. Select by the returned `label`, then use that track's `mediaId`;
output order is not a selection rule. Run once and reuse those IDs. Each new run spends usage credits. Read
`cb docs audio` for limits and errors. Vocal/instrumental separation does not produce individual instrument stems or
reliably isolate a whoosh from music.

For an excerpt pass `--from`/`--to` in source seconds. The processed file starts at source time zero: a run over 12–16
seconds returns a four-second file whose `in`/`out` are 0–4, not 12–16.

## Place and fit

1. Re-read `timeline.tsx` after processing and locate the returned media. Keep the user's narration on its own track.
2. Place the desired output on a dedicated Music or Vocals track with explicit `start`/`end` and source `in`/`out`. Mute
   (`volume={0}`) or remove only the mixed reference audio that this output replaces; preserve wanted narration.
3. For a longer edit, repeat a suitable instrumental section at beat boundaries. Keep every source range inside the
   file's duration. Use short `audioFadeIn`/`audioFadeOut` overlaps on alternating audio tracks for crossfades, and trim
   the final section to the edit end. This reuses the recording; it is not a newly generated continuation. Text-to-music
   generation does not accept an existing track as a reference, so offer it only when the user wants new music.
4. For a transition sound, use the recipe's separate SFX asset. Otherwise trim an isolated source window as an audio
   clip on an SFX track. Cropping retains any speech or music in that window. When there is no isolated sound, say so
   and offer a library replacement rather than claiming the mixed effect was extracted cleanly.
5. For audio-only changes, preserve existing caption text and timings. When replacing narration, generate or update
   captions only when captions already exist or the recipe or user requests them. Transcribe the intended new narration;
   a reference's speaker or music is not the user's caption source.
6. Run `cb verify`, check clip ranges and levels, and transcribe the selected bed if speech leakage needs checking. A
   transcript can expose remaining words but cannot prove a clean separation. Say when separation quality could not be
   checked; never claim to have listened when only inspecting numbers.
