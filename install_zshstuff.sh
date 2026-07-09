#!/usr/bin/env bash

set -e


sudo pacman -S --needed \
curl \


install_ohmyzsh() {
    if [ ! -d "$HOME/.oh-my-zsh" ]; then
    git clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
}

install_ohmyzsh

ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"

install_zsh_plugins() {
    mkdir -p "$ZSH_CUSTOM/plugins"

    for plugin in \
        zsh-autosuggestions \
        zsh-syntax-highlighting
    do
        if [ ! -d "$ZSH_CUSTOM/plugins/$plugin" ]; then
            git clone \
                "https://github.com/zsh-users/$plugin.git" \
                "$ZSH_CUSTOM/plugins/$plugin"
        fi
    done
}

install_zsh_plugins

echo "done"