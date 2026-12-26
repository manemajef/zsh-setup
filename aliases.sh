# Aliases for zsh AND fish — one per line, `alias name='command'`. This file is the only
# place to add them (or run `adal name "command"`, in either shell).
#   zsh  sources it as is (zshrc).
#   fish turns each line into an abbreviation (~/.config/fish/conf.d/aliases.fish):
#        it expands as you type, so you see the real command before running it.
# Keep each command valid in both shells: plain commands, pipes, &&, "$(...)" are fine;
# zsh-only syntax goes in zshrc or plugins/ instead. Only `alias` lines are read by fish.

# ---------- git ----------
alias g='git'
alias ga='git add'
alias gc='git commit --verbose'
alias gcam='git commit --amend --no-edit'
alias gp='git push'
alias gco='git checkout'
alias gst='git status'
alias gd='git diff'
alias gl='git pull'
alias gb='git branch'
alias gcb='git checkout -b'
alias grmc='git rm --cached'
alias gmdev='git checkout main && git merge dev && git checkout dev'

# ---------- navigation ----------
alias desk='cd ~/Desktop'
alias dcs='cd ~/Documents'
alias dws='cd ~/Downloads'
alias TRASH='cd ~/Library/Mobile\ Documents/.Trash'
alias j='zoxide query -i'
alias zi='cd "$(zoxide query -i)"'

# ---------- editors / config ----------
alias vim='nvim'
alias ls='eza'
alias ltree='eza --tree'
alias nvconf='cd ~/.config/nvim && nvim'
alias fconf='cd ~/.config/fish && nvim'
alias vzsh='cd ~/.zsh && nvim'
alias zconf='cd && nvim ~/.zshrc'
alias ghstconf='cd ~/Library/Application\ Support/com.mitchellh.ghostty && nvim config'
alias lazyvim='NVIM_APPNAME=lazyvim nvim'
alias rawvim='NVIM_APPNAME=rawvim nvim'
alias kickvim='NVIM_APPNAME=kickvim nvim'
alias zprof='ZSH_PROFILE=1 zsh -l'

# ---------- apps ----------
alias charm='open -a PyCharm'
alias skim='open -a Skim'
alias r='radian'
alias cldr='claude --dangerously-skip-permissions'
alias mtau='python ~/Scripts/mv-tau/main.py'
alias texify='~/Scripts/md2tex/run-md2tex'
alias add-bg='~/Documents/Blender/scripts/qblox-white.sh'

# ---------- clipboard / conversion ----------
alias tmptex='cat ~/System/templates/he.tex | pbcopy'
alias cptex='cat ~/System/templates/he-header.tex | pbcopy'
alias m2typ='pbpaste | pandoc -f markdown -t typst | pbcopy'
alias m2tex='pbpaste | pandoc -f markdown -t latex | pbcopy'
alias md2dx='pbpaste | pandoc -f markdown -t docx | pbcopy'
alias soffice-convert='soffice --headless --convert-to'
alias p2v='ffmpeg -framerate 24 -pattern_type glob -i "*.png" -pix_fmt yuv420p out.mp4'
alias rp2v='ffmpeg -framerate 24 -pattern_type glob -i "*.png" -vf reverse -pix_fmt yuv420p reversed.mp4'

# ---------- system ----------
alias aspace='df -h / | tail -1 | awk "{print \$4}"'
alias clean-cache='sudo rm -rf /private/var/folders/*/*/X/*.code_sign_clone'
alias kill-marimo='pkill -f "marimo\._ipc\.launch_kernel"'
alias rm-blur='defaults write -g MPV8 -bool false'
alias add-blur='defaults delete -g MPV8'

# ---------- added with adal ----------
