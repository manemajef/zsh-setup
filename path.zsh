# All PATH entries in one place. (N/) drops directories that don't exist;
# `typeset -U` keeps each entry once even if ~/.zprofile or an installer adds it again.
typeset -gU path

export PNPM_HOME="$HOME/Library/pnpm"

path=(
  $HOME/.local/bin(N/)
  $HOME/bin(N/)
  /opt/homebrew/bin(N/)
  /opt/homebrew/sbin(N/)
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
)
export PATH
