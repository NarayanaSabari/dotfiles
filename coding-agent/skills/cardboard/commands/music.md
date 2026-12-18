# cb music — keep a project's music map, read its music facts and check takes against it

```
cb music map <project> [--set <file|->] [--check]
cb music facts <project>
cb music fit check <project> [media...] [--start <s>]
```

<!-- music-library: music-search -->

<!-- /music-library -->

## Music map

A music map says what a video needs from its music: who leads each part, how much energy the music has there, the
moments it marks. It is kept in the project's `project.json` as `musicMap`, so it lasts across sessions. Music made for
the video and the mix read it. `cb docs soundtrack` says how to write one.

`cb music map <project>` prints the saved map and what in it no longer fits the timeline, or says no map is saved and
where the picture ends.

`--set <file>` reads the map as JSON from a file, or from stdin with `-`, and saves it in place of any saved map. A map
that breaks the schema is refused with the path and reason of each problem, exit code 1, and nothing is saved. The saved
map then prints with its problems. Saving touches nothing on the timeline.

`--check` prints only the problems and exits 1 when there is one, or when no map is saved:

- The map's `durationSeconds` is more than half a second off the end of the picture: the latest end of a visible video,
  image, text, code or shader item. Captions, adjustment layers and audio past it do not count. With no picture, the end
  of the captions and adjustment layers, else of the sound.
- Moments fall after `durationSeconds`, where no music plays to mark them.

`--json` prints `{ project, pictureEnd, musicMap, problems }` in every mode; `musicMap` is `null` when none is saved.
Each problem is `{ kind: "duration_off_picture", durationSeconds, pictureEnd }` or
`{ kind: "moments_past_end", count, times }`.

The MCP tools are `read_music_map` and `save_music_map`, which takes the map as an object in `map`.

## Facts

`cb music facts <project>` reads the facts of the edit that a music map is written from. It reads the timeline and the
cached transcripts, and transcribes nothing. Run `cb audio transcribe` first on each clip whose speech you need. For up
to three clips of 20 seconds or longer, the longest first, it detects the cuts inside the clip and caches them per
media. The first run on a long clip takes a few seconds. A timeline with no picture is refused with exit code 1.

The text prints a summary line, then each fact that has entries, with times as `m:ss`. `--json` prints the facts with
exact seconds:

- `duration`: the end of the picture, the same end `cb music map` checks `durationSeconds` against. Captions, adjustment
  layers and audio past it do not count.
- `speech.regions`: where anyone speaks, with words closer than `mergedGapSeconds` joined. The gap is 0.7 s, or 1.5 s or
  3 s when more than 60 regions would remain.
- `speech.mainSpeaker` and `speech.otherVoices`: where the main voices speak, and where the other voices speak.
- `speech.mainVoices`: the main voices, each a media id and speaker number such as `media-1#0`, or `voiceover` for all
  narration. In each file, the voice that speaks longest is main when it speaks at least 3 s. Another voice of that file
  is main when it speaks at least 30% as long. Speakers are not matched across files.
- `speech.coverage`: the share of the picture with speech, from 0 to 1.
- `musicLedWindows`: stretches of 3 s or more where nobody speaks.
- `cuts`: `times` of every cut, `perMinute`, and `source`. A cut comes from the timeline when one clip or image ends and
  the next begins. A cut comes from scene detection when the shot changes inside one clip. `source` is `timeline`,
  `scene_detection`, `both` or `none`.
- `pace`: cuts a minute in each 10 s window, with `change: "faster"` or `"slower"` where the rate at least doubles or
  halves by at least 6 cuts a minute.
- `events`: `title_text` for each text item, with the earliest of each run of the same text and at most 40 of them.
  `transition` for each transition in or out of a clip, with the transition's name.
- `candidateMoments`: up to 12 seconds where the music could mark something. These are where the voice stops for 3 s or
  more, where it returns, a pause of 1 to 3 s before a line, where the pace changes, on-screen text, and the last word.
- `music`: one row per music track on the audio tracks, with its file name and its `covers` on the timeline. Music is a
  track Cardboard made, or one from its music library, marked so when it comes in. A track that still carries its
  library link also has a `description` with genres, moods, tempo and vocals.
- `existingAudio`: every other audio item on the audio tracks, as `sfx`, `voiceover` or `audio`. A track the person
  added has no mark, so it shows here as `audio`, and `missing` lists it as `transcript`. Both are expected for their
  music. Do not transcribe it to clear `missing`: its lyrics would be read as speech.
- `missing`: what could not be read, as `transcript` for a clip with sound and no cached transcript, or `scene_cuts` for
  a long clip whose cuts could not be detected.

Music and sound effects from Cardboard's library or its own models are never read for speech. Narration that Cardboard
spoke with a voice counts as one voice, `voiceover`. With no transcript, narration counts as speech for its whole
length.

The MCP tool is `music_facts`.

## Fit check

`cb music fit check <project>` lays music takes against the saved music map, side by side. With no media named, it
checks the takes `cb generate music` made last: the media that share the newest `takeSet`, lettered in the order they
were made. Name media to check others, lettered in the order named. It measures each take's loudness curve, one level a
second with 1.00 at that take's own loud level, as `cb audio loudness --curve` does, and caches it. Nothing is generated
or charged. A project with no map, no takes, or a named media that is not audio is refused with exit code 1.

`--start` is the timeline second the takes start at, default 0. Give the `--start` the takes were made with, so each
take second lines up with the map.

- One line a take: its name, its length, and two checks. A take covers the map when it runs from `--start` to within
  half a second of the map's end. It plays to the end when it is still heard, above a tenth of its loud level, within 2
  s of the map's end; seconds past the map's end are not heard. `pass` means both hold.
- One row a segment: what the map asks, and each take's average level there with its range, from the seconds whose
  middle falls in the segment. `↑ climbs` or `↓ falls` when a straight line through those levels moves 0.1 or more from
  the first second to the last, else `→ flat`. `jumps at` and `drops at` name the seconds that move 0.15 or more from
  the one before.
- One row a moment, `★` for an essential one: each take's level the second before it, the second it falls in, and the
  second after. A rise or a hit wants a lift, a drop or a pause a dip, of 0.15 or more from the second before. The last
  line counts the moments each take makes.

There is no score. `cb docs soundtrack` says how to pick a take from the rows.

`--json` prints `{ project, musicMap, durationSeconds, start, essentialMoments, takes }`. Each take has `letter`,
`mediaId`, `name`, `durationSeconds`, `covers`, `heardUntil`, `playsToEnd`, `momentsMet`, `essentialMet`, `segments`
(`start`, `end`, `level` as `{ average, low, high }` or `null` where the take does not play, `change`, `steps`) and
`moments` (`time`, `kind`, `essential`, `wants`, `before`, `at`, `after`, `move`, `meets`).

The MCP tool is `music_fit_check`, with the takes in `media` and `start`.
