#!/bin/bash
# zsh + Oh My Zsh + Powerlevel10k + plugins.
source "$(dirname "$0")/lib.sh"

log "zsh"
command -v zsh >/dev/null && command -v git >/dev/null && command -v curl >/dev/null ||
    apt_install zsh git curl

log "Oh My Zsh"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

custom="$HOME/.oh-my-zsh/custom"
clone() { [[ -d "$2" ]] || git clone --depth=1 "https://github.com/$1.git" "$2"; }
clone romkatv/powerlevel10k             "$custom/themes/powerlevel10k"
clone zsh-users/zsh-completions         "$custom/plugins/zsh-completions"
clone zsh-users/zsh-autosuggestions     "$custom/plugins/zsh-autosuggestions"
clone zsh-users/zsh-syntax-highlighting "$custom/plugins/zsh-syntax-highlighting"

log "zsh config"
deploy "$CONFIG_DIR/zshrc" "$HOME/.zshrc"
deploy "$CONFIG_DIR/p10k.zsh" "$HOME/.p10k.zsh"

if [[ "$(getent passwd "$USER" | cut -d: -f7)" != *zsh ]]; then
    log "set zsh as login shell"
    chsh -s "$(command -v zsh)"
fi
