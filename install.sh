#!/usr/bin/env bash
set -euo pipefail

# ╔══════════════════════════════════════════════════╗
# ║  mocha-dotfiles installer                        ║
# ║  macOS terminal setup                             ║
# ╚══════════════════════════════════════════════════╝

BOLD='\033[1m'
DIM='\033[2m'
GREEN='\033[38;2;166;227;161m'
MAUVE='\033[38;2;203;166;247m'
RED='\033[38;2;243;139;168m'
YELLOW='\033[38;2;249;226;175m'
RESET='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info()  { printf "${GREEN}[+]${RESET} %s\n" "$1"; }
warn()  { printf "${YELLOW}[!]${RESET} %s\n" "$1"; }
error() { printf "${RED}[x]${RESET} %s\n" "$1"; exit 1; }

# ─── Pre-flight ──────────────────────────────────────

printf "\n${MAUVE}${BOLD}  mocha-dotfiles installer${RESET}\n"
printf "${DIM}  ─────────────────────────────────────────${RESET}\n\n"

# Check macOS
[[ "$(uname)" == "Darwin" ]] || error "This installer is for macOS only."

# ─── Homebrew ────────────────────────────────────────

if ! command -v brew &>/dev/null; then
    info "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    info "Homebrew found"
fi

# ─── Install Tools ───────────────────────────────────

info "Installing GUI apps..."
brew install --cask ghostty font-jetbrains-mono-nerd-font 2>/dev/null || true

info "Installing CLI tools..."
brew install starship tmux neovim fzf zoxide eza bat ripgrep fd lazygit direnv mise \
    zsh-autosuggestions zsh-syntax-highlighting 2>/dev/null || true

# ─── bat Catppuccin theme ────────────────────────────

info "Installing bat Catppuccin Mocha theme..."
BAT_THEME_DIR="$(bat --config-dir)/themes"
mkdir -p "$BAT_THEME_DIR"
curl -sLo "$BAT_THEME_DIR/Catppuccin Mocha.tmTheme" \
    "https://raw.githubusercontent.com/catppuccin/bat/main/themes/Catppuccin%20Mocha.tmTheme"
bat cache --build &>/dev/null

# ─── Backup Existing Configs ────────────────────────

BACKUP_DIR="$HOME/.config-backup/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"
info "Backing up existing configs to $BACKUP_DIR"

for f in ~/.zshrc ~/.tmux.conf ~/.config/ghostty/config ~/.config/starship.toml ~/.config/nvim/init.lua; do
    [[ -f "$f" ]] && cp "$f" "$BACKUP_DIR/" 2>/dev/null
done
[[ -d ~/.config/shell ]] && cp -r ~/.config/shell "$BACKUP_DIR/" 2>/dev/null

# ─── Install Configs ────────────────────────────────

info "Installing configuration files..."

# Create directories
mkdir -p ~/.config/ghostty ~/.config/nvim ~/.config/shell

# Copy configs
cp "$SCRIPT_DIR/ghostty/config"          ~/.config/ghostty/config
cp "$SCRIPT_DIR/starship/starship.toml"  ~/.config/starship.toml
cp "$SCRIPT_DIR/tmux/tmux.conf"          ~/.tmux.conf
cp "$SCRIPT_DIR/nvim/init.lua"           ~/.config/nvim/init.lua
cp "$SCRIPT_DIR/zsh/zshrc"              ~/.zshrc
cp "$SCRIPT_DIR/zsh/shell/"*.zsh         ~/.config/shell/

# ─── Notes Directory ────────────────────────────────

info "Creating notes directory structure..."
mkdir -p ~/Desktop/notes/{ideas,coding,claude,learning,scratch}

# ─── tmux Plugin Manager ────────────────────────────

if [[ ! -d ~/.tmux/plugins/tpm ]]; then
    info "Installing tmux plugin manager (TPM)..."
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

info "Installing tmux plugins..."
~/.tmux/plugins/tpm/bin/install_plugins &>/dev/null || true

# ─── Neovim Plugins ─────────────────────────────────

info "Installing Neovim plugins..."
nvim --headless "+Lazy! sync" +qa 2>/dev/null || true

# ─── Done ────────────────────────────────────────────

printf "\n${GREEN}${BOLD}  Setup complete!${RESET}\n\n"
printf "  ${DIM}Next steps:${RESET}\n"
printf "  ${GREEN}1.${RESET} If you use conda, run: ${BOLD}conda init zsh${RESET}\n"
printf "  ${GREEN}2.${RESET} Open ${BOLD}Ghostty${RESET} from /Applications\n"
printf "  ${GREEN}3.${RESET} Type ${BOLD}shell-help${RESET} to see all available commands\n"
printf "  ${GREEN}4.${RESET} Try ${BOLD}work${RESET} to launch a tmux workspace\n\n"
printf "  ${DIM}Your old configs were backed up to:${RESET}\n"
printf "  ${DIM}$BACKUP_DIR${RESET}\n\n"
