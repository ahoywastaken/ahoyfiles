#!/usr/bin/env bash
set -euo pipefail

# ============================================
# CONFIG
# ============================================
DOTFILES="$HOME/ahoyfiles"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

DEFAULT_PACKAGES=(
    hyprland
    kitty
    zsh
    fastfetch
)

# ============================================
# RESOLVE PACKAGE LIST
# ============================================
if [ "$#" -gt 0 ]; then
    packages=("$@")
else
    packages=("${DEFAULT_PACKAGES[@]}")
fi

echo "Packages to stow: ${packages[*]}"

# ============================================
# VALIDATE
# ============================================
if [ ! -d "$DOTFILES" ]; then
    echo "Error: dotfiles directory not found at $DOTFILES"
    exit 1
fi

if ! command -v stow &>/dev/null; then
    echo "Error: stow is not installed. Install it first (sudo pacman -S stow)."
    exit 1
fi

for package in "${packages[@]}"; do
    if [ ! -d "$DOTFILES/$package" ]; then
        echo "Error: package '$package' not found in $DOTFILES"
        exit 1
    fi
done

# ============================================
# BACKUP REAL CONFLICTS (via stow's own dry run)
# ============================================
echo "Checking conflicts..."
backup_used=false

for package in "${packages[@]}"; do
    # Dry run: ask stow what WOULD conflict, without touching anything.
    # This correctly accounts for folded directories, unlike a manual file walk.
    conflicts=$(stow -n -v -d "$DOTFILES" -t "$HOME" "$package" 2>&1 || true)

    while IFS= read -r line; do
        [ -z "$line" ] && continue
        # Line looks like:
        # * cannot stow package/path over existing target .config/foo since neither a link nor a directory and --adopt not specified
        # Handle both stow message formats (varies by stow version):
        #   newer: "cannot stow X over existing target PATH since neither..."
        #   older: "existing target is neither a link nor a directory: PATH"
        relpath=$(echo "$line" | sed -nE \
            -e 's/.*over existing target (.*) since neither.*/\1/p' \
            -e 's/.*existing target is neither a link nor a directory: (.*)$/\1/p')
        [ -z "$relpath" ] && continue

        target="$HOME/$relpath"

        if [ -e "$target" ] && [ ! -L "$target" ]; then
            echo "Conflict: $target"
            mkdir -p "$BACKUP/$(dirname "$relpath")"
            mv "$target" "$BACKUP/$relpath"
            backup_used=true
        fi
    done < <(echo "$conflicts" | grep -E "cannot stow|existing target is neither" || true)
done

# ============================================
# DEPLOY
# ============================================
echo "Deploying dotfiles..."
stow -d "$DOTFILES" -t "$HOME" "${packages[@]}"

echo "Done."

if [ "$backup_used" = true ]; then
    echo "Old conflicting files backed up to:"
    echo "$BACKUP"
else
    echo "No conflicts found, nothing was backed up."
fi