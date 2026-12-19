# Dotfiles

Configs for Arch Linux (i3wm) and the scripts that put them in place.
Windows configs live in their own repo, `windows-dotfiles`.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/aldrsze/linux-dotfiles/main/scripts/linux-packages.sh | bash
curl -fsSL https://raw.githubusercontent.com/aldrsze/linux-dotfiles/main/scripts/linux-setup.sh | bash
```

Both are safe to run twice. Anything they replace is moved to `<name>.bak`
first. Restart the terminal when they finish.

## Layout

```
.bashrc, .xinitrc   files that sit in $HOME
.config/            i3, polybar, alacritty, rofi, btop, cava, VSCodium
scripts/            Setup and packages scripts
```

## Scripts

| Script | What it does |
| --- | --- |
| `linux-packages.sh` | Installs Arch packages with `pacman`, then `fc-cache -fv` |
| `linux-setup.sh` | Symlinks the Linux configs into `$HOME` |

Linux uses symlinks, so editing the repo edits the live config.

## Linux

- i3wm with Polybar, Rofi, Alacritty, Btop and Cava
- Bash (`.bashrc`) and `.xinitrc`
- VSCodium settings

## VSCodium

The Linux settings live in `.config/VSCodium/User/settings.json` and
`linux-setup.sh` symlinks them to `~/.config/VSCodium/User/settings.json`.

The Windows copy in `windows-dotfiles` is the Linux file plus two Windows-only
keys, so change both when you edit one.
