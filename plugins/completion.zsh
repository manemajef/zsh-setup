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
