# cb audio — hear a project's media

```
cb audio transcribe <project> <media> [--format text|words|json|srt|vtt] [--language xx] [--force] [--timeline]
cb audio search <project> "<phrase>"
cb audio captions <project> [--words <n>] [--preset <id>] [--language xx] [--name <track>] [--apply]
cb audio waveform <project> <media> [--width <px>] [--height <px>] [--out <file>]
cb audio levels <project> <media> [--points <n>]
cb audio silence <project> <media|path> [--threshold <dB>] [--min <seconds>]
cb audio loudness <project> <media|path> [--curve] [--speech]
cb audio process <project> <media> --workflow voice-cleanup|remove-music|split-vocals [--deecho] [--from <seconds>] [--to <seconds>]
```

Every command reads the audio stream of any media, video or not. `<media>` is an id or a file name, as in
`cb media probe`.

## Voice cleanup and stem splitting

For recipe/reference music, choosing the correct output, fitting a bed to a longer edit, and retaining captions, follow
`cb docs audio-reuse`.

`process` accepts project audio or video media. The CLI uses its bundled FFmpeg to extract the selected soundtrack
locally and convert it to stereo 44.1kHz PCM WAV before uploading; no manual extraction or conversion is needed. Input
support follows the bundled FFmpeg's demuxers and audio decoders, rather than the browser's video playback support.
Video without an audio stream is rejected before contacting the hosted service. Only the extracted audio is uploaded and
billed, and the original video stays unchanged. `voice-cleanup` removes environmental noise from speech; `remove-music`
removes background music behind dialogue; `split-vocals` separates singing vocals and instrumental accompaniment.
`--deecho` requests vocal echo/reverb reduction. Source ranges may be at most ten minutes. Without a range it processes
the full source, provided it fits that limit.

Both returned WAV tracks are imported as new project audio assets. The command prints their media IDs and the actual
usage-credit charge; it does not place them or overwrite the original. Place the desired track in `timeline.tsx`, muting
the original clip's audio when it would otherwise play twice. Running the command again starts another paid run. Use
`--json` for the run ID, duration, credits, and track identities. MCP exposes the same operation as `process_audio`.

Select by output label: `remove-music` returns `music` (the bed) and `no_music` (speech); `split-vocals` returns
`vocals` and `no_vocals` (instrumental); `voice-cleanup` returns `voice` and `no_voice` (removed noise). Processing an
excerpt resets its source time to zero. These are paired separations, not individual instrument stems or arbitrary SFX
isolation.

The initial rate is one usage credit per source minute, in 0.01-minute steps (minimum 0.01 credits). Both tracks are
included in one charge. This uses usage credits, not generative credits. Server configuration and the active credit rate
determine availability and pricing; exit 4 means insufficient credits.

## Transcripts

`transcribe` returns the whole transcript with per-word timings in seconds, through the same transcription the editor
uses. Only the audio stream is sent, so a video costs the same as its soundtrack. The result is cached in the bundle for
every later call and for the editor's captions; `--force` transcribes again.

Formats: `text` (paragraphs, default), `words` (`[mm:ss.mmm] word` lines for exact cut points), `srt`, `vtt`, `json`
(segments with word timings). `--language` is a BCP-47 code; without it the language is detected and shown in the
`TRANSCRIPT` column of `cb media ls` (`✓ en`, `pending`, `-`).

`--timeline` maps every word through the clips that play this media (`start`, `in`, `out`, `playbackSpeed`), so times
are timeline seconds and words outside any clip are dropped. Use it to find where a sentence lands in the edit; use the
default for where it sits in the source before you write `in`/`out`.

`search` matches a phrase, ignoring case and punctuation, across every media that already has a transcript, and prints
both source times per file and timeline times per clip. It never transcribes; run `transcribe` first.

## Captions

`captions` builds a `<track kind="caption">` for the current timeline from the transcripts of every audible clip,
transcribing the ones not cached yet. It prints the JSX to paste into `timeline.tsx`; `--apply` adds the track to the
timeline instead, above the footage. The first `<track>` draws on top, so a caption track pasted after the footage draws
under it and does not show. `--words` sets words per caption (default 5), `--preset` picks one of the editor's caption
styles, `--name` the track name (default `Captions`). Each item carries `captionText` and `captionWordTimings`, so the
editor can restyle or retime them afterwards.

## Levels

- `waveform` draws the audio as an image.
- `levels` prints peak and RMS (0-1) sampled at `--points` positions across the track (default 200), for finding beats
  or the loudest moment; `--json` gives `{ duration, step, peaks[], rms[] }`.
- `silence` lists stretches below `--threshold` dB (default -30) lasting at least `--min` seconds (default 0.5); an
  empty list means no such stretch. Good for trimming dead air before you cut.
- `loudness` measures integrated loudness (LUFS), loudness range, true peak, and mean/max volume, for matching levels
  between clips or checking a mix against a delivery target (-14 LUFS for most platforms).
  - `--curve` adds the loudness of each second, 1.00 at the track's loud level (its 95th percentile second). The rows
    print ten seconds each, led by the second they start at. A silent file has no curve.
  - `--speech` adds the loudness of the spoken seconds alone: the seconds the cached transcript has words in, with
    pauses shorter than 0.7 s joined. It needs a transcript, so run `transcribe` first. It counts a mono source on both
    channels, as it plays, so a mono file reads about 3 LU higher here than in `integrated`.
  - `silent` means nothing passed ebur128's -70 LUFS gate. With `--json`, the `curve` key (`{ levels, integratedLufs }`)
    and the `speech` key (`{ lufs, seconds }`) appear only when asked for, and `null` means silent.

`silence` and `loudness` also accept a path to a file that is not in the project, except `loudness --speech`. Their
results are cached per media, so a second run reads them back, while a path is measured each time. Media without audio
refuses all of these. Shot detection for video is `cb media scenes`.

## Online and offline

`process`, `transcribe`, and `captions` for any media without a cached transcript go online and bill credits; exit 4
means the account has insufficient capacity. The rest run offline.
