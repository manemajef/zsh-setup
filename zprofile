# zprofile — login shells (every new terminal tab): environment only.
# ~/.zprofile is a symlink to this file. Installers that append here show up in `git diff`.

eval "$(/opt/homebrew/bin/brew shellenv)"
source $HOME/.zsh/conf.d/path.zsh
