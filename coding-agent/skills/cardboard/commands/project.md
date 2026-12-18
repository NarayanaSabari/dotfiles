# cb project — bundles in the library

Projects are directory bundles, `<Name>.cardboard/`, holding `project.json`, `timeline.tsx`, media, and a `cache/` of
derived files, in a library per signed-in account; `cb project show` prints a bundle's path. Every command takes
`--json`.

```
cb project create <name> [--workspace <workspace>] [--open]
                                         empty project; --open opens it in Cardboard
cb project list [--workspace <workspace>]
                                         name, workspace, your role, media count, updated, id
cb project show <project>                one project, and whether its saves are refused now
cb project open <project> [--focus]      open in Cardboard
cb project save-as <project> <file>      write one shareable .cbproj, media included
cb project import-premiere <file> [--sequence <name|id>]
                                         new project from one sequence of a Premiere Pro .prproj
cb project reveal <project>              show the bundle in Finder
cb project rename <project> <name>       new display name; the bundle folder keeps its name
cb project rm <project> --yes            moves the bundle to the Trash
cb doctor                                library and config paths, ffmpeg/ffprobe, yt-dlp, project count
```

`<project>` is a name (case-insensitive, must be unique), an id, or a path to a `.cardboard` bundle or `.cbproj` file.
`project show` prints the bundle path; the timeline file is `<bundle>/timeline.tsx`. A bundle is named once, when the
project is created: a rename changes only the name in `project.json`, so the folder an agent works in never moves.

A new project goes to the workspace chosen in the Cardboard app's switcher, or Personal until one is chosen, and
registers there when it first syncs. `--workspace` names another, by name or id, or `personal`; the error lists yours.
With Teams off for the account it records no workspace and goes to Personal. `project list` names each project's
workspace and your role in it as Cardboard lists them; signed out it shows what the bundles record. `project show` adds
`saves` when the desktop app found that saves are refused: a Viewer's copy, or someone else editing. See
`cb docs workspace`.

`project open` and `create --open` talk to the running app and return once the editor has loaded the project, in a tab
behind the one in front; `--focus` brings it forward. With no app running they launch the installed Cardboard on macOS.
A bundle path outside the library is opened as an imported copy, and so is a `.cbproj`, which also gets its own project
and media IDs. `cb doctor` exits 1 when ffmpeg or ffprobe is missing.

`save-as` writes the project as one file rather than a directory, because a bundle uploaded to Drive, attached to mail,
or copied to Windows arrives as a folder of loose parts. Media the project referenced in place is copied in and
regenerable bytes (`proxies/`, `converted/`, `cache/`, `.revs/`) are left out, as are Director chats (`agent/`) and
`.context/`, so the file opens on a machine that has never seen the footage. Footage that was already missing is named
in the result rather than failing the write; whoever opens it is asked to relink.

`import-premiere` makes a new project from one sequence and references its media where Premiere saved it, trying the
saved absolute paths and then paths relative to the `.prproj`. A project with several top-level sequences needs
`--sequence`, by name or id; the error lists the names. Cuts, linked audio (sound cut differently from its picture keeps
its own clip), Motion, Opacity, crop, Adobe and Film Impact blur and dissolves, volume and fades come across. The result
names missing media, clips left out (nested sequences, generators, unsupported clip kinds) and look only partly imported
(other effects and transitions, time remapping, anchor points).
