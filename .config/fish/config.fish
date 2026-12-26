if not status is-interactive
    return
end

alias ls='eza -l --git -h --icons'
alias grep='grep --color=auto'

# opencode
fish_add_path /home/aldrsze/.opencode/bin

# Dotnet
set -gx DOTNET_ROOT /usr/share/dotnet
fish_add_path ~/.dotnet/tools

# fzf
set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow'

# Ensure DISPLAY is available to subshells and terminal emulators
if not set -q DISPLAY
    set -gx DISPLAY :0
end

# Added by Antigravity CLI installer
fish_add_path ~/.local/bin

set -gx XCURSOR_SIZE 16
set -gx XCURSOR_THEME Adwaita

# z <folder> jumps to a folder I have visited before.
zoxide init fish | source

# Prompt from starship, so it has to be last.
starship init fish | source
