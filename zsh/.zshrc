# ╭──────────────────╮
# │ OH-MY-POSH theme │
# ╰──────────────────╯

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.local/bin:$PATH"

export HISTFILE="$HOME/.zsh_history"
# ╭──────────────╮
# │ ZSH PLUGINS  │
# ╰──────────────╯

plugins=(
    git
    archlinux
    docker
    ssh
    zsh-autosuggestions
    zsh-syntax-highlighting
)
source $ZSH/oh-my-zsh.sh
eval "$(oh-my-posh init zsh --config ~/.config/kitty/tokyonight_storm.omp.json)"
# ╭────────────╮
# │ ZSH ALIAS  |
# ╰────────────╯
alias ls='lsd -la'
alias update='sudo pacman -Syu'
alias c='clear'
alias install='sudo pacman -S'

# Run fastfetch only in interactive shells
[[ -o interactive ]] && fastfetch

