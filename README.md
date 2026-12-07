# 0pala/dotfiles

Personal Linux dotfiles focused on a clean, customized and efficient desktop environment.

## Overview

- **OS:** Arch Linux
- **Window Manager:** Hyprland
- **Terminal:** kitty
- **Shell:** Zsh
- **Prompt:** Powerlevel10k
- **Plugin Manager:** Zinit
- **Editor:** micro

## Structure

```text
dotfiles/
├── .config/    # Application and desktop configurations
├── .local/     # User-level scripts and utilities
├── .zshenv     # Environment variables and XDG directories
├── .zshrc      # Zsh configuration, plugins, aliases and functions
└── .editorconfig
```

## Features

### Shell

The Zsh configuration includes:

- Powerlevel10k prompt
- Zinit plugin manager
- Command autosuggestions
- Syntax highlighting
- Fuzzy completion with fzf-tab
- Zsh completions
- Oh My Zsh plugins and snippets
- Enhanced command history and navigation
- Custom aliases and utility functions

### Environment

The `.zshenv` file configures the XDG Base Directory structure and environment variables, keeping application data, cache and state files organized.

It also includes optional environment configuration for development tools such as Flutter and GBDK.

### Utilities

Additional shell functionality includes:

- tmux session management
- Yazi directory navigation
- ADB wireless debugging helper
- Pacman and Paru update shortcuts
- Custom development environment helpers

## Installation

These are personal configuration files. They are intended to be adapted to your own system rather than installed blindly.

Clone the repository:

```bash
git clone https://github.com/0pala/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Before applying the dotfiles, make sure **GNU Stow** is installed.

On Arch Linux, install it with:

```bash
sudo pacman -S stow
```

If you're using another distribution, install Stow using its respective package manager.

> [!WARNING]
> Back up your existing configuration files before proceeding. Stow may encounter conflicts with files already present in your home directory.

Apply the dotfiles using Stow:

```bash
stow . --no-folding
```

Stow will automatically create symbolic links for the configuration files, preserving their relative structure.

The --no-folding option prevents Stow from folding entire directories into a single symlink, creating individual symlinks for their contents instead.

> [!WARNING]
> If you don't want the symlinks use:
> ```bash
> stow -D . --no-folding
> ```

**Note:** Some configurations depend on additional packages and utilities. Make sure their dependencies are installed before using them.

## Disclaimer

This repository reflects my personal setup and preferences. Some configurations may contain system-specific paths, dependencies or settings.

Feel free to explore, reuse and adapt anything you find useful.

---

**Made with 🐱 by [@0pala](https://github.com/0pala)**
