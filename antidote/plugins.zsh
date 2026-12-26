fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/sindresorhus/pure" )
source "$HOME/.zsh/antidote/.antidote-plugins/sindresorhus/pure/pure.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/romkatv/zsh-defer" )
source "$HOME/.zsh/antidote/.antidote-plugins/romkatv/zsh-defer/zsh-defer.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/environment" )
source "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/environment/environment.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/history" )
source "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/history/history.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/editor" )
source "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/editor/editor.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/completion" )
source "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/completion/completion.plugin.zsh"
if ! (( $+functions[zsh-defer] )); then
  fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/romkatv/zsh-defer" )
  source "$HOME/.zsh/antidote/.antidote-plugins/romkatv/zsh-defer/zsh-defer.plugin.zsh"
fi
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/directory" )
zsh-defer source "$HOME/.zsh/antidote/.antidote-plugins/mattmc3/zephyr/plugins/directory/directory.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/zsh-users/zsh-autosuggestions" )
zsh-defer source "$HOME/.zsh/antidote/.antidote-plugins/zsh-users/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
fpath+=( "$HOME/.zsh/antidote/.antidote-plugins/zdharma-continuum/fast-syntax-highlighting" )
zsh-defer source "$HOME/.zsh/antidote/.antidote-plugins/zdharma-continuum/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"
export PATH="$HOME/.zsh/antidote/.antidote-plugins/romkatv/zsh-bench:$PATH"
