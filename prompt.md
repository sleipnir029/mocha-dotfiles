# The Prompt

Give this prompt to [Claude Code](https://claude.ai/claude-code) to build this terminal setup on your machine. Claude Code will explore your system, install tools, and write all configs automatically.

## Before Running

Customize these parts of the prompt to match your setup:

| Placeholder | What to change |
|-------------|---------------|
| `~/Desktop` | Your preferred project directory |
| `conda` | Your Python env manager (or remove if not using conda) |
| `VS Code` | Your editor (or remove if terminal-only) |
| Workspace names (`work`, `ai`, `data`, `side`, `game`, `notes`) | Rename to match your workflow |

## The Prompt

Copy everything between the lines below and paste it into Claude Code:

---

```
You are a senior macOS terminal environment engineer, workflow architect, and dotfiles designer.

I want you to design and implement a polished macOS terminal setup for me that combines:
- beautiful aesthetics
- practical productivity
- strong compatibility
- hybrid tmux workspaces
- VS Code + Claude Code workflow
- room to grow into Neovim

My machine and preferences:
- macOS on Apple Silicon
- shell: zsh only
- terminal emulator: Ghostty
- projects live in ~/Desktop
- Python environment manager: conda
- I use VS Code extensively as my main editor
- I want Claude Code to be a core part of the workflow
- I want Neovim included in a beginner-friendly way because I want to learn it gradually
- I do NOT want tmux forced on every terminal launch
- I DO want hybrid tmux sessions: normal shell by default, but easy commands that create/attach to named tmux workspaces
- I want a command that acts like a built-in help dashboard and shows what I can do inside the shell
- I want the terminal to feel so good visually that I enjoy spending time in it

Design goals:
1. Use Catppuccin Mocha theme everywhere (Ghostty, Starship, tmux, Neovim, fzf, bat)
2. Use JetBrainsMono Nerd Font
3. Keep Ghostty translucent with tasteful padding and macOS polish
4. Use Starship for a clean but informative prompt
5. Use tmux for persistent project workspaces, but only when explicitly launched
6. Include beginner-friendly Neovim (no LSP yet, just theme + treesitter + telescope + file explorer + comments + autopairs)
7. Keep the setup modular — move shell logic into ~/.config/shell/*.zsh instead of one giant .zshrc
8. Include: fzf, zoxide, eza, bat, ripgrep, fd, lazygit, direnv, mise, conda integration
9. Include tmux workspace launchers: work, ai, data, side, game, notes — each with named windows
10. Include a shell-help command that prints a color-coded categorized dashboard of all commands
11. Include notes workflow (note, note new, note idea, note search, note today)
12. Include VS Code helpers (codepick: fzf project picker, tmuxpick: fzf tmux session launcher)
13. Guard all tool initializations so a missing tool won't break shell startup
14. Handle nested tmux gracefully (switch-client inside tmux, attach outside)
15. Avoid overengineering. Reliable defaults. Beautiful but not fragile.

Install everything via Homebrew. Write all config files. Test that the shell loads cleanly.
```

---

## Flavor Variants

Want a different look? Replace "Catppuccin Mocha" in the prompt with one of these:

| Theme | Vibe | Change in prompt |
|-------|------|-----------------|
| **Catppuccin Latte** | Light, pastel, clean | Replace "Mocha" with "Latte" everywhere |
| **Catppuccin Frappe** | Medium dark, muted | Replace "Mocha" with "Frappe" |
| **Catppuccin Macchiato** | Darker, slightly blue | Replace "Mocha" with "Macchiato" |
| **Tokyo Night** | Deep blue, neon accents | Replace "Catppuccin Mocha" with "Tokyo Night" |
| **Gruvbox Dark** | Warm, retro, earthy | Replace "Catppuccin Mocha" with "Gruvbox Dark" |
| **Nord** | Cool, arctic blue | Replace "Catppuccin Mocha" with "Nord" |
| **Dracula** | Purple, high contrast | Replace "Catppuccin Mocha" with "Dracula" |
| **Rose Pine** | Muted, elegant pinks | Replace "Catppuccin Mocha" with "Rose Pine" |

Claude Code will adapt all tool configs (Ghostty palette, Starship colors, tmux theme, Neovim colorscheme, fzf colors, bat theme) to match your chosen theme automatically.

## What You Can Add to the Prompt

Extend the setup by adding these lines:

```
# For Python LSP in Neovim:
- Include LSP support in Neovim with pyright via mason.nvim

# For Node.js development:
- I also do Node.js/TypeScript development, include relevant tools

# For Docker workflows:
- I use Docker extensively, include lazydocker and relevant aliases

# For SSH/remote work:
- I frequently SSH into remote servers, include SSH helpers

# For a different project directory:
- My projects live in ~/code instead of ~/Desktop
```
