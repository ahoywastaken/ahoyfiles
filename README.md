# The ahoyfiles

This directory contains the dotfiles for my system

## Requirements

Ensure you have the following installed on your system

### Git

```
pacman -S git
```

### Stow

```
pacman -S stow
```

## Installation

First, check out the dotfiles repo in your $HOME directory using git

```
$ git clone git@github.com/ahoywastaken/ahoyfiles.git
$ cd ahoyfiles
```

then use GNU stow to create symlinks

```
$ stow {pkg}
```

If you have conflicts use : 
```
$ ./stow_install.sh {pkgs}
```

(This will backup overwritten files in your $HOME directory)

### zsh Requirements

```
curl -s https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin
```
