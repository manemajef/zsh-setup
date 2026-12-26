# ~/.zsh

Lean zsh: [antidote](https://github.com/mattmc3/antidote) + zephyr defaults + two plugins.
Startup ≈ 58 ms to first prompt, ≈ 13 ms per command (`zsh-bench`).

## Layout

| Path | What |
|---|---|
| `zshenv` `zprofile` `zshrc` | The files zsh reads; `zshrc` sets options and decides what loads in which order. `~/.zshenv`, `~/.zprofile`, `~/.zshrc` are symlinks to these, so anything an installer appends shows up in `git diff`. |
| `plugins.txt` | Plugin list. `antidote update` updates them all. |
| `conf.d/` | Your config pieces; `zshrc` loads every `*.zsh` here (alphabetically). |
| `conf.d/path.zsh` | Every PATH entry, in one list. |
| `conf.d/aliases.zsh` | Aliases (`adal name "cmd"` appends here). |
| `conf.d/tools.zsh` | Cached init for zoxide, direnv (refreshes itself after upgrades). |
| `conf.d/keys.zsh` | Key bindings (Up/Down history prefix search). |
| `secrets.zsh` | API keys. **Gitignored**; fish reads it too. |
| `bin/` | Scripts, on PATH: `bin/rm-bag` runs as `rm-bag` in any shell (zsh, fish, agents). |
| `functions/` | Shell functions (only for things that must change the current shell, like `cd`), and `_name` completion files. |
| `.plugins/` | Plugin downloads (gitignored). |
| `~/.cache/zsh/` | Completion dump, tool-init cache, generated plugin loader. |

## Adding things

- **A command** (sh, zsh, python…): create `bin/<name>` with a shebang (`#!/bin/sh`,
  `#!/usr/bin/env python3`), then `chmod +x bin/<name>`. Python that needs packages:
  `#!/usr/bin/env -S uv run --script` with inline dependencies.
- **A function that changes the shell** (cd, activate, export): `functions/<name>`
  holding just the body. Fish needs its own copy in `~/.config/fish/functions/`.
- **A completion**: `functions/_<name>` (starts with `#compdef <name>`); run `compreset`.
- **More config** (e.g. a tool's settings): a new `conf.d/<topic>.zsh`; it's loaded automatically.
- **A PATH entry**: add it to `conf.d/path.zsh` (and `fish_add_path` in fish's config).

## Shells

- `rexshell fish|zsh` — which shell new REX tabs start (zsh stays the login shell).
- Fish config lives in `~/.config/fish`; it shares `bin/` and `secrets.zsh`.
- In agent shells (no terminal / `CLAUDECODE` set) `cd` is the real `cd`, not zoxide.
