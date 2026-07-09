pacman -Qqe > pacman_all.txt        # everything explicitly installed (native + AUR)
pacman -Qqen > pacman_native.txt    # only official repo packages, explicit
pacman -Qqem > aur_packages.txt     # only AUR/foreign packages, explicit
flatpak list --app --columns=application > flatpak_packages.txt