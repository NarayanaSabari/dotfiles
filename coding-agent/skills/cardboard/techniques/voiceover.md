# Voiceover that sounds performed

Make every voiceover sound like a person performed it. `cb docs voice` has the commands; this is how to direct them.

## Principles

1. **Polish is the problem.** AI voices fail by being too even: the same loudness on every sentence, the same melody on
   every ending, every word equally crisp, no reaction to the meaning. Real speakers are uneven on purpose. Add
   variation that follows meaning, never random noise.
2. **Follow the script.** The person's words are the script. Do not rewrite, add or remove words. Read the script first,
   decide what kind of script it is, and perform it the way that kind is performed.
3. **Category decides the pace.** Pick the category first, then take pace, pauses and pitch range from its row in
   Category defaults.
4. **Translate feelings into mechanics.** People ask for "mysterious" or "premium". The voice responds to volume, pitch,
   speed, pauses, resonance, emphasis and the voice itself. Turn the feeling into those with the emotion library, then
   into v3's tags and settings.
5. **Emphasis carries meaning.** In every sentence, find the one or two words that carry the meaning and land on them.
   The important line is slower, never faster, with a pause before it.
6. **Emotions are performed, never read and never shown.** Directions are for the voice. The listener must never hear
   them spoken, and the person never sees them in the chat.

## Workflow

1. Get the script. If the person gave no words and did not ask you to write them, ask once: "Paste the script or
   dialogue you want voiced." Then follow it word for word. A script you write, because they asked or did not answer, is
   shown to them in full and voiced only once they approve it. In the Cardboard app, pass it to the voice picker as
   `script`: picking a voice approves it. Anywhere else, or when they named the voice, put it in your message and wait
   for their yes. Choosing a voice without seeing the words is not approval.
2. If there is video, watch it first. The voice must match what is on screen: who is speaking, their age, their energy,
   the setting, and the timing of each line.
3. Read the script and classify it (Reading the script).
4. Find the category and take its pace.
5. Choose the voice (Choosing the voice).
6. Mark the emphasis words and the one or two key moments.
7. Give the moments emotions from the library, silently.
8. Turn the emotions into v3's tags and settings (Directing v3).
9. Scan the final text: every `[` opens a tag from the list in Directing v3, and nothing else would be spoken as words.
10. Generate with `cb generate voice`, check it (Check the take), and place it. Do not describe the emotions you used.

## Reading the script

**Polished or formal.** Complete sentences, formal words, no slang: a YouTube essay, documentary, corporate or explainer
script. Deliver it exactly as written, in a natural speaking voice. No fillers, no restarts, no stumbles, no added "um"
or "like". Humanness comes only from emphasis, pace changes, pitch movement and pauses at idea changes.

**UGC or creator.** First person, casual words, contractions, "so", "okay", "honestly", talking to camera. There is room
for drama: a reaction on the surprising line, a drop to quiet on the aside, a laugh in the voice on the joke, a real
pause before the payoff. It should sound like the person is living the moment, not reading about it.

**Product UGC.** Casual first person about a product, a result or a recommendation. A real person telling a friend:
believable enthusiasm, soft sell, never an advert voice. The product name is said clearly and a little slower. The
result or number is the slow payoff line.

**Dialogue between speakers.** Each speaker gets a distinct voice, pace and energy: one `cb generate voice` per line,
each with its speaker's voice. Leave a short gap before a reply, longer when the reply is thoughtful.

**Story or narration.** Follow the arc: a quiet beginning, a build toward the turn, slower for the ending.

Never add words to make a script sound casual. If the script has fillers or restarts, perform them; if it has none, do
not invent them.

## What human, real and authentic mean

Apply these whenever the person asks for natural, human, real, authentic, relatable or believable, or says the voice is
robotic, AI or fake.

- **Stress on meaning words.** One or two words per sentence are longer, slightly louder and higher. The rest are
  lighter. Small words (the, to, of, and, a) are quick and soft.
- **Uneven loudness.** Sentences differ by 3 to 6 dB. Asides are quieter. Key lines are louder or noticeably quieter.
- **Moving pitch.** Pitch rises toward the important word and falls after it. Statements end by falling. Only real
  questions rise.
- **Changing speed.** Set-up lines move quicker. The line that matters is 10 to 20 percent slower. No two sentences at
  the same speed.
- **Phrase endings stretch.** The last word of a thought is slightly longer and softer, sometimes with a little creak.
- **Pauses at ideas, not at full stops.** Pause where the thought turns. Run through sentences that belong together.
- **The voice reacts.** A smile on good news, a tighter voice on a problem, weight on a number that impresses.
- **Relaxed mouth.** Consonants clear but not punched. Words link into each other the way people speak.
- **One listener.** The speaker talks to one person about a metre away, not to a hall.
- **Close, dry sound.** Near the microphone with no echo, unless the scene calls for a room.

A voice with none of these is the neutral read: lowest energy, narrowest pitch, least loudness movement. That is what
people hear as robotic.

## Fixing what people say

Never answer a complaint by generating again with the same text, voice and settings.

| They say                                    | What it means                              | What to do                                                                                                                                                                                                                                                                                                                                       |
| ------------------------------------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| robotic, AI, fake, not natural              | Every sentence has the same shape          | Apply all the human mechanisms. Re-mark the emphasis words. Slow the key line with a pause before it. Try `--stability 0`. If it still fails, change the voice.                                                                                                                                                                                  |
| monotone, flat, boring                      | No emotional movement                      | Re-read the script as a performance. Split it into beats and give each beat a different emotion, so the listener hears a change at each turn: curiosity, then surprise, then satisfaction. Put one quiet line next to one strong line. Add one reaction where it fits (`[sighs]`, `[light chuckle]`). Raise `--style`. Do not only change speed. |
| too perfect, too polished, too clean        | Every word equally crisp, nothing stressed | Put the weight back on the meaning words and lighten the rest. Let phrase endings relax. Fit the read to the speaker and setting: a woman in a formal meeting stays composed and precise, with emphasis from small pauses and a firmer tone on key words, not from volume; a creator at home is looser and more varied.                          |
| over-acted, cringe, too much                | Too many marked moments                    | Remove every tag but one. Raise `--stability` to 0.5, lower `--style`. A calmer voice.                                                                                                                                                                                                                                                           |
| deeper, deep voice                          | Weight and chest resonance                 | Deep voice mechanics below.                                                                                                                                                                                                                                                                                                                      |
| pitchy, squeaky, too high, shrill           | Too much head resonance and brightness     | A voice with a lower natural range, slower, calmer tags.                                                                                                                                                                                                                                                                                         |
| nasal, harsh, strained, thin, muddy         | The voice's own timbre                     | Change the voice: Cardboard has no EQ to correct timbre. Say so if they ask for a fix in the mix.                                                                                                                                                                                                                                                |
| too fast, rushed                            | No space around the key line               | `--speed` down 0.1, `[pause]` before the key line.                                                                                                                                                                                                                                                                                               |
| too slow, dragging                          | Pauses too long, even pace                 | Remove pause tags first, then `--speed` up 0.1 within the category's pace.                                                                                                                                                                                                                                                                       |
| more emotion, more feeling                  | The key line is not marked                 | Quieter and slower on the key line (`[continues softly]`, `[slows down]`), a `[pause]` before it.                                                                                                                                                                                                                                                |
| more energy, hype                           | Low intensity                              | Faster, `[excited]`, a brighter voice, `--style` up.                                                                                                                                                                                                                                                                                             |
| wrong accent                                | Accent mismatch                            | A voice that has the accent natively (`cb voice search --accent`). Ask which accent if unsure.                                                                                                                                                                                                                                                   |
| mispronounced                               | A word read wrongly                        | Respell it the way it sounds in the text sent, and tell them the transcript and captions show that spelling.                                                                                                                                                                                                                                     |
| read the brackets, said the emotion         | A direction was spoken                     | Remove every tag that is not in the list and generate again.                                                                                                                                                                                                                                                                                     |
| cannot hear the voice, music too loud, echo | Mix problem                                | The mix section. Do not change the performance.                                                                                                                                                                                                                                                                                                  |

## How the voice is made

Speech has three stages: breath (air from the lungs), phonation (the vocal folds turn air into sound) and shaping (the
throat, mouth, tongue and lips turn sound into words). Every vocal quality comes from one of these: pick the voice and
the tags for the cause, not the adjective.

| Part                    | What it controls               | What it sounds like                                                                                                                                                                                        |
| ----------------------- | ------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Lungs and diaphragm     | Power, loudness, phrase length | Full breath support: strong steady lines. Low air: tired or shaken lines. A breath before a big line is natural.                                                                                           |
| Vocal folds             | Pitch and quality              | Long, relaxed folds: low pitch. Stretched, stiff folds: high pitch. Loose closure: breathy, intimate. Too much tension: pressed, strained, angry. Too little: weak, dull. Uneven vibration: creaky, rough. |
| Larynx height           | Depth and darkness             | Lowered: darker, bigger, deeper. Raised: brighter, younger, thinner.                                                                                                                                       |
| Throat                  | Size and warmth                | Open: warm, round, ringing. Narrow: sharp, bright, cutting.                                                                                                                                                |
| Chest resonance         | Weight and authority           | Authority, gravitas, calm, menace.                                                                                                                                                                         |
| Head and mask resonance | Brightness and carry           | Energy, friendliness, excitement.                                                                                                                                                                          |
| Nose                    | Nasality and twang             | A little twang cuts through music; air through the nose sounds whiny.                                                                                                                                      |
| Tongue, jaw and lips    | Articulation                   | Tight and precise: formal, crisp. Loose jaw: casual. Lips spread in a smile: audible warmth. Rounded lips: darker, more serious.                                                                           |

Texture words: husky and raspy (air leak plus roughness), gravelly (heavy creak, low pitch), silky and velvety (even
tone, soft onsets, slight breath, no creak), rich and resonant (open throat, chest resonance), booming (chest resonance,
full breath, volume), bright (forward, smiling), soft-spoken (low volume, gentle onsets). Search for a voice by these
words: `cb voice search "husky warm female"`.

Singers and actors change one thing at a time (volume, pitch, speed, tone colour), build gradually and release suddenly,
breathe before a big line, lean on vowels for emotion and on consonants for clarity and anger, and go quieter to pull
the listener in.

Happiness and anger are both high-energy, with higher pitch, wide pitch movement and more loudness; anger is the loudest
with hard edges, happiness is bright and smiling. Sadness and fear are both quiet with little pitch movement; sadness
falls and slows, fear is tight, breathy and climbs.

### Deep voice mechanics

When they want deeper, do all of these, not only a lower voice:

- Slower by 10 to 20 percent. Depth needs time: a huge, calm villain who never hurries.
- A voice with a low natural range (baritone or bass): v3 cannot lower a light voice's pitch. Search for one
  (`cb voice search "deep baritone narrator"`).
- A narrow pitch range, endings that fall low and settle.
- Relaxed and heavy, not pushed or loud: `[calm]`, `[serious tone]`, `[deep voice]`.
- Longer pauses. Stillness reads as depth.

## Emotion library

Pick emotions per moment, not per script. Each entry is how to perform it; "slow" and "fast" are relative to the
category's pace. Never show these names to the person. Directing v3 says how to turn them into tags.

### Joy and high spirits

- happy: slightly faster, bright forward tone, audible smile, endings lift a little.
- joyful: wider pitch, louder, vowels open, energy rises through the line.
- delighted: quick intake of breath, high start, smile throughout.
- excited: fast, loud, high pitch centre, words almost tumble, stress on the news.
- thrilled: excited plus a breathy edge and a burst on the key word.
- ecstatic: top of range, very loud, vowels stretched, barely contained.
- cheerful: steady brisk pace, light and bouncy rhythm.
- upbeat: brisk, bright, smiling, even energy that never dips.
- bubbly: high, quick, light, lots of pitch bounce.
- optimistic: medium pace, rising phrases, warm bright tone.
- uplifting: starts soft, lifts steadily in pitch and warmth.
- playful: sing-song pitch, teasing pauses, smile.
- giddy: fast, small laughs between phrases, pitch jumps.
- amused: a chuckle under the words, relaxed pace, slight creak.
- proud: slower, chest resonance, firm falling endings, lifted on the achievement.
- triumphant: builds to a loud, sustained final word.
- relieved: long exhale first, then soft, slowing, pitch falling.
- grateful: warm, slower, soft volume, sincere weight on "thank you".

### Warmth and care

- warm: medium-low pitch, soft edges, unhurried, smile in the vowels.
- friendly: bright, easy pace, smiling, open vowels.
- welcoming: warm lift on the first words, unhurried, smiling.
- affectionate: close, gentle, slightly breathy.
- tender: very soft, slow, careful with each word.
- loving: low volume, long vowels, steady and close.
- compassionate: slow, low, soft, pauses that leave room.
- empathetic: matches the listener's energy, soft, slow, low.
- sympathetic: gentle falling pitch, quiet, no brightness.
- reassuring: steady pace, even volume, firm but soft, endings fall.
- comforting: slow, low, slightly breathy, rocking rhythm.
- nurturing, motherly, fatherly: gentle rise and fall, patient, low and steady, simple emphasis.
- encouraging: rising energy, bright on the key word, "you can" stressed.
- trusting: open, soft, even, no guard in the voice.
- nostalgic: slower, soft, a slight smile, endings trail.
- wistful: quiet, breathy, pitch drifts down, long final words.
- romantic: soft, slow, close, long vowels, gentle falls.
- sweet: light, high-medium pitch, soft consonants, smile.

### Calm and stillness

- calm: slow, narrow pitch, even volume, long pauses.
- serene: very soft, airy, almost no stress.
- peaceful: slow and smooth, no hard consonants.
- content: relaxed, slight smile, falling endings.
- relaxed, laid-back, easygoing: loose jaw, linked words, lazy pace.
- meditative: very slow, low, long silences, breath audible.
- patient: unhurried, steady, each step given equal care.
- gentle: soft volume, soft consonants.
- soothing: low, slow, slightly sing-song, breathy.
- thoughtful: slower, small pauses before key words, pitch settles low.
- sleepy: slow, low energy, words slur a little, yawning quality.

### Confidence and authority

- confident: steady medium pace, chest tone, clean falling endings.
- assured: confident but quieter, nothing to prove.
- assertive: firm starts, clear stress, slightly louder.
- authoritative: slower, low, chest resonance, pauses after statements.
- gravitas: low, slow, weighty, every word placed.
- commanding: loud, short phrases, hard consonants.
- powerful: full breath, chest voice, strong sustained stress.
- determined: steady drive, stress on verbs, no rise at endings.
- bold: strong first word, wide pitch, forward tone.
- heroic: full chest voice, building, sustained final word.
- defiant: tight, loud, stress on "not" and "never".
- tough: low, clipped, flat, no softness.
- stern: low, slow, clipped endings, no warmth.
- critical: cool, precise, stress on the fault, falling.
- serious: lower pitch, slower, no smile, even weight.
- matter-of-fact, direct, straightforward: even, plain, quick, no decoration.
- professional, corporate: steady, clear, neutral warmth, precise.
- wise: slow, low, warm, unhurried, small knowing pauses.
- persuasive: starts soft and close, builds, slows on the ask.

### Curiosity and surprise

- curious: rising pitch, slightly slower, light tone.
- intrigued: quieter, slower, drawn-out key word.
- fascinated: breathy, slow, widening pitch.
- surprised: sudden high start, quick breath in, faster.
- startled: sharp gasp, high, short, then quick recovery.
- astonished: pause, then slow and wide, stress on every key word.
- amazed: breathy, stretched vowels, rising then falling.
- awestruck: near whisper, very slow, long pauses.
- disbelieving: rising pitch, stress on the doubted word, half laugh.
- confused, puzzled: slower, uneven, pitch rises at ends, small hesitations.
- skeptical: flat, slow, drawn-out, one raised word.

### Sadness and loss

- sad: slow, low, quiet, falling pitch, little energy.
- melancholy: soft, even, slow, long endings.
- heartbroken: breaks in the voice, breathy, pauses mid-phrase.
- grieving: very slow, low, heavy breath, words barely pushed out.
- despairing: quiet, falling, empty, long gaps.
- lonely: quiet, thin, trailing off.
- distant: flat, quiet, detached, little stress.
- disappointed, let down: sigh first, falling pitch, flat ending.
- regretful: slow, soft, stress on "should" and "wish".
- guilty: quiet, hesitant, quick endings.
- ashamed: very quiet, mumbled, falling away.
- hopeless: flat, slow, no pitch movement.
- weary, tired: low energy, sighing, slow, creaky.
- resigned: even, soft, falling, a small exhale at the end.

### Fear and tension

- nervous, jittery: slightly fast, higher pitch, uneven, short breaths.
- anxious: fast, tight, rising endings, rushed pauses.
- stressed, frazzled: fast, clipped, breath running out, scattered stress.
- worried: slower, quiet, tight throat, rising pitch.
- scared: breathy, shaky, quick, whispered edges.
- threatened: low, quiet, guarded, short phrases.
- terrified: high, strained, narrow pitch, broken phrases, gasps.
- panicked: very fast, loud, no pauses, pitch climbing.
- tense: held back, quiet, clipped, controlled.
- suspenseful: slow, quiet, long pause before the reveal.
- ominous: low, slow, dark, chest tone, falling endings.
- eerie: soft, airy, slow, unnatural calm.
- mysterious: low, close, soft, slight breathiness, trailing endings, pause before reveals.
- hesitant: starts and stops, soft, rising endings.

### Anger and friction

- annoyed: clipped, flat, slight sigh, quicker.
- irritated: tight, faster, hard consonants.
- frustrated: pushed air, rising volume, stress on repeated words.
- angry: loud, hard consonants, pressed tone, fast, big loudness swings.
- aggressive: loud, forward, fast attacks on first syllables.
- furious: very loud or very quiet and tight, explosive key words.
- outraged: high, loud, wide pitch, disbelief stress.
- bitter: low, slow, hard edges, sour smile.
- resentful: quiet, tight, held back.
- cold anger: very quiet, slow, precise, no warmth.
- contemptuous: slow, drawn-out, falling, nasal edge.
- disgusted, repelled: pulled-back tone, stressed first syllable, short.
- menacing: low, slow, close, calm, long pauses.

### Humor and attitude

- sarcastic: exaggerated pitch on the key word, slow, flat ending.
- snarky: quick, sharp, dry, bite on the last word.
- sassy: bright, bouncy, attitude on stressed words, rising ends.
- witty: quick, light, tiny pause before the clever word.
- deadpan: narrow pitch, even, no smile, hard falling ending.
- wry: quiet, slightly slow, half smile, dry.
- ironic: light stress on the opposite meaning.
- smug: slow, low, stretched vowels, satisfied ending.
- teasing: sing-song, smile, rising ends.
- flirty: soft, breathy, slow, playful pitch.
- sultry, seductive: low, slow, breathy, close, long vowels.
- mischievous: quiet, quick, conspiratorial, a held laugh.
- cheeky: bright, quick, bouncy.
- quirky: unexpected pitch jumps, uneven rhythm, playful.
- cool, hip: low effort, relaxed, slightly behind the beat, little pitch movement.
- edgy: lower, dry, clipped, a little grit.
- dry: flat, quick, understated.
- bored: slow, flat, sighing, low energy.
- busy, distracted: quick, clipped, half attention, thrown-away endings.
- dismissive: quick, falling, thrown away.
- offhand: quiet, fast, light, as if not important.

### Selling and motivating

- enthusiastic: bright, quick, smile, stress on benefits.
- urgent: fast, loud, clipped endings, no pauses.
- hard sell: loud, fast, punchy, every benefit hit, strong call to action.
- soft sell: relaxed, warm, conversational, product mentioned lightly.
- promo: big, energetic, clean, rising to the title or date.
- announcer: projected, clear, bright, even. Only when asked.
- inspiring: starts calm, builds steadily, last line slower and lower.
- motivational: strong rhythm, stress on verbs, rising energy.
- hopeful: soft start, rising pitch, bright ending.
- sincere, genuine, honest: slower, plain, warm, no performance.
- earnest: steady, open, slight forward lean.
- trustworthy, credible, reliable: low-medium pitch, even, calm, falling endings.
- passionate: wide pitch, pushed air, fast then slow on the key line.
- hype: fast, loud, high, punchy short phrases.
- premium, classy, elegant, sophisticated: soft, even, unhurried, warm, pause after the product name, never salesy.
- luxurious: slow, low, breathy, long vowels.
- impressed: slower, weight on the number or result, slight rise then fall.

### Persona reads

- best friend: close, quick, smiling, lowered voice on the secret.
- girl next door, guy next door, everyman: plain, friendly, unpolished, medium everything.
- down-to-earth, relatable: relaxed, plain stress, no performance.
- conversational: loose, linked words, uneven pace, real reactions.
- storyteller: wide gentle pitch, slows for detail, pauses before turns.
- instructor: steady, patient, clear steps, slower on new terms.
- newscaster: steady, clear, neutral, falling endings.
- executive: low, calm, brief, assured.
- poetic: slow, musical, long vowels, space between lines.

### Story and genre

- dramatic: quiet line, long pause, then a build.
- epic: low, wide, slow, sustained endings.
- cinematic: restrained, low, builds across the piece, pause before the last line.
- trailer: very low, slow, heavy pauses, hard final word.
- documentary: calm, even, curious, clear, hushed for wonder.
- noir: low, dry, tired, close.
- whimsical: light, bouncy, sing-song.
- fairy-tale: soft, slow, wide gentle pitch, smiling.
- haunting: very soft, airy, slow fades at phrase ends.
- horror: quiet with sudden rises, one whispered line.
- futuristic: clean, even, precise, narrow pitch.
- conspiratorial: near whisper, quick, leaning in.
- sports commentary: fast, rising, speeding up to the peak, loud release.
- educational: steady, patient, slower on the term being taught.

### Vulnerable and intimate

- intimate: very close, quiet, breathy.
- confessional: quiet, slow, hesitant starts.
- vulnerable: soft, unsteady, pitch wavers.
- sensitive: soft, careful, light stress.
- shy: quiet, quick, trailing off.
- embarrassed: fast, quiet, small laugh, rising ends.
- pleading: rising pitch, stretched key word, breathy.
- desperate: fast, strained, breaking.
- longing: slow, soft, stretched vowels.
- overwhelmed: uneven, breathy, starts and stops.
- tearful: wavering, breaks, breath between phrases.

### Physical states

- exhausted: low air, slow, sighing, words dropped at the end.
- out of breath: short phrases, gasps between.
- whispering, hushed: little or no voicing, close, slow.
- barely audible: almost only breath.
- shouting, booming: full volume, stretched vowels.
- half-asleep: slurred, slow, low.
- in pain: tight, strained, short breaths.
- laughing through: words broken by laughter, smile throughout.
- cold: shaky, tight jaw, short phrases.

### Combining and moving

Real moments are blends: one main emotion and one colour, such as "confident with a smile", "calm but tired", "nervous,
trying to sound confident" or "barely containing excitement". Emotions can move within a line: "starting calm, then
losing patience". Change emotion only where the script turns: one or two marked moments per 10 seconds.

## Category defaults

### Short form (reels, shorts, ads)

| Category       | Pace (wpm)              | Pauses                       | Pitch range                | Endings and texture                       | Music under the voice |
| -------------- | ----------------------- | ---------------------------- | -------------------------- | ----------------------------------------- | --------------------- |
| Tool demo reel | 210–220, very even      | under 0.5 s between items    | about 16 semitones         | flat endings, creaky ends                 | about 14 dB under     |
| UGC diary      | about 190               | short                        | about 8 semitones, deadpan | hard falling endings, no rising questions | about 12 dB under     |
| UGC explainer  | 215–220                 | 0.1–0.2 s, no breaths        | 9–10 semitones             | phrase ends fade                          | none                  |
| Reel tutorial  | 210–215                 | 0.4–0.5 s between steps      | about 11 semitones         | some creak                                | about 9 dB under      |
| Tips reel      | 240–250, extremely even | under 0.4 s                  | about 18 semitones         | sharp falls                               | about 12 dB under     |
| Gaming hype    | 225–240                 | very short                   | wide                       | shouted peaks, laughter                   | loud bed and effects  |
| Brand ad       | 165–190                 | 0.5 s after the product name | medium                     | clean falls                               | 10–12 dB under        |

### Long form

| Category             | Pace (wpm) | Pauses                      | Pitch range        | Endings and texture                 |
| -------------------- | ---------- | --------------------------- | ------------------ | ----------------------------------- |
| Tech narration       | 195–210    | none over 0.5 s             | about 18 semitones | confident falls                     |
| Podcast host         | 180–190    | short                       | 11–12 semitones    | reacts, laughs                      |
| Podcast guest        | 170–180    | 0.6–1.2 s before key words  | medium             | thinks aloud                        |
| Calm interview guest | 135–140    | 0.7–1.9 s                   | narrow             | big loudness swings                 |
| Calm interviewer     | about 150  | about 0.9 s before speaking | medium             | bigger loudness swings              |
| Soft long tutorial   | 175–185    | up to 2 s                   | medium             | creaky ends, some rising statements |
| Vlog                 | 180–200    | irregular                   | medium wide        | loose, reactive                     |
| Emotional story      | 130–150    | 0.8–1.2 s                   | narrow             | volume drops                        |
| Child speaker        | 140–160    | irregular, mid-sentence     | wide, high         | sudden loud words                   |

Short-form voice has no audible breaths and no gaps. Podcasts, interviews and vlogs keep a few breaths.

Each voice has its own pace at `--speed 1`, often about 150 words a minute. Measure the first take (Check the take),
then scale `--speed` by the category's pace ÷ the measured pace, and drop the pause tags on a fast category. Above about
1.2 some voices start to sound pushed: choose a naturally quicker voice rather than pushing a slow one.

## Choosing the voice

Cardboard's own way of choosing stays: in the desktop app the person picks from voices with samples (`cb docs voice`).
What this adds is how the voices to offer, or to use when nobody is choosing, are found: every trait of the voice comes
from the request, the script and the video. None has a default.

1. **Write the voice brief.** For each trait, take what the request says, else what the script and the video show:
   - Language: the script's own. A script in Hindi, Spanish or any other language gets a voice native to it
     (`cb voice search --language <code>`) and `--language <code>` on `cb generate voice`.
   - Accent: what the request names, or the region the script or video is plainly set in or made for. Never guess it
     from a face or a name.
   - Gender and age: what the request names, or the person speaking on screen.
   - Mood and energy: from the script's category and its emotions, not upbeat by default. A calm explainer needs a calm
     voice, a trailer a deep and heavy one, a sad story a soft one.
   - Kind of read: conversational, unless the category is trailer or promo or they ask for an announcer.
2. **Search by the brief.** `cb voice search "<mood and kind of read>" --language <code> --accent <accent> --gender <g>`
   with only the traits the brief has. Popular voices come first, and popular is not a fit: a voice must match the brief
   on every trait it has.
3. **Offer the open traits, never a default.** Where the brief leaves a trait open, the voices offered differ on it:
   different accents of the script's language, both genders, starting from a different accent each time. When nobody is
   choosing, ask in one message only for the traits that matter and cannot be read, once per project, then pick one
   voice that fits.
4. **Hold to what was asked.** With no voice native to the language or accent asked for, say so and offer the closest.
   After two takes with the same voice that still fail, change the voice.

## Directing v3

`cb generate voice` speaks with ElevenLabs v3, which takes the direction inside the text as tags in square brackets,
placed before the words they affect. Use only these tags, exactly as written. A tag not on this list is spoken as words.

- Emotions: `[excited]`, `[nervous]`, `[frustrated]`, `[sorrowful]`, `[calm]`, `[tired]`, `[curious]`, `[crying]`,
  `[mischievous]`, `[angry]`, `[sad]`, `[happy]`, `[awe]`, `[wistful]`, `[reflective]`, `[resigned]`
- Delivery: `[whispers]`, `[shouts]`, `[dramatic]`, `[conversational tone]`, `[lighthearted]`, `[serious tone]`,
  `[matter-of-fact]`, `[deadpan]`, `[playfully]`, `[cheerfully]`, `[flatly]`, `[sarcastically]`, `[dismissive]`
- Reactions: `[laughs]`, `[light chuckle]`, `[giggles]`, `[hysterical laughing]`, `[sighs]`, `[sigh of relief]`,
  `[clears throat]`, `[gulps]`, `[gasps]`
- Pauses and pace: `[pause]`, `[short pause]`, `[long pause]`, `[hesitates]`, `[stammers]`, `[slows down]`, `[rushed]`
- Narrative: `[dramatic tone]`, `[continues softly]`, `[emphasized]`, `[fantasy narrator]`, `[sci-fi AI voice]`,
  `[classic film noir]`
- Voice colour: `[deep voice]`, `[soft-spoken]`, `[childlike tone]`, `[whiny]`

Plan each marked moment as `[volume, emotion, delivery]`, such as `[quietly, wry, slowly]`, then write it with the
nearest tags: `[continues softly] [deadpan] [slows down]`. An emotion with no tag of its own is played by its nearest
tag plus the voice and the settings: "premium" is `[calm]` and `[slows down]` with `[short pause]` after the product
name, on a warm, low voice.

- **Pauses** come from `[pause]`, `[short pause]` and `[long pause]`, and from punctuation: a comma is a small breath,
  an ellipsis a hesitation, a dash a break. Run sentences that belong together into one with commas.
- **Emphasis** comes from the word's place and its pause: a `[short pause]` before the meaning word, or `[emphasized]`
  before it, at most once a sentence. Do not capitalise words: the transcript and the captions show what was sent.
- **Fillers and reactions** go in only where the script has them, or as one reaction per beat on a UGC read.
- **Settings.** `--stability 0` (creative) follows the tags most closely and varies most; `0.5` (natural) is the
  default; `1` (robust) is steady but plays few tags. `--style` raises how strongly the voice performs. `--speed` sets
  the pace (Category defaults).
- At most two tags per 10 seconds, never one on every sentence. A UGC read can take more reactions; a formal read takes
  almost none.
- Before sending, check every `[` opens a tag from the list. In the chat, show the person their script and the result,
  never the tags or the emotions, unless they ask to see them.

## Check the take

Each run prints its `durationSeconds`, and when `transcriptStored` is true it stores a transcript. Usually that is the
sent text timed to the audio: it shows the pace but not what was said, since it drops every bracket and a skipped or
added word does not appear in it.

- **Words.** Transcribe what was heard with `cb audio transcribe <project> <media> --force --format json` (billed per
  minute, like any transcription): every word of the script is there, nothing added, and no tag was spoken. It replaces
  the stored transcript, so captions then follow what was said. A `model` ending in `-alignment` is still the sent text
  (a project whose transcripts come from the cloud keeps the one it has): the words were not checked, so never report
  them as checked.
- **Pace.** The script's words ÷ `durationSeconds` × 60 is the pace; it must sit in the category's range. Adjust
  `--speed` and the pause tags, not the words.
- **Timing.** On a video, the line lands where it belongs: the speaker on screen, the cut, the product shot. Use
  `--target-duration` to fit a gap, and `--start` to place it.
- **Listen for sameness.** If the key line is not slower than the set-up, or every sentence ends the same way, go back
  to the emphasis and the emotions; do not generate again unchanged.
- **Replacing a take.** Every take lands on the timeline. Before generating again, remove the rejected take's `<audio>`
  from timeline.tsx and apply it, then give the new take the same `--start` and `--track`, so only one take stays.

## Mix: making the voice clear

When they say the music is too loud, or the voice is buried, muddy, echoey or not clean, fix the mix and leave the
performance alone.

- **Noise and room.** `cb audio process <project> <media> --workflow voice-cleanup --deecho` removes background noise
  and room echo from a recorded voice; it is a paid run, so say so first. A generated voice is already clean and dry.
- **Timbre.** Cardboard has no EQ, de-esser or compressor. A boxy, nasal or harsh voice is fixed by choosing another
  voice; say that rather than promising a mix fix.
- **Music under the voice.** When the video has music, `cb docs soundtrack` sets its levels from the voice's loudness
  (`cb audio loudness <project> <media> --speech`). The music sits 9 to 14 dB under the voice, as the category table
  says. On `<audio>`, `volume` is a percentage: 35 is about 9 dB down, 25 about 12 dB, 20 about 14 dB.
- **Under the key line.** Drop the music further, or cut it for a beat: split the music item around the line and give
  the middle part a lower `volume`, with a short `audioFadeIn`/`audioFadeOut` at the joins.
- **Loudness.** A finished mix sits around -14 LUFS for online video. When an export is made, measure it with
  `cb audio loudness <project> <export path>`.
- **Low-volume check.** The words must still be clear with the mix played very quietly.

## Self-check before delivering

- Are the script's words unchanged, with no added fillers?
- Is the script type read correctly: formal as written, UGC with drama, product UGC authentic?
- If there is a video, does the voice match the person and the timing?
- Does each sentence land on its meaning words, and is the key line slower with a pause before it?
- Is the pace inside the category's range, measured from the take?
- Is every tag in the sent text on the list, and was none spoken?
- Do the language, accent, gender, age and mood of the voice come from the request, the script or the video, with none
  defaulted?
- Were no emotions or tags shown to the person?
- Is the voice clearly above the music?
