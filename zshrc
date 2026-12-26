# blinkon cursor on interactive shells
[[ -o INTERACTIVE ]] && printf '\e[5 q'

# general settings
export KEYTIMEOUT=1
export EDITOR="nvim"
export VISUAL="nvim"
export TMPS_DIR="/Users/rotemsemah/System/templates"

# Local functions + completions (flat layout)
# - functions: ~/.zsh/functions/<name>
# - completions: ~/.zsh/functions/_<name>
fpath=("$HOME/.zsh/functions" $fpath)
for fn in "$HOME/.zsh/functions"/*(N:t); do
  [[ "$fn" == _* ]] && continue
  autoload -Uz "$fn"
done

# source files
files=(
  "$HOME/.zsh/path.zsh"
  "$HOME/.zsh/aliases.zsh"
  "$HOME/.zsh/secret.zsh"
  "$HOME/.zsh/eval.zsh"
  "$HOME/.zsh/lib/secret.zsh"
  "$HOME/.zsh/functions/functions.zsh"
)

for f in "${files[@]}"; do
  [[ -f "$f" ]] && source "$f"
done

for f in "$HOME/.zsh/plugins"/*.zsh; do
  [[ -f "$f" ]] && source "$f"
done

# zsh-autosuggestions wraps every widget, including other plugins' redraw hooks
# (vim-mode, history-substring-search), and forces an extra redraw inside them.
# That paints an "erased" frame on each keystroke → flicker. Keep the defaults + skip hooks.
typeset -ga ZSH_AUTOSUGGEST_IGNORE_WIDGETS=(
  'orig-*' beep run-help set-local-history which-command yank yank-pop 'zle-*'
  '*line-pre-redraw' '*line-init' '*line-finish' '*keymap-select*'
  '*cursor-*-hook' '*isearch-*' 'prompt_pure_*'
)

# Framework: antidote only
source "$HOME/.zsh/antidote/antidote.zsh"

# Async suggestions draw in two writes (clear, then suggestion) → flicker.
# The plugin force-enables async on load, so unset it after its deferred load.
zsh-defer unset ZSH_AUTOSUGGEST_USE_ASYNC

## Add more stuff here

setopt extendedglob
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_ENV_HINTS=1

xv6() {
  vm up || return
  code --remote ssh-remote+os26 /home/rotemsemah/${1:-xv6-hw1}
}
