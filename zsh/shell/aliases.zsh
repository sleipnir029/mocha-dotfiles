# ─── Aliases ──────────────────────────────────────────

# File listing (eza)
alias ls="eza --icons=always --group-directories-first"
alias ll="eza -la --icons=always --group-directories-first"
alias la="eza -a --icons=always --group-directories-first"
alias lt="eza --tree --level=2 --icons=always"

# File operations
alias cat="bat"
alias grep="rg"
alias find="fd"

# Editors and tools
alias v="nvim"
alias lg="lazygit"
alias c="code ."
alias cl="claude"

# Navigation
alias cd="z"
alias ..="z .."
alias ...="z ../.."

# Git shortcuts (lazygit handles complex operations)
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git log --oneline --graph -15"
alias gd="git diff"

# Quick config editing
alias zshconfig="nvim ~/.zshrc"
alias tmuxconfig="nvim ~/.tmux.conf"
alias nvimconfig="nvim ~/.config/nvim/init.lua"
