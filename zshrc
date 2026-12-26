# zshrc — interactive shells. ~/.zshrc is a symlink to this file.
# Layout: path.zsh · aliases.sh · plugins.txt · secrets.zsh (core config, here at the root)
#         plugins/ (your own features) · bin/ (commands) · functions/ (shell functions)
#         completions/ (tab completion)

# ---------- REX: hand new tabs to fish when `rexshell fish` is set ----------
# Only for an interactive login shell inside REX; `$SHELL` stays zsh for tools/agents.
# Skip once: NO_FISH=1 zsh -l
if [[ -o interactive && -o login && -n $REX_BLOCK && -z $NO_FISH && -e ~/.zsh/.rex-fish ]] && (( $+commands[fish] )); then
  exec fish
fi

[[ -o interactive ]] && printf '\e[5 q'   # blinking bar cursor

# ---------- core config ----------
export EDITOR=nvim VISUAL=nvim
export ipaddr="192.168.1.117"
export TMPS_DIR=$HOME/System/templates
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ENV_HINTS=1
source $HOME/.zsh/path.zsh             # also loaded by zprofile; repeated for non-login shells
[[ -f $HOME/.zsh/secrets.zsh ]] && source $HOME/.zsh/secrets.zsh

# ---------- prompt: pure | starship ----------
# Change the default here. Try the other one in a single shell: ZSH_PROMPT=starship zsh
: ${ZSH_PROMPT:=starship}
is-pure-prompt() { [[ $ZSH_PROMPT == pure ]] }   # plugins.txt loads pure only if true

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

# ---------- functions (autoloaded on first use) and completions ----------
fpath=($HOME/.zsh/functions $HOME/.zsh/completions $HOME/.cache/zsh/completions $fpath)
autoload -Uz $HOME/.zsh/functions/*(N.:t)

# options: extended globs; cd keeps a stack of recent dirs (`-`, `1`..`9`, `dirh` lists it)
setopt extended_glob auto_pushd pushd_ignore_dups pushd_minus pushd_silent

# named directories: `cd ~icloud`, `ls ~vault/…` (fish: $icloud, $vault)
hash -d icloud="$HOME/Library/Mobile Documents/com~apple~CloudDocs"
hash -d vault="$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents"

# ---------- third-party plugins (antidote) ----------
# List: plugins.txt. Downloads: ~/.local/share/antidote. Generated loader: ~/.cache/zsh
# (rebuilt when plugins.txt changes). Update everything with `antidote update`.
export ANTIDOTE_HOME=$HOME/.local/share/antidote
zstyle ':antidote:bundle' use-friendly-names yes
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
antidote load $HOME/.zsh/plugins.txt $HOME/.cache/zsh/plugins.zsh

# Async suggestions draw in two writes (clear, then suggestion) → flicker in REX.
# The plugin force-enables async when it loads, so unset it after its deferred load.
zsh-defer unset ZSH_AUTOSUGGEST_USE_ASYNC

# ---------- your plugins and aliases ----------
# After third-party plugins on purpose, so yours win (zephyr's editor plugin resets all
# key bindings when it loads). One feature per file; rename to *.off to disable one.
for f in $HOME/.zsh/plugins/*.zsh(N); do source $f; done; unset f
source $HOME/.zsh/aliases.sh   # shared with fish
