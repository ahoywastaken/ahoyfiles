# ╭──────────────────╮
# │ OH-MY-POSH theme │
# ╰──────────────────╯
eval "$(oh-my-posh init zsh --config ~/.config/kitty/tokyonight_storm.omp.json)"
# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.local/bin:$PATH"
export HISTFILE="$HOME/.local/state/zsh/history"
export LESSHISTFILE="$HOME/.local/state/less/history"
export WGETRC="$HOME/.config/wgetrc"
export VIMINIT='let $MYVIMRC = "$HOME/.config/vim/vimrc" | source $MYVIMRC'

# ╭──────────────╮
# │ ZSH PLUGINS  │
# ╰──────────────╯

plugins=(git)
source $ZSH/oh-my-zsh.sh
source ~/.config/zsh-plugins/archlinux/archlinux.plugin.zsh
source ~/.config/zsh-plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.config/zsh-plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.config/zsh-plugins/zsh-auto-notify/auto-notify.plugin.zsh
source ~/.config/zsh-plugins/docker/docker.plugin.zsh
source ~/.config/zsh-plugins/ssh/ssh.plugin.zsh
# ╭────────────╮
# │ ZSH ALIAS  │
# ╰────────────╯
alias ls='lsd -la'
alias update='sudo pacman -Syu'
alias c='clear'
alias install='sudo pacman -S'

# Run fastfetch only in interactive shells
[[ -o interactive ]] && fastfetch
# Added by LM Studio CLI (lms)
#export PATH="$PATH:/home/ahoy/.lmstudio/bin"
# End of LM Studio CLI section

