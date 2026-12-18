#!/usr/bin/env bash
# Links my Linux dotfiles into $HOME.
set -eu

scripts="$(cd "$(dirname "$0")" && pwd)"
repo="$(dirname "$scripts")"

link() {
    local src="$1"
    local target="$2"

    # Move real files out of the way, never delete your work.
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$target.bak"
        echo "backed up $target -> $target.bak"
    fi

    mkdir -p "$(dirname "$target")"
    ln -sfn "$src" "$target"
    echo "linked $target -> $src"
}

mkdir -p "$HOME/.config"

# Files that sit directly in $HOME.
link "$repo/.bashrc" "$HOME/.bashrc"
link "$repo/.xinitrc" "$HOME/.xinitrc"

# App config folders.
for folder in alacritty btop cava i3 polybar rofi; do
    link "$repo/.config/$folder" "$HOME/.config/$folder"
done

# VSCodium: the Linux settings, which have no Windows-only keys.
link "$repo/.config/VSCodium/User/settings.json" "$HOME/.config/VSCodium/User/settings.json"
read -r -p "Press Enter to close..."
