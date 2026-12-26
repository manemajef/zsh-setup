# completion — Tab opens a menu that stays inside the screen and scrolls, like fish's
# pager, instead of printing long lists into scrollback (where they can't be erased).
# Loaded after zephyr, so these override its styles (same context pattern, or zsh
# would prefer zephyr's more specific one).
zmodload zsh/complist

zstyle ':completion:*:*:*:*:*' menu yes select                 # menu from the first Tab
zstyle ':completion:*:*:*:*:*' select-prompt '%S%M matches · %p%s'   # shown while scrolling
zstyle -d ':completion:*:default' list-prompt                  # no `less`-style pager

zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'   # case-insensitive

# In the menu: Backspace cancels (restores what you typed, clears the list);
# Enter accepts the highlighted match. Arrows/Tab move.
bindkey -M menuselect '^?' send-break
bindkey -M menuselect '^H' send-break

# Rebuild completions now (normally automatic, see below)
alias compreset='run_compinit -f && print "completions rebuilt"'

# ---------- where completions come from ----------
# 1. Tools installed by brew put _tool in /opt/homebrew/share/zsh/site-functions.
# 2. Yours: ~/.zsh/completions/_name.
# 3. CLIs that print their own: list them here (generated into ~/.cache/zsh/completions).
gen-completion rex "rex completion zsh"

# The completion cache (zcompdump) is reused for 20h without looking for new files.
# Rebuild it as soon as any completion folder changed (a file added or removed changes
# the folder's time), so new tools complete right away. Costs microseconds.
() {
  local dump=${ZSH_COMPDUMP:-$HOME/.cache/zsh/zcompdump} d
  [[ -f $dump ]] || return 0
  for d in $fpath; do
    if [[ $d -nt $dump ]]; then rm -f $dump $dump.zwc; return 0; fi
  done
}
