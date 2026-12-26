# zshrc — interactive shells. ~/.zshrc is a symlink to this file.
# Layout: conf.d/*.zsh (your config pieces, all loaded) · plugins.txt (antidote list) · secrets.zsh
#         functions/ (shell functions + _completions) · bin/ (scripts, on PATH)

# ---------- REX: hand new tabs to fish when `rexshell fish` is set ----------
# Only for an interactive login shell inside REX; `$SHELL` stays zsh for tools/agents.
# Skip once: NO_FISH=1 zsh -l
if [[ -o interactive && -o login && -n $REX_BLOCK && -z $NO_FISH && -e ~/.zsh/.rex-fish ]] && (( $+commands[fish] )); then
  exec fish
fi

[[ -o interactive ]] && printf '\e[5 q'   # blinking bar cursor

# ---------- environment ----------
export EDITOR=nvim VISUAL=nvim
export TMPS_DIR=$HOME/System/templates
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ENV_HINTS=1
[[ -f $HOME/.zsh/secrets.zsh ]] && source $HOME/.zsh/secrets.zsh

# ---------- settings plugins read when they load ----------
zstyle ':zephyr:plugin:history' histfile $HOME/.zsh_history   # keep the existing file
zstyle ':zephyr:plugin:editor' key-bindings emacs            # EDITOR=nvim would pick vi mode
zstyle ':zephyr:plugin:completion' use-cache yes             # reuse the compdump up to 20h

# zsh-autosuggestions wraps every widget, including pure's keymap hooks; skip hooks so
# it doesn't force extra redraws (that caused flicker in REX).
typeset -ga ZSH_AUTOSUGGEST_IGNORE_WIDGETS=(
  'orig-*' beep run-help set-local-history which-command yank yank-pop 'zle-*'
  '*line-pre-redraw' '*line-init' '*line-finish' '*keymap-select*'
  '*cursor-*-hook' '*isearch-*' 'prompt_pure_*'
)

# ---------- functions: functions/<name> (autoloaded), functions/_<name> (completion) ----------
setopt extended_glob
fpath=($HOME/.zsh/functions $fpath)
autoload -Uz $HOME/.zsh/functions/^_*(N.:t)

# cd keeps a stack of recent dirs (`-`, `1`..`9`, `dirh` to list it)
setopt auto_pushd pushd_ignore_dups pushd_minus pushd_silent

# ---------- plugins (antidote) ----------
# Downloads live in ~/.zsh/.plugins; the generated loader in ~/.cache/zsh (rebuilt when
# plugins.txt changes). Update everything with `antidote update`.
export ANTIDOTE_HOME=$HOME/.zsh/.plugins
zstyle ':antidote:bundle' use-friendly-names yes
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
antidote load $HOME/.zsh/plugins.txt $HOME/.cache/zsh/plugins.zsh

# Async suggestions draw in two writes (clear, then suggestion) → flicker in REX.
# The plugin force-enables async when it loads, so unset it after its deferred load.
zsh-defer unset ZSH_AUTOSUGGEST_USE_ASYNC

# ---------- your config: every conf.d/*.zsh, alphabetically ----------
# After plugins on purpose: your aliases/keys override plugin defaults (zephyr's editor
# plugin resets all key bindings when it loads). path.zsh sorts before tools.zsh,
# which needs the tools on PATH.
for f in $HOME/.zsh/conf.d/*.zsh(N); do source $f; done; unset f

# ---------- completion ----------
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'
