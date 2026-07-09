#!/usr/bin/env bash

set -e

DOTFILES="$HOME/ahoyfiles"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

packages=(
    hyprland
    kitty
    noctalia
    fastfetch
    gtk
    kde
    dolphin
    zsh
)

mkdir -p "$BACKUP"

echo "Checking conflicts..."

for package in "${packages[@]}"; do
    while IFS= read -r file; do
        target="$HOME/${file#$DOTFILES/$package/}"

        # Skip if already a symlink
        if [ -L "$target" ]; then
            continue
        fi

        # Backup existing files/folders
        if [ -e "$target" ]; then
            echo "Conflict: $target"
            mkdir -p "$(dirname "$BACKUP/$target")"
            mv "$target" "$BACKUP/$target"
        fi

    done < <(find "$DOTFILES/$package" -type f -o -type d)
done

echo "Deploying dotfiles..."

cd "$DOTFILES"
stow "${packages[@]}" -t "$HOME"

echo "Done."
echo "Old files backed up to:"
echo "$BACKUP"