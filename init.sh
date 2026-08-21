#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/trongbang86/nvim-lite.git"
CONFIG_DIR="${HOME}/.config/nvim"

install_config() {
  mkdir -p "$(dirname "$CONFIG_DIR")"
  if [ -d "$CONFIG_DIR/.git" ]; then
    echo "==> Config already cloned at $CONFIG_DIR"
  elif [ -e "$CONFIG_DIR" ] && [ -n "$(ls -A "$CONFIG_DIR" 2>/dev/null)" ]; then
    echo "Refusing to overwrite existing non-empty directory: $CONFIG_DIR" >&2
    exit 1
  else
    rmdir "$CONFIG_DIR" 2>/dev/null || true
    git clone "$REPO_URL" "$CONFIG_DIR"
  fi
}

install_mac() {
  echo "==> macOS setup"
  if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew not found. Install it from https://brew.sh first." >&2
    exit 1
  fi
  brew install git neovim fzf fd ripgrep go node tree-sitter-cli
  brew install --cask font-jetbrains-mono-nerd-font
  install_config
}

install_ubuntu() {
  echo "==> Ubuntu setup"
  if ! command -v apt-get >/dev/null 2>&1; then
    echo "This Linux installer currently supports Ubuntu/apt only." >&2
    exit 1
  fi

  sudo apt-get update
  sudo apt-get install -y git curl ca-certificates ripgrep fzf fd-find golang-go nodejs npm build-essential fontconfig xz-utils

  local machine archive install_dir
  machine="$(uname -m)"
  case "$machine" in
    x86_64) archive="nvim-linux-x86_64.tar.gz" ;;
    aarch64|arm64) archive="nvim-linux-arm64.tar.gz" ;;
    *) echo "Unsupported CPU architecture: $machine" >&2; exit 1 ;;
  esac
  install_dir="/opt/${archive%.tar.gz}"
  curl -fL "https://github.com/neovim/neovim/releases/latest/download/$archive" -o "/tmp/$archive"
  sudo rm -rf "$install_dir"
  sudo tar -C /opt -xzf "/tmp/$archive"
  sudo ln -sf "$install_dir/bin/nvim" /usr/local/bin/nvim

  # Newer prebuilt releases require glibc 2.39 and do not run on Ubuntu 22.04.
  npm install -g tree-sitter-cli@0.25.10

  mkdir -p "$HOME/.local/share/fonts"
  curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" \
    | tar -xJ -C "$HOME/.local/share/fonts"
  fc-cache -f

  # Select the installed font for the active GNOME Terminal profile when
  # running in a desktop session. Other terminals must select it manually.
  if command -v gsettings >/dev/null 2>&1; then
    local profile_id profile_path
    profile_id="$(gsettings get org.gnome.Terminal.ProfilesList default 2>/dev/null | tr -d "'" || true)"
    if [ -n "$profile_id" ]; then
      profile_path="/org/gnome/terminal/legacy/profiles:/:${profile_id}/"
      gsettings set "org.gnome.Terminal.Legacy.Profile:${profile_path}" use-system-font false 2>/dev/null || true
      gsettings set "org.gnome.Terminal.Legacy.Profile:${profile_path}" font "JetBrainsMono Nerd Font Mono 15" 2>/dev/null || true
    fi
  fi
  install_config
}

case "$(uname -s)" in
  Darwin) platform="macOS"; install_mac ;;
  Linux) platform="Ubuntu"; install_ubuntu ;;
  *) echo "Unsupported OS. On Windows, run init.ps1 in PowerShell." >&2; exit 1 ;;
esac

echo
echo "==> Done. Config: $CONFIG_DIR"
echo
echo "Manual steps:"
if [ "$platform" = "macOS" ]; then
  echo "  1. Set your terminal font to 'JetBrainsMono Nerd Font Mono'."
else
  echo "  1. Open a new terminal. If icons appear as boxes, set its font to"
  echo "     'JetBrainsMono Nerd Font Mono' (GNOME Terminal was configured automatically)."
fi
echo "  2. Run: nvim"
echo "  3. Leave Neovim open while plugins, Treesitter parsers, and Mason tools install."
echo "     Run :Mason inside Neovim to check LSP installation progress."
echo "  4. Optional Rust support: rustup component add rust-analyzer"
