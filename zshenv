# zshenv — read by EVERY zsh (scripts, agents, terminals). Keep it tiny.
# ~/.zshenv is a symlink to this file.

# A top-level shell that is neither login nor interactive (e.g. started by an app)
# still gets the login environment (brew + PATH).
if [[ $SHLVL -eq 1 && ! -o login && -s $HOME/.zprofile ]]; then
  source $HOME/.zprofile
fi
