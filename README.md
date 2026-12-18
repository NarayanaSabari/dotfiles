# Dotfiles

Personal dotfiles for macOS, managed with [GNU Stow](https://www.gnu.org/software/stow/). Main coding agent is jcode. Claude Code and Codex read the same instructions and skills.

## New Mac setup

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
git clone https://github.com/NarayanaSabari/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./setup.sh
```

`setup.sh` installs everything in `homebrew/Brewfile`, initializes the vendored skill submodules and runs `stow .` to symlink the files below into `~`.

| Path | What it is |
|---|---|
| `.zshrc`, `.zprofile`, `.p10k.zsh` | Zsh with Powerlevel10k, eza, zoxide, autosuggestions, syntax highlighting |
| `.config/ghostty/` | Ghostty terminal config and background |
| `.gitconfig`, `.gitconfig-narayana`, `.gitconfig-rentai` | Git identity routing by `~/Work/<org>` folder and remote owner |
| `.ssh/config` | GitHub host aliases per account. Keys stay out of the repo |
| `.local/bin/gh-account` | Switch the `gh` CLI account |
| `AGENTS.md` | Global agent instructions, also linked as `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md` |
| `.agents/skills` | Shared skills registry for jcode, Claude Code and Codex |

## Updating

- Brew packages: `brew bundle dump --file=~/dotfiles/homebrew/Brewfile --force`
- Vendored skills: `git -C ~/dotfiles submodule update --remote`, review, then commit.
- Edits to linked files land in the repo directly. Re-run `stow .` only after adding new files.

## Coding agents

```
coding-agent/
├── AGENTS.md          # shared instructions, exposed as ~/AGENTS.md
├── skills/            # skills owned in this repo (linkedin, vision, cardboard, ...)
├── global/skills/     # registry of symlinks into skills/ or vendor/, exposed as ~/.agents/skills
├── vendor/            # pinned third-party submodules (ponytail, anthropic-skills, typesafe)
├── hooks/             # guard scripts (git identity, credentials, git guardrails)
├── bin/               # helper scripts (gh-account)
├── reference/         # background for the rules in AGENTS.md
├── tests/             # identity-routing regression test
└── verify.sh          # mechanical checks for all of the above
```

Add a skill: put it in `coding-agent/skills/<name>/` (or a vendor submodule) and link it from `global/skills/`. Claude Code only reads `~/.claude/skills`, so also add a link there to `../../.agents/skills/<name>`. Tool-installed skills (plivo, rex, jcode's ponytail and caveman) stay where their installer puts them.

After any change under `coding-agent/`, run `bash coding-agent/verify.sh`. Caches, credentials, sessions and installer state stay outside the repo.
