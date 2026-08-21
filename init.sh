#!/usr/bin/env bash
set -e

OS="$(uname -s)"

install_mac() {
  echo "==> macOS setup"
  if ! command -v brew &>/dev/null; then
    echo "Homebrew not found. Install it from https://brew.sh first."
    exit 1
  fi

  brew install neovim fzf fd ripgrep lua-jsregexp go
  if ! command -v node &>/dev/null; then
    brew install node
  fi
  npm install -g tree-sitter-cli

  echo "==> Installing FiraCode Nerd Font"
  brew install --cask font-fira-code-nerd-font
  echo "    Set it in your terminal: FiraCode Nerd Font Mono"
}

install_ubuntu() {
  echo "==> Ubuntu setup"
  sudo apt update
  sudo apt install -y neovim git ripgrep fzf fd-find golang-go
  if ! command -v node &>/dev/null; then
    sudo apt install -y nodejs npm
  fi

  echo "==> Installing tree-sitter-cli"
  npm install -g tree-sitter-cli

  echo "==> Installing lua-jsregexp"
  sudo apt install -y liblua5.1-0-dev
  git clone https://github.com/MunifTanjim/lua-jsregexp /tmp/lua-jsregexp
  make -C /tmp/lua-jsregexp install

  echo "==> Installing FiraCode Nerd Font"
  mkdir -p ~/.local/share/fonts
  curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.tar.xz" \
    | tar -xJ -C ~/.local/share/fonts
  fc-cache -fv
}

if [ "$OS" = "Darwin" ]; then
  install_mac
elif [ "$OS" = "Linux" ]; then
  install_ubuntu
else
  echo "Unsupported OS: $OS"
  exit 1
fi

echo ""
echo "==> Done. Launch nvim — Mason will auto-install LSP servers on first open."
echo "    rust_analyzer: rustup component add rust-analyzer (not via Mason)"
