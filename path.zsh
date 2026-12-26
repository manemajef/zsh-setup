# All PATH entries in one place; sourced by zprofile (login) and zshrc (any interactive).
# (N/) drops directories that don't exist; `typeset -U` keeps each entry once.
typeset -gU path

export PNPM_HOME=$HOME/Library/pnpm

path=(
  $HOME/.zsh/bin                     # your scripts: bin/<name> runs as `name`
  $HOME/.local/bin(N/)
  $HOME/bin(N/)
  /opt/homebrew/bin(N/)
  /opt/homebrew/sbin(N/)
  /Library/Frameworks/Python.framework/Versions/3.14/bin(N/)
  $PNPM_HOME(N/)
  $HOME/.cargo/bin(N/)
  /Library/TeX/texbin(N/)
  $HOME/Scripts(N/)
  $HOME/scripts/python/pdf-tools(N/)
  $HOME/scripts/bash/system(N/)
  /Applications/PyCharm.app/Contents/MacOS(N/)
  $HOME/.antigravity/antigravity(N/)
  $HOME/.antigravity/antigravity/bin(N/)
  $HOME/.antigravity-ide/antigravity-ide/bin(N/)
  $path
  $HOME/.lmstudio/bin(N/)
  "$HOME/Library/Application Support/JetBrains/Toolbox/scripts"(N/)
  /Applications/Obsidian.app/Contents/MacOS(N/)
)
export PATH
