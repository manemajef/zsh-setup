# history-search — Up/Down search history for commands that start with what you've
# typed; the cursor goes to the end. The fallback when atuin isn't set up (atuin.zsh
# loads first and owns Up then). Loaded after zephyr's editor plugin, which resets all
# key bindings when it loads.
(( $+widgets[atuin-up-search] )) && return 0
autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey -M emacs '^[[A' history-beginning-search-backward-end   # Up (normal mode)
bindkey -M emacs '^[OA' history-beginning-search-backward-end   # Up (application mode)
bindkey -M emacs '^[[B' history-beginning-search-forward-end    # Down
bindkey -M emacs '^[OB' history-beginning-search-forward-end
