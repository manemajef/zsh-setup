# history-search — Up/Down search history for commands that start with what you've
# typed, in place on the line; the cursor goes to the end. Loaded after zephyr's editor
# plugin, which resets all key bindings when it loads.
autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey -M emacs '^[[A' history-beginning-search-backward-end   # Up (normal mode)
bindkey -M emacs '^[OA' history-beginning-search-backward-end   # Up (application mode)
bindkey -M emacs '^[[B' history-beginning-search-forward-end    # Down
bindkey -M emacs '^[OB' history-beginning-search-forward-end
