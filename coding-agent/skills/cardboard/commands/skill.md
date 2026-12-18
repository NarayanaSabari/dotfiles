# cb skill — skills the person taught Cardboard

```
cb skill list [--json]
cb skill show <skill> [--json]
```

A skill is something the person taught Cardboard once to reuse: a look, an editing workflow, a rule or a quick utility.
Skills belong to a team, once shared with its members, or to the person in Personal. The person makes and changes them
in Cardboard; here they are read-only.

`skill show <skill>` prints one by name or id as a guide: an overview, the steps in order, the questions to ask before
starting (with the answer to use when they give none), the rules it must always or never break, when it fits, and the
projects or links to study first. `--json` gives `{ skill, guide }`.

Run a skill when the person names it, or picks it with `/` in the chat. Ask its questions first, in one message, then
follow its steps in order and keep its rules throughout. Its **When to use** section says whether to offer it when a
request fits, run it on its own, or wait to be asked.

`skill list` shows every skill they can use, with its workspace, status and tagline. A skill `drafting` is still being
written.
