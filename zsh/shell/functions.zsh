# ─── Helper Functions ─────────────────────────────────

# Fuzzy-pick a project from ~/Desktop and open in VS Code
codepick() {
    local project
    project=$(fd --max-depth 1 --type d . ~/Desktop | fzf --prompt="  Open in VS Code: " --preview "eza --icons --tree --level=1 {}")
    [[ -n "$project" ]] && code "$project"
}

# Fuzzy-pick a project from ~/Desktop and create/attach tmux session
tmuxpick() {
    local project dir_name
    project=$(fd --max-depth 1 --type d . ~/Desktop | fzf --prompt="  Tmux session: " --preview "eza --icons --tree --level=1 {}")
    [[ -z "$project" ]] && return 1
    dir_name=$(basename "$project")
    if tmux has-session -t "$dir_name" 2>/dev/null; then
        tmux attach-session -t "$dir_name"
    else
        tmux new-session -d -s "$dir_name" -c "$project"
        tmux attach-session -t "$dir_name"
    fi
}

# Create a new project directory with basic structure
mkproject() {
    local name="${1:?Usage: mkproject <name>}"
    local dir="$HOME/Desktop/$name"
    mkdir -p "$dir"/{src,tests,docs}
    echo "# $name" > "$dir/README.md"
    cd "$dir" || { echo "Failed to cd into $dir"; return 1; }
    git init
    echo "Project created at $dir"
}
