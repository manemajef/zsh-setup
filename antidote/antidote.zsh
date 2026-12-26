# Enable fast compinit caching (only rebuild every 20 hours)
zstyle ':plugin:ez-compinit' 'use-cache' yes

# Store plugins outside cache so they survive cache cleaning
export ANTIDOTE_HOME="$HOME/.zsh/antidote/.antidote-plugins"

zstyle ':antidote:bundle' use-friendly-names 'yes'
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh

# cd → zoxide only for a human at a terminal. Agents (Claude Code copies your aliases
# into its shell) must get the real cd: zoxide would silently jump to a different dir
# when the target doesn't exist, and prints its "doctor" warning in agent shells.
if [[ -o interactive && -t 0 && -t 1 && -z $CLAUDECODE ]]; then
  alias cd='z'
fi

# Auto-regenerate plugins if plugins.txt is newer than plugins.zsh
zsh_plugins_txt="$HOME/.zsh/antidote/plugins.txt"
zsh_plugins_zsh="$HOME/.zsh/antidote/plugins.zsh"

if [[ ! -e "$zsh_plugins_zsh" || "$zsh_plugins_txt" -nt "$zsh_plugins_zsh" ]]; then
  echo "Regenerating antidote plugins..."
  antidote bundle <"$zsh_plugins_txt" >"$zsh_plugins_zsh"
fi

source "$zsh_plugins_zsh"
