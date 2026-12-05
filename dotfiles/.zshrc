# --- 1. P10K INSTANT PROMPT (Must stay at the very top) ---
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- 2. SYSTEM & PATHS ---
# Homebrew for Apple Silicon
if [[ $(uname -m) == 'arm64' ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Antigravity & VS Code Paths
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
export EDITOR='vim'
export LANG=en_US.UTF-8

# --- 3. THE "COMPDEF" FIX (Load this BEFORE Antigravity/WezTerm calls) ---
autoload -Uz compinit
compinit -u

# --- 4. THEME & PROMPT ---
# Load Powerlevel10k theme
source $(brew --prefix)/share/powerlevel10k/powerlevel10k.zsh-theme
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# --- 5. SHELL INTEGRATIONS (Antigravity/WezTerm/Kiro) ---
# WezTerm Shell Integration (Fixes agent tracking)
if [[ "$TERM_PROGRAM" == "WezTerm" ]]; then
  source <(wezterm shell-completion --shell zsh)
fi

# Kiro Integration
[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"


# --- 6. PLUGINS (Order matters: Syntax Highlighting LAST) ---
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# --- 7. HISTORY & KEYBINDINGS ---
HISTFILE=$HOME/.zhistory
SAVEHIST=5000
HISTSIZE=5000
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# --- 8. ALIASES & FUNCTIONS ---
# Eza (better ls)
alias ls="eza --icons=always"
alias ll="eza --icons=always -la"
alias lt="eza --icons=always --tree"
alias cd="z"

# Navigation & System
alias zshconfig="$EDITOR ~/.zshrc"
alias ..="cd .."
alias ...="cd ../.."
alias brewup="brew update && brew upgrade && brew cleanup"
alias ip="curl -s https://api.ipify.org"

# Git Aliases
alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gl="git pull"

# Functions
mkcd() {
  mkdir -p "$1" && cd "$1"
}
alias setup-claude='~/antigravity_workspace/setup_claude_first/setup-claude.sh'


. "$HOME/.local/bin/env"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"


# Added by Antigravity IDE
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions

# Zoxide for better cd (must stay last)
eval "$(zoxide init zsh)"
