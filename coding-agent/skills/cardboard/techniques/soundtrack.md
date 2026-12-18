# Plan a soundtrack

A soundtrack starts with a music map: what the video needs from its music, part by part. Music made for the video and
the mix read the map, so write it once the picture is cut and save it in the project with `cb music map`. After a recut,
write it again.

## Read the edit

Start from `cb music facts <project>`. It reads cached transcripts only, so run `cb audio transcribe <project> <media>`
first on each clip with speech. Its `missing` list names what it could not read.

- `duration` is the end of the picture. That is the map's `durationSeconds`.
- Take segment boundaries from where speech starts and stops in `speech.regions`, from `musicLedWindows`, and from
  `cuts`. A music-led window is 3 s or more where nobody speaks, so the music can lead there.
- `pace` shows where the cutting speeds up or slows down. A faster window takes more energy.
- `speech.mainSpeaker` is where the voice the music stays under speaks. `otherVoices` are short bites by other people.
- Take moments from `candidateMoments`: where the voice stops or returns, a pause before a line, a change of pace,
  on-screen text, and the last word.
- `music` and `existingAudio` show what already plays on the timeline.

Then look at the picture to see where the shots hold still:
`cb look <project> --range <from>,<to> --every <s> --sheet sheet.jpg`, with `--every` a twelfth of the range for 12
frames. When people speak, one sheet over the whole picture is enough. When nobody speaks, or the cuts run faster than
20 a minute, one sheet misses captions and held shots. Make two sheets of 12 frames then, one over each half of the
picture.

## The whole video

- `durationSeconds`: the end of the picture.
- `speech`: `none`, `some` or `throughout`.
- `ending`: `hit` for a final accent on the last frame, `ring_out` for a last note left to ring, `fade` for a fade-out.
- `standOut`, on every map: `subtle` unless the intent says the music leads, as under a talking head. `clear` where
  nobody speaks for long stretches. `strong` where the music is the star, as in a hype reel.
- `arc`, on every map: `flat` when one voice leads and the user asked for nothing else. `gentle` or `full` when nobody
  speaks, or when the user asks for movement or a hook.

## Segments

- About five, on whole seconds. The first starts at 0, each next one starts where the one before ends, and the last ends
  at `durationSeconds`. A map that breaks this is refused.
- Put boundaries on cuts, where speech starts or stops, and where the shots hold still. A held stretch is a segment of
  its own with less energy than its neighbours, also where the music leads.
- A `none` segment lasts at least 3 seconds. A shorter silence joins the segment beside it.
- Give each its `lead` (`voice`, `music` or `none`), its `energy` (`low`, `medium`, `high`), a `direction` (`building`,
  `falling`) when the energy moves inside it, and the `feeling` of its part in one or two feeling words, never the
  picture.
- Mark a turn the music has to make with a change of energy or a moment, not a new feeling alone.

## Moments

- Two or three, at most ten: `rise`, `drop`, `hit` (one accent) or `pause`.
- Put the rise where the thing the video builds to first shows: its name, its product or its result.
- Where the music leads, give each drop and hit a `madeBy`: `mix` when a level move is enough, `music` when the music
  itself has to change at a turn in the story.
- `essential` only on a moment the music itself has to make. Never on a rise where the last line ends, a title card, an
  end card or a logo.

## Save and check

A 60 second founder video: music leads into a reveal at 34 with a result card at 39, the founder speaks around it, and
music carries the end card.

```json
{
  "durationSeconds": 60,
  "speech": "some",
  "ending": "ring_out",
  "standOut": "subtle",
  "arc": "flat",
  "segments": [
    { "start": 0, "end": 6, "lead": "music", "energy": "medium", "feeling": "curious" },
    { "start": 6, "end": 34, "lead": "voice", "energy": "low", "feeling": "curious" },
    { "start": 34, "end": 44, "lead": "music", "energy": "high", "direction": "building", "feeling": "uplifted" },
    { "start": 44, "end": 54, "lead": "voice", "energy": "medium", "direction": "falling", "feeling": "confident" },
    { "start": 54, "end": 60, "lead": "music", "energy": "medium", "feeling": "confident" }
  ],
  "moments": [
    { "time": 34, "kind": "rise", "essential": true },
    { "time": 39, "kind": "hit", "madeBy": "mix" },
    { "time": 44, "kind": "drop" }
  ]
}
```

`cb music map <project> --set map.json` saves it and prints it back with its problems; `save_music_map` takes the same
object. `cb music map <project> --check` exits 1 while a problem stands:

- The map covers more or less than the picture: set `durationSeconds` to the end it names and end the last segment
  there.
- Moments past the map's end: move them inside it or drop them.

## Use the person's music first

Choose music in this order:

1. Music the person added or named. An audio file already in the project's media counts, even if they did not mention
   it.
2. Music generated for this video, as in the next section.

<!-- music-library: music-order -->

Cardboard's music library is off for now. When the person has no music of their own and none can be made, add no music
and say so in one line.

<!-- /music-library -->

When the person asks for new music, generate it even when their track is in the project. Their file stays in media.

**Find it.** Their music is an `audio` row in `cb media ls` that is not Cardboard's music, narration, a sound effect or
a `cb audio process` output. The row does not say who made the file, so rule those out this way:

- Go by what the person said first.
- Read the file name. `cb` names a music take `<Mood>, take <n> · <tag>`, generated narration `voiceover-<id>.mp3`, a
  generated sound effect `sfx-<id>`, and a `cb audio process` output `<source>-<label>.wav`, such as
  `interview-no_music.wav`.
- For a track on the timeline, read `cb music facts`. It lists Cardboard's music under `music`, and the person's music
  under `existingAudio` as `audio`.

If that does not tell music from a voice recording, transcribe the file: dense speech is narration, no words is music,
and sparse sung words are music with vocals. If it is still unclear, ask once.

Do not transcribe a track you already know is music. `cb music facts` would read its lyrics as speech.

**Choose one.** When the person added several tracks and named none, use the one already on the timeline. If none is on
it, lay them against the map with `cb music fit check <project> <a> <b>`, which is free, and pick in the order of the
next section. Say which track you used, and that another can be swapped in.

**Fit it.**

- Too short: repeat a section at beat boundaries with crossfades, and trim the end, as `cb docs audio-reuse` says. Do
  not generate music to fill the gap unless the person asks.
- Too long: choose the span with `in` and `out` from the track's loudness curve (see "Read the levels"). Take the
  stretch that builds where the map rises. End it on a fade.
- Vocals under speech: keep the song out from under the voice, or offer `split-vocals` (`cb docs audio-reuse`). It
  spends usage credits.

Footage with music in its own sound is not added music. Leave it, and add no music over it. When the person asks to
replace it, separate the voice first (`cb docs audio-reuse`). You cannot hear music inside footage, so go by the
person's words and the transcript.

The person is responsible for what they have the right to use.

## Pick a take

`cb generate music <project> "<style>"` makes a few takes from the saved map into project media.
`cb music fit check <project>` lays them side by side against the map. Pick in this order:

1. A take that passes before one that fails: it covers the map and plays to its end.
2. The take that follows the map: louder in its high segments than its low ones, climbing where a segment builds and
   falling where it falls.
3. The take that makes more of the moments, essential ones first.
4. Still even: the first take.

Place the pick on the `Music` track as an `<audio>` from the `--start` it was made with. To change the pick, set that
item's `src` to the other take's media: no new take is made. Once the mix has set the music's levels, a changed pick
needs the mix run again.

## Read the levels

- `cb audio loudness <project> <media> --speech` gives the main voice's loudness in LUFS over the seconds it speaks,
  with the pauses left out. Run it on the clip the main speaker talks in, after `cb audio transcribe`. The mix sets the
  music under the voice from this number. `silent` means nothing in those seconds was loud enough to measure.
- `cb audio loudness <project> <media> --curve` gives a music track's loudness for each second, 1.00 at its loud level.
  Where the levels climb, the track builds. Where they fall, it drops. The mix reads the curve to tell which of the
  map's moments the track already makes.
