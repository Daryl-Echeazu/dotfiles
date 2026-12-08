# zsh config. Lives in ~/dotfiles/zsh (linked here by GNU Stow); changes push to GitHub hourly.

export PATH="$HOME/.local/bin:$PATH"
export EDITOR="nano"

# --- History: big, shared across terminals, no duplicates ---------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY INC_APPEND_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt AUTO_CD INTERACTIVE_COMMENTS

# --- Completion: tab menu, case-insensitive --------------------------------------
autoload -Uz compinit
compinit -C
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# --- Tools (brew install starship zoxide fzf eza zsh-autosuggestions zsh-syntax-highlighting)
BREW="/opt/homebrew"
eval "$(starship init zsh)"                 # prompt (config: ~/.config/starship.toml)
eval "$(zoxide init zsh --cmd cd)"          # `cd proj` jumps to the dir you use most that matches "proj"
source <(fzf --zsh)                         # ctrl-r fuzzy history, ctrl-t fuzzy file picker
source "$BREW/share/zsh-autosuggestions/zsh-autosuggestions.zsh"        # ghost text from history; right arrow accepts
source "$BREW/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" # must stay last

export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border"

# --- Aliases ---------------------------------------------------------------------
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons --group-directories-first'
alias ..='cd ..'
alias ...='cd ../..'

alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'

alias dot='cd ~/dotfiles'
alias proj='cd ~/Projects'
alias vault='cd "$HOME/Library/Mobile Documents/com~apple~CloudDocs/Daryl'"'"'s Organization Environment"'
alias sync-dotfiles='bash ~/dotfiles/scripts/sync.sh'
alias aero-reload='aerospace reload-config'
alias reload='exec zsh'
alias py='python3'
alias venv='python3 -m venv .venv && source .venv/bin/activate'
alias act='source .venv/bin/activate'
