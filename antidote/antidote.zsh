# Store plugins outside cache so they survive cache cleaning
export ANTIDOTE_HOME="$HOME/.zsh/antidote/.antidote-plugins"
zstyle ':antidote:bundle' use-friendly-names 'yes'
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh

# Rebuilds plugins.zsh only when plugins.txt changed, then sources it.
antidote load "$HOME/.zsh/antidote/plugins.txt" "$HOME/.zsh/antidote/plugins.zsh"
