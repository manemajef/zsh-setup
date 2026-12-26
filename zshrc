# ~/.zsh/zshrc — lean setup: antidote + zephyr defaults + 2 plugins (see antidote/plugins.txt)

# blinking bar cursor
[[ -o interactive ]] && printf '\e[5 q'

# ---------- settings that plugins read when they load ----------
export EDITOR=nvim VISUAL=nvim
export TMPS_DIR="$HOME/System/templates"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ENV_HINTS=1

zstyle ':zephyr:plugin:history' histfile "$HOME/.zsh_history"  # keep the existing file
zstyle ':zephyr:plugin:editor' key-bindings emacs           # EDITOR=nvim would pick vi mode
zstyle ':zephyr:plugin:completion' use-cache yes            # rebuild compdump at most every 20h

# zsh-autosuggestions wraps every widget, including pure's keymap hooks; skip hooks so
# it doesn't force extra redraws (that caused flicker in REX).
typeset -ga ZSH_AUTOSUGGEST_IGNORE_WIDGETS=(
  'orig-*' beep run-help set-local-history which-command yank yank-pop 'zle-*'
  '*line-pre-redraw' '*line-init' '*line-finish' '*keymap-select*'
  '*cursor-*-hook' '*isearch-*' 'prompt_pure_*'
)

# ---------- your functions: ~/.zsh/functions/<name>, completions: _<name> ----------
setopt extended_glob
fpath=("$HOME/.zsh/functions" $fpath)
autoload -Uz "$HOME"/.zsh/functions/^(_*|*.zsh)(N.:t)

# cd keeps a stack of recent dirs (`-`, `1`..`9`, `dirh` to list it)
setopt auto_pushd pushd_ignore_dups pushd_minus pushd_silent

# ---------- your files ----------
for f in "$HOME/.zsh/path.zsh" "$HOME/.zsh/lib/secret.zsh" "$HOME/.zsh/secret.zsh" \
         "$HOME/.zsh/aliases.zsh" "$HOME/.zsh/eval.zsh" "$HOME/.zsh/plugins"/*.zsh(N); do
  [[ -f "$f" ]] && source "$f"
done

# ---------- plugins ----------
source "$HOME/.zsh/antidote/antidote.zsh"

# Async suggestions draw in two writes (clear, then suggestion) → flicker in REX.
# The plugin force-enables async when it loads, so unset it after its deferred load.
zsh-defer unset ZSH_AUTOSUGGEST_USE_ASYNC

# Up/Down: search history for commands starting with what you typed (cursor to end)
autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey '^[[A' history-beginning-search-backward-end
bindkey '^[OA' history-beginning-search-backward-end
bindkey '^[[B' history-beginning-search-forward-end
bindkey '^[OB' history-beginning-search-forward-end

# Completion: menu you can arrow through, case-insensitive matching
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'

xv6() {
  vm up || return
  code --remote ssh-remote+os26 /home/rotemsemah/${1:-xv6-hw1}
}
