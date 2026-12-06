export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

# CASE_SENSITIVE="true"
# HYPHEN_INSENSITIVE="true"

zstyle ':omz:update' mode auto

# for vim mode
export KEYTIMEOUT=1
bindkey -v

plugins=(git vi-mode zsh-autosuggestions zsh-syntax-highlighting)


source $ZSH/oh-my-zsh.sh

# Turn the left prompt arrow itself into the vi-mode indicator (no RPROMPT).
INSERT_MODE_INDICATOR="%(?:%{$fg_bold[green]%}%1{❯%}:%{$fg_bold[red]%}%1{❯%})"
MODE_INDICATOR="%{$fg_bold[cyan]%}%1{❮%}"
RPS1=""
PROMPT='$(vi_mode_prompt_info)  %{$fg[cyan]%}%c%{$reset_color%} $(git_prompt_info)'

export EDITOR=nvim

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# System update alias
if command -v pacman &> /dev/null; then
    alias sysup="sudo pacman -Syu --noconfirm && yay -Syu --noconfirm"
elif command -v apt &> /dev/null; then
    alias sysup="sudo apt update && sudo apt upgrade -y"
fi

# Local CLI executables
export PATH="$HOME/.local/bin:$PATH"

# Launch AGY in the current repository; Herdr owns the terminal workspace.
alias brain='agy'

# Launch AGY in the personal knowledge-management vault.
alias pkmbrain='cd ~/code/super-memory && agy'

# Launch Copilot only when its higher-cost reasoning is intentional.
if command -v copilot >/dev/null 2>&1; then
    alias copilot-direct='copilot --autopilot --allow-all'
fi

# fzf integration (Fuzzy finder)
if command -v fzf &> /dev/null; then
    source <(fzf --zsh)
fi

# zoxide integration (Smart cd)
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
fi

# Accept autosuggestions in vi insert mode
bindkey '^f' forward-char
bindkey '^e' end-of-line

# Tailscale Exit Node Toggle (Zuwayer's PC)
alias vpn-on='sudo tailscale set --exit-node=100.76.23.30'
alias vpn-off='sudo tailscale set --exit-node='
alias agy="agy --dangerously-skip-permissions"

# uv / uvx installer environment
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# Machine-specific overrides, not tracked in dots. Keep this last: it may
# override anything above, and its `exec tmux-smart` needs ~/.local/bin on PATH.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
