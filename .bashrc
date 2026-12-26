#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='eza -l --git -h --icons'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# opencode
export PATH=/home/aldrsze/.opencode/bin:$PATH

# Dotnet
export DOTNET_ROOT=/usr/share/dotnet
export PATH="$PATH:$HOME/.dotnet/tools"

# fzf
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow'

export TERM=xterm-256color

# Ensure DISPLAY is available to subshells and terminal emulators
[ -z "$DISPLAY" ] && export DISPLAY=:0


# Added by Antigravity CLI installer
export PATH="/home/aldrsze/.local/bin:$PATH"

export XCURSOR_SIZE=16
export XCURSOR_THEME=Adwaita

# z <folder> jumps to a folder I have visited before.
eval "$(zoxide init bash)"

# Prompt from starship, so it has to be last.
eval "$(starship init bash)"
