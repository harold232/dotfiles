#!/usr/bin/env bash
# ==============================================================================
# Dotfiles Installer (Multiplatform: Linux & macOS)
# Author: Harold Aquino
# ==============================================================================

set -e

# Colors
C_RESET="\033[0m"
C_BOLD="\033[1m"
C_GREEN="\033[38;2;184;224;210m"   # Zen Mint (#b8e0d2)
C_BLUE="\033[38;2;182;208;226m"    # Ice Blue (#b6d0e2)
C_PINK="\033[38;2;242;184;198m"    # Soft Pink (#f2b8c6)
C_YELLOW="\033[38;2;234;214;168m"  # Vanilla (#ead6a8)
C_MUTED="\033[38;2;123;120;145m"   # Muted (#7b7891)

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

echo -e "${C_BLUE}${C_BOLD}"
cat << "EOF"
  ____        _    __ _ _           
 |  _ \  ___ | |_ / _(_) | ___  ___ 
 | | | |/ _ \| __| |_| | |/ _ \/ __|
 | |_| | (_) | |_|  _| | |  __/\__ \
 |____/ \___/ \__|_| |_|_|\___||___/
EOF
echo -e "${C_RESET}${C_MUTED}Space Gray & Pastel Zen — Installer${C_RESET}\n"

# ------------------------------------------------------------------------------
# 1. Detect Operating System & Architecture
# ------------------------------------------------------------------------------
OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
  Linux*)
    PLATFORM="Linux"
    ;;
  Darwin*)
    PLATFORM="macOS"
    ;;
  *)
    PLATFORM="Unknown"
    ;;
esac

echo -e "${C_GREEN}✓${C_RESET} Detected OS: ${C_BOLD}${PLATFORM} (${ARCH})${C_RESET}"

# ------------------------------------------------------------------------------
# 2. Symlink Helper with Automatic Backup
# ------------------------------------------------------------------------------
link_config() {
  local src="$1"
  local dest="$2"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo -e "  ${C_MUTED}→ ${dest} already linked.${C_RESET}"
    return 0
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="${dest}.bak.${TIMESTAMP}"
    echo -e "  ${C_YELLOW}⚠ Backing up existing ${dest} to ${backup}${C_RESET}"
    mv "$dest" "$backup"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -sfn "$src" "$dest"
  echo -e "  ${C_GREEN}✓ Linked:${C_RESET} ${dest} → ${src}"
}

# ------------------------------------------------------------------------------
# 3. Create Symlinks
# ------------------------------------------------------------------------------
echo -e "\n${C_BOLD}Linking configuration files...${C_RESET}"

# Ghostty
link_config "${DOTFILES_DIR}/ghostty/.config" "${HOME}/.config/ghostty"

# Neovim
link_config "${DOTFILES_DIR}/nvim" "${HOME}/.config/nvim"

# Starship
link_config "${DOTFILES_DIR}/starship/.config/starship.toml" "${HOME}/.config/starship.toml"

# Zsh
link_config "${DOTFILES_DIR}/zsh/.zshrc" "${HOME}/.zshrc"

# Qutebrowser
link_config "${DOTFILES_DIR}/qutebrowser/.config/qutebrowser" "${HOME}/.config/qutebrowser"

# MySQL CLI Silent Wrapper (suppresses password warning for Dadbod)
chmod +x "${DOTFILES_DIR}/bin/mysql"
link_config "${DOTFILES_DIR}/bin/mysql" "${HOME}/.local/bin/mysql"

# Git & Delta
link_config "${DOTFILES_DIR}/git/.gitconfig" "${HOME}/.gitconfig"
link_config "${DOTFILES_DIR}/git/.config/git/delta.gitconfig" "${HOME}/.config/git/delta.gitconfig"

# Herdr
link_config "${DOTFILES_DIR}/herdr/.config/herdr/config.toml" "${HOME}/.config/herdr/config.toml"

# ------------------------------------------------------------------------------
# 4. Environment Sanity Check
# ------------------------------------------------------------------------------
echo -e "\n${C_BOLD}Checking essential tooling...${C_RESET}"

check_tool() {
  local tool="$1"
  local desc="$2"
  if command -v "$tool" >/dev/null 2>&1; then
    echo -e "  ${C_GREEN}✓${C_RESET} ${tool} is installed (${desc})"
  else
    echo -e "  ${C_PINK}✗${C_RESET} ${tool} is missing (${desc})"
    MISSING_TOOLS+=("$tool")
  fi
}

MISSING_TOOLS=()
check_tool "zsh" "Default Shell"
check_tool "nvim" "Neovim 0.10+"
check_tool "starship" "Prompt"
check_tool "ghostty" "Terminal Emulator"
check_tool "git" "Version Control"
check_tool "fzf" "Fuzzy Finder"
check_tool "rg" "Ripgrep"
check_tool "fx" "Interactive JSON Viewer"
check_tool "delta" "Git Diff Pager"
check_tool "gitleaks" "Secret Scanner"
check_tool "pre-commit" "Git Hook Runner"
check_tool "gwq" "Git Worktree Manager"
check_tool "herdr" "Terminal Multiplexer"

# ------------------------------------------------------------------------------
# 5. Recommendations
# ------------------------------------------------------------------------------
if [ ${#MISSING_TOOLS[@]} -gt 0 ]; then
  echo -e "\n${C_YELLOW}${C_BOLD}Notice:${C_RESET} Some recommended tools are missing."
  if [ "$PLATFORM" = "macOS" ]; then
    echo -e "On macOS, install them with Homebrew:"
    echo -e "  ${C_BLUE}brew install git zsh neovim ghostty starship fzf ripgrep fx${C_RESET}"
  else
    echo -e "On Ubuntu/Debian, install with:"
    echo -e "  ${C_BLUE}sudo apt install git zsh neovim fzf ripgrep && brew install starship fx${C_RESET}"
  fi
fi

echo -e "\n${C_GREEN}${C_BOLD}Done!${C_RESET} Your dotfiles are ready to go on ${PLATFORM}."
echo -e "Restart your terminal or run: ${C_BLUE}source ~/.zshrc${C_RESET}\n"
