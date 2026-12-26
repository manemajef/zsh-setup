# atuin — searchable history in a local database, shared with fish.
#   Up      commands from this git repo (elsewhere: this folder) starting with what you typed
#   Ctrl+R  fuzzy search everything; Ctrl+R again cycles the scope (session, folder, repo…)
# Config: ~/.atuin/config.toml (local only, no sync). Without atuin,
# history-search.zsh gives Up/Down prefix search instead.
# Humans only: agent shells don't record into (or search) your history.
[[ -o interactive && -t 0 && -t 1 && -z $CLAUDECODE ]] || return 0
(( $+commands[atuin] )) || return 0
eval-cache atuin "atuin init zsh --disable-ai"   # --disable-ai: `?` stays a normal key

# Grey suggestions stay on zsh's own history: atuin's suggester runs a process per
# keystroke (~12 ms each, measured), which you'd feel while typing.
ZSH_AUTOSUGGEST_STRATEGY=(history)
