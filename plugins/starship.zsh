# starship — prompt, used when ZSH_PROMPT=starship (set in zshrc). Config: ~/.config/starship.toml
# (shared with fish). Otherwise pure is the prompt, loaded from plugins.txt.
[[ $ZSH_PROMPT == starship ]] || return 0
eval-cache starship "starship init zsh"
