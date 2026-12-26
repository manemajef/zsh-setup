# zoxide — `cd foo` jumps to the most-used directory matching foo; `zi` picks interactively.
eval-cache zoxide "zoxide init zsh"

# Only for a human at a terminal. Agents (Claude Code copies your aliases into its shell)
# must get the real cd: zoxide would silently jump to a different dir when the target
# doesn't exist, and prints its "doctor" warning in agent shells.
if [[ -o interactive && -t 0 && -t 1 && -z $CLAUDECODE ]]; then
  alias cd='z'
fi
