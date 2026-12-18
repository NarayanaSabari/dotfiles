# cb workspace — where projects belong

A project is in Personal or in a team workspace. New projects go to the workspace chosen in the Cardboard app's
switcher, and register there when they first sync; `cb workspace use` changes that choice for the app too. Every command
takes `--json`.

```
cb workspace list             your workspaces, your role and member count; * marks where new projects go
cb workspace use <workspace>  send new projects there, by name or id, or "personal"
```

In Cardboard's chat the agent works in the workspace the person chose, so `workspace use` and
`project create --workspace` are refused there. The list reads Cardboard, so it needs a sign-in. With Teams off for the
account it lists Personal alone and marks nothing, as new projects record no workspace.
`cb project create --workspace <workspace>` places one project without changing the choice, and
`cb project list --workspace <workspace>` lists one workspace's projects.

In a team project a Viewer's saves are refused, and so are saves while someone else edits it. `cb project show` says so
in `saves`. A team project's paid work comes from the team's credits; `cb footage search --project <project>` names the
project for a search.
