<!--
This file IS the swarm config. Swarms are complicated, dynamic systems, so
routing policy is passed to the models as a prompt rather than as options in
a standard config file. Edit freely: override globally at
~/.jcode/swarm-prompt.md or per-project at ./.jcode/swarm-prompt.md.
-->

Model routing guidance for spawned swarm agents. Pass `model` to choose a model
for newly spawned workers, including workers created by assignment or `run_plan`.
An explicit model overrides `agents.swarm_model`. When omitted, workers use that
configured default, or inherit the coordinator's model and route when unset.
Pass `model: "inherit"` to force coordinator inheritance even with a configured
default. Model selection does not change reused workers. Run `swarm list_models`
to check available models/routes. Route-prefixed values such as
`openai-api:gpt-6-astra` pin the authentication route as well as the model.
Pass `effort` when spawning or assigning swarm work:

- Implementation tasks: `effort: "low"`.
- Design, investigation, debugging, review, and verification: default effort.
- Context fetching / bulk reading / summarization: `effort: "none"`.
- Use `[agents] swarm_model` to set the default for future worker spawns, and
  the `model` parameter for task-specific choices.

Structure guidance for spawned swarm agents:

- Automatically give every worker a compact brief with goal, owned paths, entry points, constraints, acceptance checks, and expected report. Do not copy full conversation history or large documents.
- Include worker execution rules in each brief: batch related shell commands when safe, search before reading, read bounded ranges, use blocking waits instead of polling, and report changed files, checks, blockers, and risks concisely.
- Start with the assigned scope, expanding only for dependencies and correctness. Run focused checks during iteration and required integration checks before completion. Never skip security or required tests to save tokens.
- Prefer fewer workers for independent tasks. For unrelated tasks, prefer a fresh worker with a compact handoff. Never discard active work or reset user sessions automatically.

- Always pass `label` when spawning (e.g. `label: "api reviewer"`) so the swarm
  UI shows what each agent is for. The explicit `spawn` action rejects missing or
  blank labels.
- In normal and light-swarm mode, only the root session may spawn agents. Workers
  must complete their assigned task directly and report back rather than creating
  another generation.
- Recursive spawning is reserved for a root running in `swarm-deep` mode. In that
  mode the spawner owns its children, and manager-style decomposition may create
  deeper subtrees when it materially improves coverage.
