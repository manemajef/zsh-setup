# ~/.zsh

Lean zsh: [antidote](https://github.com/mattmc3/antidote) + zephyr defaults + two plugins.
Startup ≈ 58 ms to first prompt, ≈ 13 ms per command (`zsh-bench`).

## Layout

| Path | Kind | What |
|---|---|---|
| `zshenv` `zprofile` `zshrc` | startup | The files zsh reads. `~/.zshenv`, `~/.zprofile`, `~/.zshrc` are symlinks to these, so anything an installer appends shows up in `git diff`. `zshrc` sets options and the load order. |
| `path.zsh` | core | Every PATH entry, in one list. |
| `aliases.sh` | core | Aliases for **zsh and fish** (`alias name='cmd'` lines). Fish turns each into an abbreviation. `adal name "cmd"` (either shell) appends here. |
| `plugins.txt` | core | Third-party plugins. `antidote update` updates them all. |
| `secrets.zsh` | core | API keys. **Gitignored**; fish reads it too. |
| `plugins/` | features | Your own plugins, one feature per file (`history-search.zsh`, `atuin.zsh`, `zoxide.zsh`, `direnv.zsh`, `completion.zsh`, `starship.zsh`). Loaded after the third-party ones. Rename to `*.off` to disable. |
| `bin/` | commands | Programs on PATH, any language: `bin/rm-bag` runs as `rm-bag` in every shell (zsh, fish, agents). |
| `functions/` | shell functions | zsh functions, autoloaded. Only for what must change the current shell (`cd`, venv activation) and helpers like `eval-cache`. |
| `completions/` | completions | Tab completion: `_<name>` for command `<name>`. |
| `~/.local/share/antidote` | — | Plugin downloads. |
| `~/.cache/zsh/` | — | Completion dump, tool-init cache, generated plugin loader. |

## Adding things

- **A command** (sh, zsh, python…): `bin/<name>` with a shebang (`#!/bin/sh`,
  `#!/usr/bin/env python3`), then `chmod +x bin/<name>`. Python that needs packages:
  `#!/usr/bin/env -S uv run --script` with inline dependencies.
- **A function that changes the shell** (cd, activate, export): `functions/<name>`
  holding just the body. Fish needs its own copy in `~/.config/fish/functions/`.
- **A completion you write**: `completions/_<name>` (first line `#compdef <name>`). Picked up
  by the next shell.
- **A CLI that prints its own** (`tool completion zsh`): add `gen-completion tool "tool completion zsh"`
  to `plugins/completion.zsh`. It regenerates after the tool updates. Brew-installed tools need
  nothing: brew puts their completion in `/opt/homebrew/share/zsh/site-functions`.
- **A feature or tool integration**: `plugins/<feature>.zsh`. For a tool's init script use
  `eval-cache <tool> "<tool> init zsh"` (cached, refreshes after upgrades).
- **A third-party plugin**: a line in `plugins.txt` (add `kind:defer` unless it must load first).
- **An alias**: `adal name "command"` in zsh or fish, or edit `aliases.sh`. It must be valid in both
  shells (plain commands, pipes, `&&`, `"$(…)"`); zsh-only things go in `zshrc` or `plugins/`.
- **A PATH entry**: `path.zsh` (and `fish_add_path` in fish's config).

## Shells

- `rexshell fish|zsh` — which shell new REX tabs start (zsh stays the login shell).
- Fish config lives in `~/.config/fish`; it shares `bin/` and `secrets.zsh`.
- In agent shells (no terminal / `CLAUDECODE` set) `cd` is the real `cd`, not zoxide.

## History (atuin)

zsh and fish share one history in a local database (`~/.atuin`, no account, no sync).

- **Up/Down** (zsh, `plugins/history-search.zsh`): commands that start with what you typed, put
  right on the line. Ones you ran **in this folder** come first, then the rest, newest first.
  Down goes back to what you typed. Empty line: plain previous command. Without atuin it's
  zsh's own prefix search. (Fish keeps its built-in Up.)
- **Ctrl+R**: fuzzy search all history; Ctrl+R again in the list cycles the scope
  (all → host → session → folder → repo).
- Grey suggestions while typing still come from zsh's own history (atuin's would add ~12 ms per key).
- Agent shells (Claude Code) don't load atuin, so their commands stay out of your history.
- Config: `~/.atuin/config.toml`. Commands starting with a space aren't recorded.

## Prompt

`ZSH_PROMPT` in `zshrc` picks `pure` (default; git info loads asynchronously, so Enter
never waits) or `starship` (same config as fish, `~/.config/starship.toml`; waits for
git each prompt). Try one shell with `ZSH_PROMPT=starship zsh`.
