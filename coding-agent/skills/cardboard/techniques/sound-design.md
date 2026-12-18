# Sound design

Make the video feel authored: music, speech, movement and silence should seem conceived together. The audience should
feel the action and the story, not notice a collection of stock effects. Favour a distinctive, coherent direction over
generic polish. Be decisive, and revisit a choice when the result contradicts its purpose.

The patterns below are creative principles, not laws. Apply them to the footage in hand rather than reproducing an old
edit. No instrument list, volume ratio, BPM, effect count or layer count defines good sound design.

## What to use

- **Choose music in this order:**
  1. Music the person added or named. An audio file already in the project's media counts, even if they did not mention
     it: look in `cb media ls` before you generate.
  2. Music made for this video. Plan it with a music map, generate takes with `cb generate music` and pick one with
     `cb music fit check`.

  <!-- music-library: music-order -->

  Cardboard's music library is off for now. When the person has no music of their own and none can be made, add no music
  and say so in one line.

  <!-- /music-library -->

  When the person asks for new music, generate it even when their track is in the project. `cb docs soundtrack` says how
  to find, choose and fit their track. A reference video's own music is `cb docs audio-reuse`. Use no stock track. When
  a take disappoints, write a better brief: a weak take is no reason for a library track.

- **Effects come from Cardboard's library.** `cb sfx search "<sound>"` ranks effects by name and usage hint;
  `--category typing|camera|impact|ui|transition|misc|ambience` narrows it. Bring one in with
  `cb media add <project> "<link>"`. A sound effect the person gives is used as given. Generate no sound effects,
  ambience or replacement speech.
- **Never magic.** No magic, sparkle, spell, shine, glimmer or decorative chime or clink effects (`ui-glass-chime`
  included), renamed or reshaped or not. No riser into a card or panel entrance in motion graphics: a card appearing is
  not a build. `riser-into-drop` is not a substitute.
- **Keep the real voice.** Words, delivery, breath, pauses and timing stay. When you replace a soundtrack and the
  footage has music under the speech, separate the voice with `cb audio process --workflow remove-music` and build on
  its `no_music` track (`cb docs audio-reuse`). Keep the picture, framing and cuts as they are.
- **What Cardboard can do to a sound:** choose the file and the span of it that plays (`in`, `out`), place it (`start`,
  `end`), set `volume` (0-200) and `playbackSpeed`, fade it with `audioFadeIn` and `audioFadeOut`, and layer it with
  others. There is no EQ, reverb, pan or compressor. When a sound only fits with one of those, choose another sound.
  Never describe a level change as EQ or a fade as reverb.
- **You cannot listen.** Read the transcript, the frames, `cb audio levels`, `cb audio loudness --curve` and
  `cb audio waveform`. A level or a file name is not an audition: tell the person which choices are unheard rather than
  calling them good.

## Read the film before naming the sound

Watch the whole edit and read its speech before choosing anything. Notice scale, intimacy, rhythm, physical behaviour,
camera motion against object motion, colour and light, how shots relate, and what the speaker actually means. Colour and
pace are clues, not mood labels. Read consecutive frames (`cb media grab --fps`, `cb look --range`) before claiming a
contact, a turn or a change in posture: one still proves little. `cb music facts` gives speech, cuts and pace.

Separate what you observe, what you infer, and the feeling you choose to create. A reunion can feel romantic or uneasy,
but neither choice may invent facts. When sound deliberately disagrees with the picture, say so to yourself; do not use
counterpoint to excuse a mismatch.

For each meaningful passage, complete this sentence:

> Because this moment changes from \_\_\_ to \_\_\_, the audience should feel \_\_\_. Let \_\_\_ lead, let \_\_\_
> recede, and carry \_\_\_ into the next moment.

Then choose one sonic direction: musical character, a recurring texture or motif, who leads each passage, the emotional
peak and the ending. If the sentence could describe almost any video of the kind, it is not specific enough.

## The patterns

1. **The turning point matters more than the category.** The kind of video says where to start; the emotional turn
   (uncertainty to clarity, restraint to release, routine to freedom, noise to composure) says what the soundtrack must
   do. If a track cannot make the turn, reject it before compensating with effects. Fails when the edit changes meaning
   and the music keeps saying the same thing, or changes loudly at an unimportant cut.
2. **An identity, not a mood.** "Happy", "cinematic" and "dark" are not briefs. Name the kind of warmth, tension,
   movement and space: poised and precise, fragile but hopeful, grand yet unhurried. A small, recognisable palette reads
   as intentional. Fails when the track would suit any corporate montage, or a strong intro fails the rest.
3. **Continuity creates confidence; contrast gives it meaning.** One evolving phrase can join places, angles and styles.
   Change the soundtrack when the story changes, and carry a thread (motif, rhythm, texture, space or silence) through
   the change. Fails with repeated song openings, music chopped into speech gaps, or one loop ignoring the chapters.
4. **Direct attention by subtraction.** Decide who owns each moment: the words, the score, the action or the space. A
   reveal can arrive through a dip, one exposed contact or quiet. Cinematic means intended scale and contrast, not
   constant intensity. Fails when every cue announces itself and nothing feels like a peak.
5. **Match the gesture, not the noun.** A cue needs a reason: movement, weight, contact, anticipation, continuity,
   emphasis or absence. A visible object does not need its literal sound. Match the audible shape to the part of the
   motion it serves (anticipation, entry, peak, contact, settle). Fails when file names are matched to objects or a
   whoosh lands on every cut.
6. **Repetition needs grammar.** A repeated visual sequence is a phrase. Build a sound family, choose principal and
   supporting events, and vary weight, spacing or density as it develops. A deliberate brand motif may repeat exactly.
   Fails with machine-gun repetition, unrelated effects, or a drone under shots that are standing still.
7. **Anticipation is a promise.** Build only toward something worth it, and let the build describe the arrival: delicate
   discovery, impact, release, interruption. The music may already hold the pickup. Keep the last words and their
   release before a drop. Fails with a riser before every card, a build that peaks after the reveal, or a huge promise
   before an ordinary image.
8. **Small sounds need character, not miniature explosions.** Keep subtle gestures tactile and controlled, with enough
   midrange to read on a phone. Make large moments larger through contrast, body and length, not gain alone. Fails when
   every effect is dull bass, or a tiny UI move sounds heavier than the product.
9. **Sources belong together.** Choose sources whose attack, body, tail, tone and recorded space fit the musical world.
   A trailer sound can be wrong for an intimate scene even when quiet. Inspect the useful sound, not the label: "soft
   wind" may hide a sub swell. Rain is a bed and thunder an event. Fails when every cue sounds sourced from a different
   film.
10. **The voice carries a person.** Read clauses, negations and quotations before assigning intent. A deadpan joke may
    want restraint; a serious turn need not get a sting. An advert's claims stay claims. An empty transcript or broken
    word timing does not prove silence: protect possible speech without burying the music under it. Fails when
    meaningful words are lost or the score contradicts what the person says.
11. **Endings and tails tell the story.** Let a decay cross a cut when it joins scenes; a hard stop can serve a joke or
    a shock. Choose the ending: resolution, suspension, continuing pulse, atmosphere or silence. A trimmed excerpt can
    lose its gesture even when its times are valid. Fails when effects cut off with the picture or the music invents a
    triumph while someone is still speaking.
12. **Treatment changes the relationship, not the choice.** Fades, level and span should help a sound sit, never hide a
    wrong one. A fade over silent padding softens nothing. When music masks a gesture, dip the music there or choose a
    clearer source before raising every effect. Fails when music is buried for effects, or effects for music.

## From observation to treatment

**Understand before assigning sounds.** Keep a compact, timed account of what changes, why it matters, the intended
feeling and who leads. Tell a flashback from real time, camera motion from object motion, a contact from a nearby cut,
source music from score, narration from lyrics. For each major passage write the chain: observed event, narrative
function, desired feeling, audible behaviour. A floating interface locking into place is uncertainty becoming clarity,
poised commitment, a restrained body resolving into one rounded seat while the score opens. That is not permission for a
riser at the card.

**Build alternatives first.** Write two or three musical directions, then commit to the one whose development fits the
whole edit. For an important effect, compare a few genuinely different sources, not five near-identical file names.
Build one difficult passage (its main motion, the real music, any speech and the aftermath) before repeating the
treatment across the video, and fix wrong sources, scale and masking there.

**Decide each cue.** For each cue or cue family keep one line: the visual anchor and how sure you are, its role, the
source and its span, where its attack is in the file, level and fades, and where its tail goes. A family can share
settings, with exceptions where scale changes. When one source cannot carry a gesture, compose two or three: travel,
contact, aftermath, each doing something the others do not. Do not stack full trailer hits to enrich a tiny action.

**When the person reports a failure:** a misunderstood passage means rewriting its chain before changing sounds; a wrong
effect means another source, material, scale or envelope, not defending the file name; poor integration means clearer
roles, aligned attacks and fewer competing bodies and tails.

## A score that develops to its end

Brief the music from the video's own map, not a kind of video plus "cinematic": length, instrumental under speech (the
default), identity, motif, register, rhythm, section changes, room for the voice, the main arrival and the ending. The
music map sets sections and moments (`cb docs soundtrack`); do not promise sample-accurate timing from a prompt.

**The last third is composed, not leftover time.** Plan its job before generating: development, a stripped-back return,
a changed perspective, a final gesture, suspension or continuing momentum. A motif may return, changed in phrase,
harmony, instruments, register or role. Say what develops as well as what to avoid: "carry the harmonic identity forward
with a new answering phrase and a lighter lead in the last section; no looping the opening to fill time, no fade over an
unchanged melody". Do not crowd the prompt until it loses coherence.

Review the whole take, then compare its last third with its opening and middle using the fit check and the loudness
curve: does it advance or resolve, and fit the last image and words? When the ending fails, ask for a revised take with
a clearer ending brief. Do not loop a passage, bury the problem under effects, cut a phrase or fade the failure away.
Stop regenerating once the take meets the brief.

## Motion

Useful distinctions, not presets or cue counts.

| Visual behaviour                             | Direction                                                                                 | Exception                                                             |
| -------------------------------------------- | ----------------------------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Card, panel, pill or row enters and settles  | A restrained travel body into a small rounded lock; follow the easing; stop when it rests | No riser into a card. A musical accent or silence may already land it |
| Typing, counting, toggling, confirming       | Give the activity rhythm: typing bursts, grouped counts, readable confirmations           | Do not sound every digit or key                                       |
| Orbit, carousel, card flip                   | One continuous curved gesture; accent the meaningful facing or selection                  | No tick on every turn                                                 |
| Zoom, pullback, tunnel, stack collapse       | Let scale and contraction shape the body; decide whether the end feels open or heavy      | A small collapse is not a bass drop                                   |
| Assembly, merging, grids, layers seating     | Scattered parts become one phrase; pick principal contacts and an earned final lock       | No hit per particle                                                   |
| Streams, conveyors, drifting fields          | Flow has a changing body; detail rides inside it                                          | No constant drone through still intervals                             |
| Draw, mask, wipe, progress fill              | Trace the gesture; give completion a precise, restrained identity                         | Glow does not mean sparkle                                            |
| Morph, liquid, fold, material change         | Keep one identity through the change; let texture evolve                                  | A transformation can stay quiet                                       |
| Pulse, waveform, equaliser, ripples          | A coherent repetition with controlled emphasis                                            | A drawn waveform is not a beat grid                                   |
| Flash, scramble, glitch resolving into focus | Brief controlled texture, then a readable resolution                                      | A success state should not sound like a malfunction                   |
| Real approach, pass, handling or contact     | Keep cause, material, distance and aftermath; continuous action sounds continuous on cuts | Camera motion alone is not a moving source                            |
| Handoff from one shot or element to the next | Carry the energy through, with one principal peak and a coherent tail                     | Do not restart both sides' slow starts and ends                       |

**Typing.** Tell character-by-character typing from a word popping in, a counter, a cursor blink and a scramble. Use a
keyboard sound (`cb sfx search "keyboard" --category typing`); never footsteps, shoe taps or impacts in its place. If
none fits, leave typing silent or let the music carry it. Map each burst's start, pauses and last stroke; sparse
keystrokes follow the characters, dense typing becomes a grouped burst bounded by the animation. Line up the audible
attack, not the clip's start: find where the sound begins in the file and set `in` or `start` from it. Check the first
burst, every pause and the last stroke in consecutive frames, and drop a cue that drifts rather than keeping it because
it was placed.

**Specific cases.** An axis flip gets a rotation body, not an accent each quarter turn. A small card rising while a
larger one takes over gets one arrival, the larger. Status rows let their stagger give the rhythm: one lead
confirmation, quieter seats. A carousel's scrolling and its selection are different moments. Particles forming an object
sound the gathering, not the dots. A loop of drifting rings keeps continuity across its seam.

## The kind of video

A category is where to start looking, not the answer. Read the one that fits; a second only when the video mixes two.

- **Launch / motion graphics: precision that develops.** A distinctive identity that starts poised and becomes
  purposeful; quiet intention, structure, momentum, clarity. Repeated cards can form a rhythmic phrase and a hero reveal
  can take the foreground. No action-trailer density, routine corporate positivity, drops without a visual payoff,
  magic, or risers into cards. Whooshes support travel only: a fade or a still reveal usually needs none. Do not paste
  one recognisable whoosh at the same level across unrelated moves; group a flurry, lead with the principal motion and
  let the rest recede. Keep a pre-roll and a tail on each whoosh, fade both ends over audible sound, and put its peak on
  the moment of greatest motion, not the nearest beat.
- **Cinematic wedding: intimacy earns the lift.** Space, closeness, shared joy. Let personal speech feel close and let
  the music open at the emotional turn. Tender needs no piano, joy no constant percussion, cinematic no epic impacts.
  Fond wishes are not vows. When the music already carries the celebration, fewer effects is the fuller design.
- **Travel montage: a journey, not a landscape playlist.** Discovery, presence, movement, or exertion, arrival, breath.
  A motif can join places while the setting's sound changes locally. A still view can peak through space or harmony
  rather than a hit. Water on screen does not need a wave; scenic cuts do not need whooshes.
- **Talking head: meaning leads the arrangement.** Set-up, emphasis, response, not "speech, duck, fill every gap". Keep
  jokes and pauses; a serious turn may want the score to recede. An exposed voice can be the whole choice.
- **Product commercial: make the benefit felt.** Ordinary constraint, contact or discovery, changed experience. Hear
  material, precision and handling at the scale shown. A macro shot does not need a massive sound. No faked contacts,
  magic or generic triumphant reveal.
- **UGC / beauty: natural persuasion, sparse support.** Personal concern, discovery, tactile experience. A modest bed
  and a few soft handling accents are often enough; a hand lifting a jar wants a little air, not a trailer whoosh. Read
  the words: not every video is sunny. Keep it simpler than a talking head.
- **Lifestyle vlog: chapters with a shared personality.** Observation, participation, reflection. One personal sonic
  character that steps forward, sits behind speech or disappears. A preview can reset into a quiet morning; a flashback
  can brighten without a new effect on every insert. Captions are not narration.
- **Podcast / interview: give the thought room.** Proposition, pause, changed understanding. Music deepens attention
  without making a neutral statement sensational. A reaction shot needs no sound of its own; an unfinished thought stays
  open.
- **Action / VFX: force with consequence.** Preparation, release, aftermath. Vary contacts, movement, pressure and
  silence rather than thuds alone. A quiet human moment after action needs less density, not another loud texture. Keep
  charge, contact and tail as separate jobs.
- **Event / sports teaser: stakes before spectacle.** Pressure, effort, composure, not necessarily victory. Decide
  whether music, engines, contacts or commentary lead each passage. A held breath can answer a noisy build. No constant
  hype just because a crowd is there.

## Effects: room, then native fades

- **Do not trim to the exact moment.** Keep some of the source before the event so it can rise in, and some after so it
  decays, even across a cut. A quick UI move wants a short lead and a brief settle; a slow full-frame pass wants more.
- **Fade both ends on the clip.** Set `audioFadeIn` and `audioFadeOut` on the effect's `<audio>`, fitted to the motion,
  over audible sound rather than silent padding. A contact or lock keeps its attack.
- **Keep each cue an honest clip:** one `<audio>` covering its pre-roll, the event and its tail, where the sound
  happens. Do not bake trims and fades into a full-length file that starts at 0.
- **Level for scale.** Start from the effect's recommended volume and raise it only until the gesture reads. Do not
  normalise every cue to one level or reuse another project's numbers. A cue that only impresses solo has not earned its
  place.

## Starting palette

Candidates to try, not choices. None has been auditioned; inspect the lead-in, attack, secondary events and tail before
setting `in` and `out`. Duration and peak are of the whole file, not a placement.

| Effect                      | Try when                                                | Reject or reshape when                                     | Duration / peak   |
| --------------------------- | ------------------------------------------------------- | ---------------------------------------------------------- | ----------------- |
| `hand-whip-movement`        | A small hand-led movement; tactile rather than designed | Its whip exaggerates the gesture; it needs headroom        | 2.02 s / 0.39 s   |
| `page-turn`                 | A page or card material change, a light fold            | Paper implies a material the design does not suggest       | 1.00 s / 0.38 s   |
| `whoosh-short-pass`         | A short, motivated pass                                 | Used as cut punctuation; several peaks, pick the right one | 2.03 s / 0.69 s   |
| `whoosh-long-body`          | A longer movement or handoff                            | Its energy comes late: aligned at its start, it feels late | 2.71 s / 1.42 s   |
| `shutter-old-camera`        | A real photo or editorial camera moment                 | Used as a generic UI click                                 | 0.31 s / 0.14 s   |
| `low-impact-wooden-reverb`  | A wooden settle or grounded punctuation                 | Its long bass decay swamps a tiny UI lock                  | 5.55 s / 0.54 s   |
| `hit-soft`                  | A restrained hit where weight is needed                 | A soft UGC gesture: it has read as too punchy and low      | 1.07 s / 0.51 s   |
| `birds-outdoor-bed`         | Outdoor presence across shots                           | The calls or its file-edge ending draw attention           | 14.45 s / 12.37 s |
| `water-pond-bed`            | Quiet water continuity where the setting has water      | Water on screen alone; its tail runs to the file's end     | 11.21 s / 10.76 s |
| `low-impact-flute-wind`     | A tonal low texture when harmony and scale fit          | Natural wind is wanted; its pitch may clash with the music | 4.70 s / 0.81 s   |
| `low-impact-wind-gust-long` | A stylised large wind gesture                           | A delicate scene, or field ambience                        | 14.00 s / 1.32 s  |

`riser-icy-bright` is not a safe default: reject it where icy brightness contradicts the palette. The shortlist never
limits the rest of the library, and acceptance for one cue does not approve a sound for another.

## When the usual pattern bends

- **No score:** exposed speech or quiet can be the complete answer, for an artistic reason, not because a search failed.
- **Beatless music:** follow phrase, motion and energy; do not pretend there is a grid.
- **Lyrics:** keep their role; do not turn figurative lines into literal effects.
- **Every-beat impacts:** sometimes right for an action or sports montage, varied and short. Never for weddings or UI.
- **Hard stops:** a joke, interruption or shock may want abruptness; keep every required word.
- **Open endings:** a clip that ends mid-story can stay open rather than gain a climax.
- **Overlaps:** two layers crossing can cancel or surge; read the levels of the sum, not of each.
- **Small speakers:** definition matters more than bass. An effect that needs a subwoofer needs a readable body.
- **A reference that differs:** an original soundtrack is one valid reading, not the answer. The person's feedback
  outranks any measurement.

## Check before calling it done

| What must be true                       | Check                                                                                      | If it fails                                        |
| --------------------------------------- | ------------------------------------------------------------------------------------------ | -------------------------------------------------- |
| Each cue is the intended sound          | Its media id and its span, not the file name                                               | Choose again                                       |
| Each cue holds a whole gesture          | `in`, `out`, attack, body and tail against the clip's length                               | Retrim or use a shorter complete sound             |
| The attack lands on the event           | Consecutive frames around it, and where the attack sits in the file                        | Move it once and check again                       |
| The lead of each passage is clear       | `cb audio levels` and the loudness curve where cues and music overlap                      | Dip the competitor or choose a clearer sound       |
| The voice is intact                     | The transcript against the original words; no music left under it after a swap             | Fix the separation or the arrangement; never words |
| Fades act on sound                      | Fade lengths against where the sound starts and ends                                       | Move the fade onto audible sound                   |
| Only the chosen plan is on the timeline | Duplicate items, stray takes, overlapping copies                                           | Remove them                                        |
| The export is whole                     | `cb verify`; `cb audio loudness` on the export: no clipping, true peak at or under -1 dBTP | Fix the source or overlap, not the master          |

Then answer, for the whole film: does the music understand the story and its turns; is there one personality and a clear
lead at each moment; do small and large gestures keep their proportions; can the effects be heard while speech and music
breathe; do tails and phrases join the shots; do the quiet moments and the ending serve the story. Repair the cause:
wrong direction means choosing again, a wrong gesture means another source or timing, a buried cue means the
arrangement, clutter means subtraction. Do not add layers or gain by reflex.

**Reading feedback.** "The music is wrong": change its character or trajectory, do not defend it with tempo or tags.
"Too literal": fewer object-by-object cues, more continuous motion and space. "I can't hear the effects": find the focal
events and what masks them, rather than raising everything. "It's late": go back to the frame and the attack. "Too
busy": group repeats and keep one lead. "It cuts off": restore the gesture or an overlapping decay.

## Order of work

1. Confirm the brief: the music, the effects library, what must not change, and the deliverable. The music follows the
   order above. When the person asks for new music, it is made here even when their track is in the project.
2. Read the whole film, its speech and its motion. Keep the voice; separate it when the soundtrack is replaced.
3. Map meaning and emotional turns, choose the direction and who leads each passage, and mark the cues and the
   deliberate silences.
4. Apply the kind of video, the motion table and the exceptions above.
5. Unless the person asked for new music, use their own track, placed against the map: one they gave or named, or an
   audio file already in the project. Otherwise write the music map and brief, generate, and judge the whole take, its
   last third included.
6. Choose effects by role, character and useful span; build one difficult passage first.
7. Place every cue on its audible attack, with handles, fades and levels in context.
8. Apply, read the timeline back, and check with the table above.
9. Tell the person the direction you chose, what leads where, and what you could not hear.

Keep one short record in `.context/SOUND.md`: the brief, the chosen and rejected directions, the cue decisions and what
is unresolved. After losing context, reload this guide and that record rather than trusting a finished-looking timeline.
