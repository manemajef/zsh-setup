# tools.zsh — init scripts for CLI tools, cached. A cache is rebuilt automatically
# when the tool's binary is newer than it (e.g. after `brew upgrade`); nothing to clear by hand.

EVAL_CACHE_DIR="$HOME/.cache/zsh/eval"
[[ -d "$EVAL_CACHE_DIR" ]] || mkdir -p "$EVAL_CACHE_DIR"
_eval_cache() {
    local name="$1"
    local cmd="$2"
    local cache_file="$EVAL_CACHE_DIR/${name}.zsh"
    local binary="$commands[$name]"
    [[ -z "$binary" ]] && return
    if [[ ! -f "$cache_file" || "$binary" -nt "$cache_file" ]]; then
        eval "$cmd" > "$cache_file" 2>/dev/null
        zcompile "$cache_file" &>/dev/null &!
    fi
    source "$cache_file"
}

_eval_cache zoxide "zoxide init zsh"
_eval_cache direnv "direnv hook zsh"

# cd → zoxide only for a human at a terminal. Agents (Claude Code copies your aliases
# into its shell) must get the real cd: zoxide would silently jump to a different dir
# when the target doesn't exist, and prints its "doctor" warning in agent shells.
if [[ -o interactive && -t 0 && -t 1 && -z $CLAUDECODE ]]; then
  alias cd='z'
fi

# eval "$(_MARIMO_COMPLETE=zsh_source marimo)"
