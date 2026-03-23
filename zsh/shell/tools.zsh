# ─── Tool Initializations ────────────────────────────
# Order matters: syntax-highlighting must be near-last, starship must be last
# All inits are guarded so a missing tool won't break shell startup

# Environment
export BAT_THEME="Catppuccin Mocha"
export EDITOR="nvim"
export VISUAL="nvim"

# fzf (fuzzy finder)
if command -v fzf &>/dev/null; then
    source <(fzf --zsh)
    export FZF_DEFAULT_OPTS=" \
        --height 40% --layout=reverse --border \
        --color=dark,fg:#cdd6f4,bg:#1e1e2e,hl:#cba6f7,fg+:#cdd6f4,bg+:#313244,hl+:#cba6f7,\
info:#89b4fa,prompt:#cba6f7,pointer:#f38ba8,marker:#a6e3a1,spinner:#89b4fa,header:#89b4fa"
    export FZF_DEFAULT_COMMAND="fd --type f --hidden --follow --exclude .git"
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"
    export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window=down:3:hidden:wrap --bind '?:toggle-preview'"
fi

# zoxide (smart cd)
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"

# direnv (per-directory environments)
command -v direnv &>/dev/null && eval "$(direnv hook zsh)"

# mise (tool version manager)
command -v mise &>/dev/null && eval "$(mise activate zsh)"

# rbenv (Ruby version manager)
if command -v rbenv &>/dev/null; then
    export RBENV_ROOT="$HOME/.rbenv"
    export PATH="$RBENV_ROOT/bin:$PATH"
    eval "$(rbenv init - zsh)"
fi

# zsh-autosuggestions
[[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# zsh-syntax-highlighting (MUST be sourced after all other plugins)
[[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Starship prompt (MUST be last)
command -v starship &>/dev/null && eval "$(starship init zsh)"
