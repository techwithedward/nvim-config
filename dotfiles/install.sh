#!/bin/sh
# Recreate the home-directory symlinks for the dotfiles tracked in this repo.
set -eu

repo=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

ln -sfn "$repo/zshrc" "$HOME/.zshrc"
ln -sfn "$repo/zshenv" "$HOME/.zshenv"
mkdir -p "$HOME/.config/zsh"
ln -sfn "$repo/devops.zsh" "$HOME/.config/zsh/devops.zsh"
ln -sfn "$repo/tmux.conf" "$HOME/.tmux.conf"
mkdir -p "$HOME/.config"
ln -sfn "$repo/starship.toml" "$HOME/.config/starship.toml"

echo "Linked dotfiles:"
ls -l "$HOME/.zshrc" "$HOME/.zshenv" "$HOME/.config/zsh/devops.zsh" \
  "$HOME/.tmux.conf" "$HOME/.config/starship.toml"
