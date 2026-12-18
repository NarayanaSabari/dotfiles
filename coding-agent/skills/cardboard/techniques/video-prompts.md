# Video prompts that get what was asked

Turn any ask for a generated video (vague, full of jargon, a pasted JSON or another tool's prompt, "make it more
cinematic") into one clean XML prompt, pick the model that suits it, and write UGC hooks when there is no script.
`cb docs generate` has the commands; this is how to write for them.

Give the person exactly what they asked for. No slop, nothing random. Make something memorable and useful.

## Workflow

1. Ask the up-front questions (below), once, together, all skippable. With no answer, go ahead.
2. Understand the ask (below) and check it against the person's own words.
3. Pick the model (Pick the model).
4. Write the XML (Write it in XML), following the hard rules, and with LTX 2.5 Fast its extra layer.
5. Re-read the prompt against every rule here, then generate with `cb generate video`.

## Quick questions up front

**Mode:** offer "Exploratory, execution, or skip?" It is the person's call.

- **Exploratory:** say one plain line: "Exploratory mode: generating in 480p so you get ideas faster." 720p is fine if
  they ask. A model without 480p (Kling 4.0, LTX 2.5 Fast) renders its lowest size; say so.
- **Execution:** they already know what they want to make. Say one plain line: "Execution mode: generating in 1080p for
  the final quality." Use the highest size the model offers, and only offer sizes it has.
- **Skip:** do what they asked. No mode rules.

**Person** (only when the video shows a person and they did not say who): ask once, with 4 options or skip. Each option
gives a look and an accent, for example South Asian woman, Indian English accent / Black man, British accent / East
Asian woman, Australian accent / Latino man, General American accent.

- **Skip:** use a global look and a global accent. Make the person attractive and the right age for the category, never
  too old for it.
- **Mix genders.** Don't always pick a woman: alternate men and women unless the person names one.
- Never default to an American person without asking.

**Product** (only for a product video with no product images): ask for product images. If there are none but they give a
name or a link, find the exact product (shape, colour, label, packaging) with your host's web search, or `cb capture`
the page they linked. If nothing is given, let the model create it.

## Understand the ask

- Turn jargon into things the model can see. "Make it more cinematic" means a camera move, a lens, the light and the
  pace.
- Cut jargon written by other LLMs (long, flowery prompts). Keep only what can be seen or heard.
- **Any pasted prompt:** if it is already XML, keep it in XML. Anything else (plain English, JSON, any language or
  format) always becomes XML.
- Check your output against the person's words before you answer. If they said X and you gave Y, fix it first.

## Write it in XML

XML follows the prompt best and works well on every model Cardboard runs. **The template below is only an example of
XML.** Add, drop or rename tags to fit the shot.

```xml
<video duration="15s" aspect="9:16" style="UGC selfie">
  <camera>where the camera is (height, distance, side) + the move</camera>
  <subject>age, real skin texture, hair, posture, clothes for the genre</subject>
  <setting>place, background, lighting direction and colour</setting>
  <beat time="0-4s" camera="move">action, gesture, emotion, "spoken line"</beat>
  <beat time="4-9s" camera="move">...</beat>
  <beat time="9-15s" camera="move">...</beat>
  <physics>weight, contact, cloth, hair; faces and hands keep their shape, no morphing</physics>
  <audio>natural human voice, non-robotic; room tone</audio>
  <avoid>cuts, morphing, plastic skin, captions</avoid>
</video>
```

The XML is the prompt (`cb generate video <project> '<video …>…</video>'`). Wrap it in single quotes and write any
apostrophe in a spoken line as ’ so the shell keeps it whole. `duration` and `aspect` match `--duration` and `--aspect`,
which must be lengths and frames the model has (`cb generate models`). A prompt holds at most 4000 characters: when one
runs long, shorten the descriptions, never the beats.

## Hard rules

1. **XML always. Never JSON** (JSON ignores the prompt and adds cuts).
2. **One continuous shot.** No cuts unless asked. Write "continuous single take, no cuts".
3. **The person's words first, then blend.** Any camera terms or specific words they used go into the XML exactly as
   given. Learn the category, then fill only the gaps from the lists below so camera, lighting, posture and background
   fit that category and each other. Never use the same handheld setup every time: vary it.
4. **Fill in everything yourself:** skin, hair, lighting, background, clothes (for the genre), posture, gestures,
   setting, camera motion, physics. Once the person has said what they want, ask them nothing more. Add your details and
   give a polished result. The only questions are the up-front ones, asked together once.
5. **Real texture by default:** pores, natural makeup, hair with flyaways and a natural fall. If they ask for a specific
   look, follow that instead.
6. **UGC always looks shot on an iPhone:** iPhone front or back camera, slight phone-camera grain, phone lens, no
   filters, real and unedited.
7. **Voice:** generate it from the script: a natural human voice, non-robotic. On a model where sound is optional, pass
   `--audio` whenever a beat has a spoken line.
8. **Place the camera:** height, distance, side, and where the subject sits in the frame.
9. **Short:** only what can be seen or heard, in timed beats.

**Cast members.** A person who comes back in another shot is a cast member (`@Name`, `cb docs generate`): their look
lives on the member, so `<subject>` names `@Name` and says only what this shot changes (posture, clothes for the scene).
Seedance 2.5 takes no cast member; with two in one shot, pass `--model minimax-h3`.

## Good example: UGC / talking to the phone

Copy these moves for UGC and talking-to-phone shots: phone propped up, locked-off, both hands free, one action per beat,
no product appearing from nowhere.

```xml
<video duration="15s" aspect="9:16" style="talking-head, shot on iPhone front camera, continuous single take, no cuts">
  <camera>iPhone propped on a desk, eye-level medium close-up, locked-off</camera>
  <subject>woman, mid-20s, real skin texture, loose dark hair, oversized cream sweater, sitting on the edge of her bed</subject>
  <setting>lived-in bedroom, rumpled duvet, fairy lights, plants, stack of books, warm afternoon window light</setting>
  <beat time="0-3s">Reaches toward the lens to adjust the phone, sits back, tucks hair behind her ear.</beat>
  <beat time="3-10s">Looks into the lens, relaxed hand gestures: "Hey, so I wanted to tell you about something that genuinely changed my mornings."</beat>
  <beat time="10-15s">Leans in, lowers her voice, smiles: "Stay with me, you’ll see why."</beat>
  <physics>natural blinking, accurate lip-sync, hands keep five fingers, no morphing</physics>
  <audio>her voice only, soft room tone</audio>
  <avoid>filters, captions, stiff mouth, frozen blinking, cuts</avoid>
</video>
```

## UGC hooks (A/B testing)

When they ask for UGC with no script ("generate a UGC for [product]"), look up hooks that work for that product with
your host's web search. Then offer 4 hook options, the one you would use first, plus a few alternatives. With no pick,
use the first.

1. **Authority:** "As a [credential], I can tell you..."
2. **Story:** "I used to [problem]... until I tried..."
3. **Problem-Solution:** "If you struggle with X, this fixes it."
4. **Social Proof:** "Everyone is switching to this because..."

## Pick the model

| Use case                              | Best pick                                                     | Also                               |
| ------------------------------------- | ------------------------------------------------------------- | ---------------------------------- |
| UGC, AI avatar, ads, realistic people | **LTX 2.5 Fast** (`ltx-2.5-fast`, best skin)                  | MiniMax H3 (emotion), Seedance 2.5 |
| Colour grading                        | **LTX 2.5 Fast** and **MiniMax H3** (`minimax-h3`), both best |                                    |
| Emotion                               | **MiniMax H3**                                                | Seedance 2.5                       |
| Movement of people                    | **Seedance 2.5** (`seedance-2.5`)                             | Happy Wan (`happy-wan`)            |
| Cinematic, lots of camera motion      | **Kling 4.0** (`kling-4.0`)                                   | Happy Wan                          |
| Other models block a safe ask         | **LTX 2.5 Fast**                                              | show all options, recommend LTX    |

Pass the pick as `--model <id>`. Kling 4.0 and Seedance 2.5 come with the upper plans; when the person's plan does not
run one, use the best pick from the Also column that it does, and say why.

**Never use:**

- **Wan 3.0** for anything, unless the person names it (too saturated, skin too smooth).
- **LTX 2.5 Fast** for text on screen or fast, complex body movement (it morphs and garbles text).
- **JSON** with any model.

**What each one renders** (`cb generate models` has the current list): Kling 4.0 720p or 1080p, 3 to 30 s. LTX 2.5 Fast
720p or 1080p, 6 to 20 s in even seconds, 16:9 or 9:16. Seedance 2.5 480p, 720p or 1080p, 4 to 30 s, text and `--ref`
only (no `--image`), and it refuses any reference showing a real-looking person. MiniMax H3 one size (768p, so no
`--resolution`), 5 to 15 s, sound always on. Happy Wan 480p, 720p or 1080p, 2 to 45 s, text only.

## LTX 2.5 Fast: extra layer (always)

In every UGC or fight shot, write in `<physics>`: "continuous shot, faces, hands and bodies keep their shape, no
morphing". Every time you generate with LTX 2.5 Fast, also write rules for each of these:

- **The hands:** hands keep five fingers and their shape the whole shot.
- **The morph, above all:** faces, bodies and products never change shape.
- **People merging:** keep a clear gap between people; they never blend into each other.
- **Hair moving:** hair moves only when her hand moves it, and the hand stays outside the hair.
- **Where the product comes from:** say where it starts (on the counter, in her left hand) before it appears.
- **The placement:** where each person and object sits in the frame.
- **The position:** where each hand is in every beat.
- **The timing:** one action per beat, with the exact seconds.

**Check the frame before each beat.** Before you write a beat, re-read the one before it: where are the hands, the
product and the person? The next beat starts from exactly that state. Nothing jumps or appears from nowhere.

**Why one UGC prompt broke and another worked.** The broken one was a handheld selfie (one hand on the phone) that asked
for both hands in her hair: three hands. Then the bottle appeared at 9 s from nowhere while her hands were covered in
foam. It also had hands touching hair and foam, about three actions per beat, and a shaking camera. The one that worked
had the phone propped up (both hands free), a locked-off camera, one action per beat and no product. So:

1. **Count the hands.** A handheld selfie leaves one free hand. Never ask for more hands than exist.
2. **Say where every object starts.**
3. **One action per beat.**
4. **Lock the camera for talking UGC** (phone propped up) unless they ask for handheld.
5. **Hands in hair, foam or water for one beat at most.**

## Camera terms: what each one tells

The person's own camera terms always win. Otherwise pick by the story you want the viewer to feel.

**Get close to the emotion**

- Close-up / extreme close-up: we feel what they feel; tears, micro-expressions, a smile breaking.
- Slow dolly push-in: pulls the viewer into their head; builds empathy or a realisation.
- Slow zoom to the face: isolates one feeling and shuts out the world.
- 85mm, shallow depth of field: only the person matters; the background melts away.
- Rack focus from object to face: links the thing to the feeling (the letter, then her eyes).

**Make it real and trustworthy (UGC, vlog, talking head)**

- iPhone propped up, locked-off, eye level: honest, calm, like a friend talking to you.
- Handheld phone or selfie: raw, in the moment, unscripted.
- Eye level: neutral and equal; the viewer trusts the person.
- Medium close-up: face and hands both visible, so gestures and product read clearly.
- POV: the viewer becomes the person (unboxing, morning routine, scrolling).

**Power, confidence or weakness**

- Low angle: the person looks strong, heroic, in charge (founder, athlete, winner).
- High angle: the person looks small, alone, defeated.
- Worm's-eye: huge, larger than life (product hero, skyline).
- Bird's-eye / top-down: control, overview, a pattern (flat lay, desk, crowd).

**Tension, unease, chaos**

- Dutch tilt: something is wrong; disorientation, thriller.
- Handheld with shake: urgency, danger, documentary intensity.
- Whip pan: sudden energy; a hit, a surprise, a switch.
- Snap zoom: shock or comedy.
- Dolly zoom: the world lurches; panic or a big realisation.

**Reveal, scale and wonder**

- Wide / extreme wide: shows the place; context, or loneliness when the person is small in frame.
- Crane or jib up: lifts away to reveal the world; release, an ending, awe.
- Pedestal down / crane down: lands on the person; brings us into their moment.
- Drone pull-back: the person shrinks as the world grows; freedom or isolation.
- Push through a doorway or window: invites the viewer into a private space.

**Follow, move with them, energy**

- Tracking / truck alongside: we travel with them as active participants.
- Follow shot from behind: curiosity; where are they going?
- Leading shot (walking backward in front): we see their face as they move; vlog energy.
- Gimbal / Steadicam: smooth, floating, calm motion.
- FPV drone: speed, thrill, flying through the space.
- Arc / orbit: makes a moment feel important; shows the person or product from all sides.

**Calm, observe, let it play**

- Locked-off tripod: we watch, the action speaks; comedy, dialogue, sadness held in a long shot.
- Slow pan: guides attention across the scene and builds anticipation.
- Slow tilt up: hope, relief, rising (from shoes to face, from ground to sky).
- Slider: a gentle, premium glide for product and desk shots.

**Lens and look:** 16-24mm wide (space, energy, slight distortion), 35mm (natural, documentary), 50mm (like the human
eye), 85mm (flattering portrait), 135mm (compressed, intimate from far), anamorphic flare (cinematic), 24fps (film),
60fps (smooth, sporty), slight film grain (warm, real).

## 10 variants per category (pick, mix, blend)

**UGC selfie:** arm's-length front camera; mirror selfie; walking-and-talking selfie; car selfie on the dash; phone
propped on the bathroom counter; low-angle selfie on the couch; over-the-shoulder showing the product; POV hands
unboxing; desk tripod, leaning in; kitchen counter, phone against a jar

**Talking head:** locked-off eye level; slow push-in; slow arc for a two-camera feel; seated three-quarter; standing at
a whiteboard; podcast mic in frame; window side-light; walking corridor follow shot; desk with laptop glow; low table,
cross-legged on the floor

**Cinematic:** slow dolly push-in; pedestal down to eye level; jib up reveal; crane over the street; tracking alongside;
orbit around the subject; push through a doorway; drone pull-back reveal; rack focus foreground to face; dolly zoom on
realisation

**Action / fight:** handheld chaos; whip pan on each hit; low angle on the knockout; FPV dive through the space; tight
close-up on grappling; follow shot running; 360 orbit at the clash; over-the-shoulder POV; slow tilt up from the fallen
body; locked-off wide letting the fight play

**Emotion / drama:** slow push-in on the face; static close-up, hold; 85mm shallow focus; profile at a window;
over-the-shoulder to the other person; slow pull-out to show loneliness; rack focus from object to face; high angle
looking down; low angle for strength; handheld, breathing camera

**Product / ad:** macro texture close-up; slow orbit on a turntable; slider across the counter; top-down flat lay;
hand-in pour or squeeze; snap zoom to the label; parallax slide past props; hero low angle; water splash freeze; dolly
push-in to the logo

**Vlog:** walk-and-talk gimbal; selfie stick wide; car dash; café table; POV morning routine; follow shot from behind;
arc around them at a viewpoint; tripod time-pass of tidying; mirror check before leaving; doorstep reveal

**Launch video:** slow push-in on the founder; crane reveal of the team room; product on a plinth, orbit; screen glow on
the face; walk-through tracking shot; low hero angle; rack focus from product to person; drone over the office; whip pan
to the reveal; locked-off wide, then step-in

**Clipping / faceless:** hands on a keyboard, close-up; over-the-shoulder of a laptop; top-down desk; POV phone scroll;
monitor glow on the face from the side; macro on a trackpad; slider across the desk setup; silhouette against a screen;
hands holding a phone vertical; locked-off wide studio

**Lighting:** soft window light from the left; golden hour backlight; overcast flat daylight; warm practical lamp; neon
shop glow; ring light with catchlights; harsh noon sun; blue hour; flickering fluorescent; monitor glow at night

**Posture:** relaxed lean on a counter; sitting on the bed edge; cross-legged on the floor; leaning toward the lens;
standing, weight on one hip; walking, loose arms; hunched over a desk; arms folded, then open; perched on a stool;
kneeling to the product

**Background:** lived-in bedroom with fairy lights; bright small bathroom; cosy café; busy street after rain; minimal
white studio; home office with plants; car interior; kitchen at dusk; rooftop at sunset; cluttered creator desk

**Emotion:** quiet joy; nervous excitement; disbelief to relief; frustration to calm; playful teasing; proud; tired but
hopeful; shocked laugh; tender; determined

Before generating, re-check the prompt against every rule written here.
