#!/bin/bash
# Base CLI tools, git (+ credential manager), tmux, fzf, uv.
source "$(dirname "$0")/lib.sh"

GCM_VERSION=2.6.0

log "apt packages"
sudo apt-get update
apt_install git curl wget vim tmux htop btop nvtop gpg unzip tree rsync \
    build-essential cmake ripgrep fd-find wl-clipboard xclip

# Ubuntu names the binary fdfind.
mkdir -p "$HOME/.local/bin"
ln -sf "$(command -v fdfind)" "$HOME/.local/bin/fd"

log "git / tmux config"
deploy "$CONFIG_DIR/gitconfig" "$HOME/.gitconfig"
deploy "$CONFIG_DIR/tmux.conf" "$HOME/.tmux.conf"

log "git credential manager"
if ! command -v git-credential-manager >/dev/null; then
    deb="$(mktemp --suffix=.deb)"
    wget -O "$deb" "https://github.com/git-ecosystem/git-credential-manager/releases/download/v$GCM_VERSION/gcm-linux_amd64.$GCM_VERSION.deb"
    sudo dpkg -i "$deb"
    rm "$deb"
fi
git-credential-manager configure
git config --global credential.credentialStore secretservice   # KWallet

log "fzf"
# The apt package is too old for `fzf --zsh` on some releases, so use upstream.
[[ -d "$HOME/.fzf" ]] || git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"
"$HOME/.fzf/install" --key-bindings --completion --no-update-rc

log "uv (replaces micromamba / conda)"
command -v uv >/dev/null || [[ -x "$HOME/.local/bin/uv" ]] ||
    curl -LsSf https://astral.sh/uv/install.sh | env INSTALLER_NO_MODIFY_PATH=1 sh
