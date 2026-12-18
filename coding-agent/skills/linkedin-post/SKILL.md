---
name: linkedin-post
description: >
  Write Sabari's daily LinkedIn post in his personal voice: casual tech
  storytelling with a strong hook, plus a polished, scroll-stopping
  graphic (product marketing style), saved to /Users/sabari/Growth/linkedin/posts. Use whenever
  the user asks for a LinkedIn post, "today's post", a post about a tech topic,
  project, bug, lesson or system design, wants to turn notes, code or a commit
  into a post, or mentions personal branding content, even if they do not say
  "LinkedIn" explicitly.
---

# LinkedIn post

Produce one ready-to-publish LinkedIn post and one diagram image, saved to disk.
Sabari posts daily, so the output must be usable without edits.

## 1. Find the story

A post needs one concrete idea. If the user gave a topic, notes, code or a repo,
pull the idea from there. Read the code or files they point at so the details
are real.

Look in `/Users/sabari/Growth/linkedin/posts` first. Skim the last few
`post.md` files so today's post does not repeat a recent topic or hook, and so
the voice stays consistent with what he has published.

If no topic was given, propose one from recent work in the current directory
(git log, files touched) and write it. Do not stop to ask unless there is
nothing to go on.

Never invent personal facts: employers, metrics, incidents, dates. A made-up
"we cut latency 80%" damages his credibility when a colleague reads it. If a
number would help and none was given, write the post without it and list it
under "Needs your input" in the chat summary.

## 2. Write the post

Voice: Sabari talking to another engineer over coffee. First person, casual,
specific. He tells what happened, then what he learned.

Prefer a story over an explainer: tell the events of one session in order
(what he asked, what happened, the turn), using only moments that are in
the session log. A list of steps or rules reads like documentation.

Structure:

1. **Hook** (first 1-2 lines, under about 200 characters). LinkedIn cuts the
   post off at "see more", so these lines decide whether anyone reads on. Open
   with a concrete moment, a surprising result, or a blunt claim. Not a
   question to the audience, not a scene-setting sentence.
2. **Story**. What he was doing, what broke or surprised him, what he tried.
   Real names of tools, real error text, real trade-offs.
3. **The technical point**. The one idea a reader can take away. This is what
   the diagram shows.
4. **Close**. One plain line: the lesson, or a real question he would want
   answered.

Format:

- 120 to 220 words. Short paragraphs of 1-3 lines with a blank line between.
  Most readers are on phones.
- Plain text only. LinkedIn does not render markdown, so no `**bold**`, no
  headings, no backticks. A short list with "-" is fine.
- 3 hashtags at most, on the last line, specific to the topic.
- No emojis unless one clearly earns its place.
- No em dashes.

Avoid the typical LinkedIn post. Readers scroll past these on sight:

- "I'm thrilled / humbled / excited to announce"
- Every sentence on its own line for fake drama
- "Here's what I learned:" followed by a generic numbered list
- "Agree?", "Thoughts?", "Repost if", "Comment X and I'll send"
- "Let that sink in", "Read that again", "Unpopular opinion:"
- "It's not X, it's Y" contrasts, rule-of-three padding, "game-changer",
  "unlock", "leverage", "in today's fast-paced world"
- A moral that turns a bug fix into a life lesson

Test: if the post could have been written by anyone about anything, rewrite it
with details only Sabari would know.

## 3. Draw the diagram

The image is the first thing people see in the feed, so it has to stop the
scroll and be worth holding to read. A plain box-and-arrow diagram is too
simple. It should look like a polished product marketing graphic (Vercel,
Greptile style), while still explaining the post's technical point to
someone who has not read the text.

Write it by hand as SVG. Start from `assets/example-before-after.svg`, the
style Sabari approved. Reuse its look even when the layout differs.
`assets/template.svg` is the old minimal style. Do not use it.

What worked:

- Light background `#FAFAF7` with a subtle dot grid pattern.
- Small mono eyebrow at top-left (Menlo, 24px, blue `#2563EB`, letter
  spaced, caps), e.g. `INFRA MIGRATION · k3s ON HETZNER`.
- Huge headline, about 100px, 800 weight, 2 short lines. A contrast trick
  works well: old state grey and struck through, new state black with a
  blue full stop. Example: "4 servers." struck, then "1 cluster."
- Content as UI-style cards, not bare boxes. Before/after or problem/fix
  goes side by side in two equal cards with matching rows, so they read as
  a direct comparison.
- The "bad" card is muted: `#F5F5F4` fill, grey text, red pills or a red
  ✕ list. The "good" card is white with a 3px blue border, a soft offset
  blue shadow, green status pills (`running`) and a green ✓ list.
- Rows look like real product UI: mono names (`server-1`, `oms`), a status
  dot or icon on the left, a small pill tag on the right.
- Fill the canvas. Keep the outer margin around 40px. Large empty bands
  or wide padding look unfinished. Cropping with `viewBox` is an easy way
  to zoom in.
- No footer and no name tag. A header line is optional.
- Use 2 accent colours at most (blue, plus red or green for status).

Vary the layout AND the visual style every day (palette, card style,
headline treatment). The light/blue look below is one option, not the
default. Check the last post's `diagram.png` first and pick something
clearly different. Used so far: light dot-grid with blue two-card
before/after (2026-12-07), yellow `#FFD93D` neo-brutalist with black
hard-shadow cards and rotated stamps, three stacked message cards
(2026-12-08).

What Sabari rejected:

- Reusing the same layout or colour scheme two days in a row.

- The minimal white-box flowchart with a footer. Too simple.
- A dark navy "glow" style with a hexagon. It looked generic.
- Before/after panels with lopsided content and empty space.

If you get stuck on layout, search Mobbin (`search_sections`, e.g.
"developer tool before and after comparison section") for inspiration.

General rules:

- Canvas 1200x1200.
- Labels 22-32px. Nothing smaller than 17px, because phones shrink the
  image.
- Never put a placeholder or made-up number in the image. Add stats such
  as cost savings only when Sabari gives them.
- System fonts only (`-apple-system, Helvetica, Arial, sans-serif`). No
  external images or fonts, because the renderer runs offline.
- Escape `&` as `&amp;` in text. Unescaped ampersands break the render.

Render to PNG:

```bash
<skill-dir>/scripts/render.sh <post-dir>/diagram.svg
```

Then open the PNG with the read tool and look at it. Fix overlapping text,
labels spilling out of boxes, arrows that miss their target, and anything
cramped at the edges, then render again. Do not skip this look: SVG written
blind is often wrong in ways only the picture shows.

## 4. Save

One folder per post:

```
/Users/sabari/Growth/linkedin/posts/YYYY-MM-DD-short-slug/
├── post.md       the post, plain text, ready to paste
├── diagram.svg   source
└── diagram.png   image to upload
```

Use today's date and a 2-4 word slug. If the folder exists, add `-2`. Never
overwrite an earlier post.

`post.md` contains only the post text, exactly as it should be pasted. No
title, no front matter, no notes.

## 5. Report

Reply in chat with:

- the folder path
- the full post text
- "Needs your input": any fact you could not verify or a number worth adding.
  Leave it out if there is nothing.

Do not publish to LinkedIn. Sabari posts it himself.
