# Configurations in motion


This repository contains only the CLI and terminal-based tools that I take with me to every machine.

## Contents
- **Neovim** (`nvim/`)
- **Tmux** (`tmux/`)
- **Zsh** (`zsh/`)
- **Alacritty** (`alacritty/`)
- **Btop** (`btop/`)
- **Bin / Scripts** (`bin/`) - Cross-session agent messaging (`agent-bus`)
- **Claude Code** (`claude/`) - Multi-agent coordination instructions (as a rules file, safe to combine with another Claude config)

## Installation

This repository is designed to be managed with [GNU Stow](https://www.gnu.org/software/stow/).

```bash
# 1. Clone the repository
git clone https://github.com/junaid9pk/dots.git ~/dots
cd ~/dots

# 2. Stow the tools you want to use
stow nvim tmux zsh alacritty btop bin claude
```

### Claude Code alongside another config

The `claude` package only adds `~/.claude/rules/agent-bus.md`. Claude Code loads every `~/.claude/rules/*.md` file on top of `~/.claude/CLAUDE.md`, so this package doesn't own `CLAUDE.md` or `settings.json`. You can stow it next to a private or machine-specific Claude config without conflicts.

If another repo also adds files to `~/.claude/rules`, create the folder first (`mkdir -p ~/.claude/rules`) so stow links each file on its own instead of linking the whole folder to this repo.

*(Note: My complete Arch Linux desktop setup, including Wayland, Hyprland, and system scripts, is maintained in a separate private repository where this `dots` repo is pulled in as a submodule).*
