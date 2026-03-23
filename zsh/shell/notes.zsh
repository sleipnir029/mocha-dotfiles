# ─── Notes Workflow ───────────────────────────────────
# Notes live in ~/Desktop/notes/ with subdirs:
#   ideas/  coding/  claude/  learning/  scratch/

NOTES_DIR="$HOME/Desktop/notes"

note() {
    case "${1:-}" in
        "")
            # No args: open notes dir in nvim
            nvim "$NOTES_DIR"
            ;;
        new)
            # note new <name> — create timestamped note
            local name="${2:?Usage: note new <name>}"
            local date_prefix=$(date +%Y-%m-%d)
            local filepath="$NOTES_DIR/${date_prefix}-${name}.md"
            printf "# %s\n\n_Created: %s_\n\n" "$name" "$(date '+%Y-%m-%d %H:%M')" > "$filepath"
            nvim "$filepath"
            ;;
        idea)
            # note idea — quick idea capture
            local date_prefix=$(date +%Y-%m-%d-%H%M)
            local filepath="$NOTES_DIR/ideas/${date_prefix}-idea.md"
            mkdir -p "$NOTES_DIR/ideas"
            printf "# Idea — %s\n\n" "$(date '+%Y-%m-%d %H:%M')" > "$filepath"
            nvim "$filepath"
            ;;
        search)
            # note search <term> — fuzzy search notes
            local term="${2:?Usage: note search <term>}"
            local result
            result=$(rg --files-with-matches --no-messages "$term" "$NOTES_DIR" | \
                fzf --preview "bat --color=always {}" \
                    --preview-window=right:60% \
                    --prompt="  Notes matching '$term': ")
            [[ -n "$result" ]] && nvim "$result"
            ;;
        today)
            # note today — daily scratch note
            local today=$(date +%Y-%m-%d)
            local filepath="$NOTES_DIR/scratch/${today}-daily.md"
            mkdir -p "$NOTES_DIR/scratch"
            if [[ ! -f "$filepath" ]]; then
                printf "# Daily Note — %s\n\n## Tasks\n\n- [ ] \n\n## Notes\n\n" "$today" > "$filepath"
            fi
            nvim "$filepath"
            ;;
        *)
            echo "Usage: note [new <name> | idea | search <term> | today]"
            ;;
    esac
}
