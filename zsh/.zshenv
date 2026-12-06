# rclone remotes — secrets go in ~/.zshenv.local, not here
[ -f ~/.zshenv.local ] && source ~/.zshenv.local
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
