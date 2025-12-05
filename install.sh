#!/usr/bin/env bash
set -e

echo "[install] Start dotfiles install"

# Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "[install] Install Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "[install] brew bundle"
brew bundle --file="./macos/Brewfile"

# znap (zsh-snap)
if [ ! -d "$HOME/.znap" ]; then
  echo "[install] Install znap (zsh-snap)"
  git clone --depth 1 https://github.com/marlonrichert/zsh-snap.git "$HOME/.znap"
fi

# bin 追加
mkdir -p "$HOME/bin"

# symlink
echo "[install] Run link.sh"
./link.sh

echo "[install] Done ✅"

