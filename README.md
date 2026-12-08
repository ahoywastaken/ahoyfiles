# The ahoyfiles

This directory contains the dotfiles for my system

## Requirements

Ensure you have the following installed on your system  :

### Git and Stow

```
sudo pacman -S git stow
```

### Apps

```
sudo pacman -S kitty zsh fastfetch
```

### Window manager (choose one)

Hyprland

```
sudo pacman -S hyprland
```

or Umbriel

```
sudo pacman -S umbriel
```

## Installation

First, clone the repo in your home directory :

```
$ cd ~
$ git clone https://github.com/ahoywastaken/ahoyfiles.git
$ cd ahoyfiles
```

then use stow to create symlinks :

```
$ stow {pkgs}
```

If you have conflicts use :

```
$ ./stow_install.sh {pkgs}
```
(This will backup overwritten files in your home directory)

### zsh Requirements

```
curl -s https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin
```