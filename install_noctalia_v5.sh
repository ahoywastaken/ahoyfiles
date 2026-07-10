#!/usr/bin/env bash
set -euo pipefail

# ============================================
# CONFIG
# ============================================
# Set to true if you want the git/dev version instead of the stable release
USE_GIT_VERSION=false

if [ "$USE_GIT_VERSION" = true ]; then
    NOCTALIA_PKG="noctalia-git"
else
    NOCTALIA_PKG="noctalia"
fi

# ============================================
# INSTALL YAY (IF MISSING)
# ============================================
install_yay() {
    if command -v yay &>/dev/null; then
        echo "yay already installed."
        return
    fi

    echo "Installing yay dependencies..."
    sudo pacman -S --needed --noconfirm base-devel git

    echo "Installing yay..."
    tmpdir=$(mktemp -d)
    git clone https://aur.archlinux.org/yay.git "$tmpdir/yay"
    (
        cd "$tmpdir/yay"
        makepkg -si --noconfirm
    )
    rm -rf "$tmpdir"
}

# ============================================
# INSTALL NOCTALIA V5
# ============================================
install_noctalia() {
    if command -v noctalia &>/dev/null; then
        echo "Noctalia already installed."
        return
    fi

    echo "Installing Noctalia v5 ($NOCTALIA_PKG)..."
    yay -S --needed --noconfirm "$NOCTALIA_PKG"
}

install_yay
install_noctalia

echo "Done."
echo "Noctalia v5 should now be installed."
echo "Launch it from your compositor's autostart (e.g. exec-once in Hyprland),"
echo "since Noctalia v5 does not manage its own autostart."