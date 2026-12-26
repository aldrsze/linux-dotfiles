#!/usr/bin/env bash
# Downloads and installs my Linux dotfiles into $HOME.
set -euo pipefail

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://github.com/aldrsze/linux-dotfiles/archive/refs/heads/main.tar.gz" | tar -xz -C "$tmp"
repo="$tmp/linux-dotfiles-main"

install_item() {
    local src="$1"
    local target="$2"

    if [ -e "$target" ] || [ -L "$target" ]; then
        rm -rf "$target.bak"
        mv "$target" "$target.bak"
        echo "backed up $target -> $target.bak"
    fi

    mkdir -p "$(dirname "$target")"
    cp -r "$src" "$target"
    echo "installed $target"
}

mkdir -p "$HOME/.config"

install_item "$repo/.bashrc" "$HOME/.bashrc"
install_item "$repo/.xinitrc" "$HOME/.xinitrc"

for folder in kitty fish btop cava i3 polybar rofi; do
    install_item "$repo/.config/$folder" "$HOME/.config/$folder"
done

install_item "$repo/.config/starship.toml" "$HOME/.config/starship.toml"
install_item "$repo/.config/VSCodium/User/settings.json" "$HOME/.config/VSCodium/User/settings.json"

login_shell="$(getent passwd "$(id -un)" | cut -d: -f7)"
if [ "$login_shell" != "/usr/bin/fish" ]; then
    echo "Login shell is $login_shell. To use fish: chsh -s /usr/bin/fish"
fi
