#!/usr/bin/env bash

set -e

DOTFILES_DIR="$HOME/dotfiles"

backup_and_link () {
  src="$1"
  dst="$2"

  if [ -L "$dst" ]; then
    echo "[link] Symlink already exists: $dst -> $(readlink "$dst")"
    return
  fi

  if [ -e "$dst" ]; then
    backup="${dst}.backup.$(date +%Y%m%d%H%M%S)"
    echo "[link] Backup existing file: $dst -> $backup"
    mv "$dst" "$backup"
  fi

  ln -s "$src" "$dst"
  echo "[link] Linked: $src -> $dst"
}

echo "[link] Start linking"

# zsh
backup_and_link "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"

# starship
mkdir -p "$HOME/.config"
backup_and_link "$DOTFILES_DIR/starship/starship.toml" "$HOME/.config/starship.toml"

# git
backup_and_link "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"

# vimrc
backup_and_link "$DOTFILES_DIR/vim/.vimrc" "$HOME/.vimrc"

echo "[link] Done ✅"

