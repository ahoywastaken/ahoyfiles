#!/usr/bin/env bash

set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Updating system..."
sudo pacman -Syu --needed

echo "Installing official packages..."

sudo pacman -S --needed - < "$DIR/packages.txt"


if command -v yay >/dev/null 2>&1; then
    echo "Installing AUR packages..."
    yay -S --needed - < "$DIR/aur-packages.txt"
else
    echo "yay is not installed."
    echo "Install yay first, then rerun this script."
fi


echo "Package installation complete."