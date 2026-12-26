# keys.zsh — key bindings (emacs keymap, set by zephyr's editor plugin).

# Up/Down: search history for commands that start with what you've typed; cursor goes to end.
autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey '^[[A' history-beginning-search-backward-end   # Up (normal mode)
bindkey '^[OA' history-beginning-search-backward-end   # Up (application mode)
bindkey '^[[B' history-beginning-search-forward-end    # Down
bindkey '^[OB' history-beginning-search-forward-end
