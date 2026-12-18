# cb brand — brand kits a project follows

```
cb brand list [--json]
cb brand show [<kit>] [--project <project>] [--json]
cb brand use <project> <kit|none> [--json]
cb brand create <url> [--source <url>...] [--workspace <name|id|personal>] [--json]
```

A brand kit is a brand's guidelines, read from its website: logos, voice, colors, typefaces, corner radii and shadows,
motion, and the photography, screenshots and illustrations the site shows. Kits belong to a team, shared with its
members, or to the person in Personal. `cb project show` names the kit a project follows.

`brand show --project <project>` prints the kit that project follows; `brand show <kit>` prints one by name or id. The
pictures download into the library's cache first, and the guide gives each one's path: add a logo, screenshot or photo
or illustration to the project with `cb media add <project> <path>`. `--json` gives `{ kit, files, guide }`, where
`files` maps each asset id to its path.

Follow the kit in everything made for the project. It comes first: where a skill, a recipe, a reference video or another
doc's advice (such as `cb docs motion-graphics` on typefaces and palettes) would pick other colors, typefaces, logos or
wording, use the kit's. A reference still decides what happens and when; the kit decides how it looks and sounds. Only
the person asking for something else overrides the kit.

- **Colors and type.** Use the kit's hex values and families in every title, caption, lower third and code graphic, by
  role: `primary` and `accent` for emphasis, `background` and `surface` for plates, `text` for copy. Name the kit's
  families in `<text>` items and `<code>` graphics alike. A `<text>` item loads any Google font and the faces Cardboard
  ships (such as Satoshi and Gambarino) by family name; a `<code>` graphic loads Google fonts. Where a face cannot load
  (most `self-hosted` and `adobe` ones), set the Google font closest to it (a serif for a serif, at the same weight and
  width), never Inter in its place, and say in your reply which face stood in.
- **Logos.** `primary` first; pick the one whose background matches the plate (`dark` means a light logo for dark
  backgrounds). Never recolor or stretch a logo.
- **Motion.** Take durations and easings from the kit for entrances, exits and transitions, unless a reference sets its
  own timing; the kit's principles say how much things move.
- **Voice.** Words on screen and in a script follow the traits and the do and don't lists. Quote taglines exactly.

`brand use <project> <kit>` makes a project follow a kit the human names, and `none` stops it. Attach a kit only when
they ask for it. `brand list` shows every kit they can use, with its workspace and status; a kit `building` is still
reading its site.

`brand create <url>` makes a kit from a website, in the workspace new projects go to unless `--workspace` names another,
and waits up to a few minutes while it builds. The build finds the brand's guidelines and press pages itself; `--source`
adds up to five more for it to read, such as a guidelines page or PDF the human points you to. It needs the person's own
sign-in, so a cloud machine refuses it: ask the human to make the kit from Cardboard instead.
