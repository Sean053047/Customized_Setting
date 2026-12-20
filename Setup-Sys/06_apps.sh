#!/bin/bash
# Google Chrome and VS Code (+ settings and extensions).
source "$(dirname "$0")/lib.sh"

apt_install curl wget gpg

log "Google Chrome"
if ! command -v google-chrome >/dev/null; then
    deb="$(mktemp --suffix=.deb)"
    wget -O "$deb" https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
    chmod 644 "$deb"
    apt_install "$deb"
    rm "$deb"
fi

log "VS Code"
if ! command -v code >/dev/null; then
    curl -fsSL https://packages.microsoft.com/keys/microsoft.asc |
        sudo gpg --yes --dearmor -o /usr/share/keyrings/microsoft.gpg
    sudo tee /etc/apt/sources.list.d/vscode.sources >/dev/null <<'SRC'
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/microsoft.gpg
SRC
    sudo apt-get update
    apt_install code
fi

log "VS Code settings"
deploy "$CONFIG_DIR/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
deploy "$CONFIG_DIR/vscode/keybindings.json" "$HOME/.config/Code/User/keybindings.json"

log "VS Code extensions"
failed=()
while read -r ext; do
    [[ -z "$ext" ]] && continue
    code --install-extension "$ext" </dev/null || failed+=("$ext")
done < "$CONFIG_DIR/vscode/extensions.txt"
if ((${#failed[@]})); then
    log "Failed extensions: ${failed[*]}"
fi
