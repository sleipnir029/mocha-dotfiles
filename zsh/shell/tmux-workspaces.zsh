# ─── Tmux Workspace Launchers ────────────────────────
# Usage: work [dir], ai [dir], data [dir], side [dir], game [dir], notes
# If session exists → attach/switch. If not → create with layout.
# Safe to call from inside or outside tmux.

# Helper: attach or switch to session if it exists
_tmux_workspace() {
    local session_name="$1"
    if tmux has-session -t "$session_name" 2>/dev/null; then
        if [[ -n "$TMUX" ]]; then
            tmux switch-client -t "$session_name"
        else
            tmux attach-session -t "$session_name"
        fi
        return 0
    fi
    return 1
}

# Helper: connect to session (attach or switch depending on context)
_tmux_connect() {
    local session_name="$1"
    if [[ -n "$TMUX" ]]; then
        tmux switch-client -t "$session_name"
    else
        tmux attach-session -t "$session_name"
    fi
}

# work: Claude Code + shell | lazygit | general shell
work() {
    local dir="${1:-$HOME/Desktop}"
    _tmux_workspace "work" && return

    tmux new-session -d -s "work" -n "code" -c "$dir"
    tmux send-keys -t "work:code" "claude" Enter
    tmux split-window -h -t "work:code" -c "$dir" -p 40

    tmux new-window -t "work" -n "git" -c "$dir"
    tmux send-keys -t "work:git" "lazygit" Enter

    tmux new-window -t "work" -n "edit" -c "$dir"

    tmux select-window -t "work:code"
    _tmux_connect "work"
}

# ai: Claude fullscreen | Python lab + shell | lazygit
ai() {
    local dir="${1:-$HOME/Desktop}"
    _tmux_workspace "ai" && return

    tmux new-session -d -s "ai" -n "claude" -c "$dir"
    tmux send-keys -t "ai:claude" "claude" Enter

    tmux new-window -t "ai" -n "lab" -c "$dir"
    tmux split-window -h -t "ai:lab" -c "$dir" -p 40

    tmux new-window -t "ai" -n "git" -c "$dir"
    tmux send-keys -t "ai:git" "lazygit" Enter

    tmux select-window -t "ai:claude"
    _tmux_connect "ai"
}

# data: Analysis + file nav | Claude fullscreen | lazygit
data() {
    local dir="${1:-$HOME/Desktop}"
    _tmux_workspace "data" && return

    tmux new-session -d -s "data" -n "analysis" -c "$dir"
    tmux split-window -h -t "data:analysis" -c "$dir" -p 40

    tmux new-window -t "data" -n "claude" -c "$dir"
    tmux send-keys -t "data:claude" "claude" Enter

    tmux new-window -t "data" -n "git" -c "$dir"
    tmux send-keys -t "data:git" "lazygit" Enter

    tmux select-window -t "data:analysis"
    _tmux_connect "data"
}

# side: Claude + shell | build | lazygit
side() {
    local dir="${1:-$HOME/Desktop}"
    _tmux_workspace "side" && return

    tmux new-session -d -s "side" -n "code" -c "$dir"
    tmux send-keys -t "side:code" "claude" Enter
    tmux split-window -h -t "side:code" -c "$dir" -p 40

    tmux new-window -t "side" -n "build" -c "$dir"

    tmux new-window -t "side" -n "git" -c "$dir"
    tmux send-keys -t "side:git" "lazygit" Enter

    tmux select-window -t "side:code"
    _tmux_connect "side"
}

# game: same layout as side
game() {
    local dir="${1:-$HOME/Desktop}"
    _tmux_workspace "game" && return

    tmux new-session -d -s "game" -n "code" -c "$dir"
    tmux send-keys -t "game:code" "claude" Enter
    tmux split-window -h -t "game:code" -c "$dir" -p 40

    tmux new-window -t "game" -n "build" -c "$dir"

    tmux new-window -t "game" -n "git" -c "$dir"
    tmux send-keys -t "game:git" "lazygit" Enter

    tmux select-window -t "game:code"
    _tmux_connect "game"
}

# notes: nvim in notes dir | shell in notes dir
notes() {
    _tmux_workspace "notes" && return

    tmux new-session -d -s "notes" -n "write" -c "$HOME/Desktop/notes"
    tmux send-keys -t "notes:write" "nvim ." Enter

    tmux new-window -t "notes" -n "shell" -c "$HOME/Desktop/notes"

    tmux select-window -t "notes:write"
    _tmux_connect "notes"
}
