# Dotfiles

Configs for Arch Linux (i3wm) and the scripts that put them in place.

## Install

```bash
curl -fsSL "https://raw.githubusercontent.com/aldrsze/linux-dotfiles/main/scripts/linux-packages.sh" | bash
curl -fsSL "https://raw.githubusercontent.com/aldrsze/linux-dotfiles/main/scripts/linux-setup.sh" | bash
```

Both are safe to run twice. Anything they replace is moved to `<name>.bak`
first. Restart the terminal when they finish.

## Layout

```
.bashrc, .xinitrc   files that sit in $HOME
.config/            i3, polybar, kitty, fish, rofi, btop, cava, VSCodium
scripts/            Setup and packages scripts
```

## Scripts

| Script | What it does |
| --- | --- |
| `linux-packages.sh` | Installs Arch packages with `pacman`, sets git's pager to `delta`, then `fc-cache -fv` |
| `linux-setup.sh` | Copies the Linux configs into `$HOME` |

## Linux

- i3wm with Polybar, Rofi, Kitty, Btop and Cava
- Bash (`.bashrc`), Fish (`.config/fish`), and `.xinitrc`
- VSCodium settings

## Fish shell

`linux-setup.sh` copies `.config/fish/config.fish` but does not change your login shell.
Switch once per machine with `chsh -s /usr/bin/fish`, then log out and back in.

## Terminal tools

- Kitty terminal, Neovim/Vim
- `fzf`, `ripgrep`, `fd`
- `eza` (used as `ls`), `zoxide` (`z`), `yazi`
- `bat`, `delta` (git pager), `starship` prompt
- `.bashrc` wires up `eza`, `zoxide`, `starship`, and `fzf`

## VSCodium

The Linux settings live in `.config/VSCodium/User/settings.json` and
`linux-setup.sh` copies them to `~/.config/VSCodium/User/settings.json`.
