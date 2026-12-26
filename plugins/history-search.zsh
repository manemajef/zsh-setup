# history-search — Up/Down: earlier commands that start with what you typed, put right on
# the line (no list). With atuin, commands you ran in this folder come first (newest
# first), then the rest of your history. On an empty line Up is the plain previous
# command, as before. Without atuin (or in agent shells) it's zsh's own prefix search.
# Loaded after zephyr's editor plugin, which resets all key bindings when it loads.

typeset -ga _hs_matches
typeset -g _hs_prefix= _hs_mode= _hs_pos=0

# Fill _hs_matches for _hs_prefix: this folder first, then everywhere; newest first, once each.
_hs_fetch() {
  local -a q=(--cmd-only --print0 --search-mode prefix --limit 300 -- "$_hs_prefix")
  local -a here=("${(@0)$(atuin search --filter-mode directory $q 2>/dev/null)}")
  local -a anywhere=("${(@0)$(atuin search --filter-mode global $q 2>/dev/null)}")
  local -aU all=("${(@Oa)here}" "${(@Oa)anywhere}")   # atuin prints oldest first; -U drops repeats
  all=("${(@)all:#}")                                  # drop empty entries
  _hs_matches=("${(@)all:#${(b)_hs_prefix}}")          # and what you already typed
}

# zsh's own prefix search, using the first $#_hs_prefix characters as the prefix
_hs_zsh() {
  CURSOR=$#_hs_prefix
  zle history-beginning-search-$1
  CURSOR=$#BUFFER
}

history-search-up() {
  if [[ $LBUFFER == *$'\n'* ]]; then zle up-line-or-history; return; fi   # multi-line edit
  if [[ $LASTWIDGET != history-search-(up|down) ]]; then                 # a new search
    _hs_prefix=$BUFFER _hs_pos=0 _hs_mode=zsh _hs_matches=()
    if [[ -n $BUFFER && -n $ATUIN_SESSION ]] && (( $+commands[atuin] )); then
      _hs_fetch; (( $#_hs_matches )) && _hs_mode=atuin
    fi
  fi
  if [[ $_hs_mode == zsh ]]; then _hs_zsh backward; return; fi
  if (( _hs_pos < $#_hs_matches )); then
    (( _hs_pos++ )); BUFFER=$_hs_matches[_hs_pos]; CURSOR=$#BUFFER
  else
    zle beep
  fi
}

history-search-down() {
  if [[ $RBUFFER == *$'\n'* ]]; then zle down-line-or-history; return; fi
  if [[ $LASTWIDGET != history-search-(up|down) ]]; then
    _hs_prefix=$BUFFER _hs_mode=zsh                 # Down without a search: zsh's forward search
  fi
  if [[ $_hs_mode == zsh ]]; then _hs_zsh forward; return; fi
  if (( _hs_pos > 1 )); then
    (( _hs_pos-- )); BUFFER=$_hs_matches[_hs_pos]
  else
    _hs_pos=0; BUFFER=$_hs_prefix                   # back to what you typed
  fi
  CURSOR=$#BUFFER
}

zle -N history-search-up
zle -N history-search-down
bindkey -M emacs '^[[A' history-search-up     # Up (normal mode)
bindkey -M emacs '^[OA' history-search-up     # Up (application mode)
bindkey -M emacs '^[[B' history-search-down   # Down
bindkey -M emacs '^[OB' history-search-down

# Grey suggestions: clear them when Up/Down replace the line, like zsh's own history widgets
zsh-defer -c 'ZSH_AUTOSUGGEST_CLEAR_WIDGETS+=(history-search-up history-search-down)'
