#!/usr/bin/env bash

ln -sf ~/dotfiles/zsh/.zshrc ~/.zshrc
ln -sf ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf

mkdir -p ~/.config
ln -sf ~/dotfiles/nvim/.config/nvim ~/.config/nvim

echo "Dotfiles linked."
