#!/usr/bin/env bash
# Installs the Arch packages my dotfiles need. Safe to run twice.
set -eu

for package in i3-wm i3blocks i3status polybar kitty rofi fish btop cava neovim vim fzf ripgrep fd eza zoxide bat git-delta starship yazi ttf-jetbrains-mono-nerd; do
    # pacman -Qq exits non-zero when the package is missing.
    if pacman -Qq "$package" > /dev/null 2>&1; then
        echo "already installed: $package"
        continue
    fi

    sudo pacman -S --needed --noconfirm "$package"
done

# Use delta as git's pager, like on Windows.
git config --global core.pager delta

# Without this the Nerd Font glyphs stay as boxes until you log in again.
fc-cache -fv
read -r -p "Press Enter to close..."
