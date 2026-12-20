#!/bin/bash
# WezTerm config, plus the old GNOME Terminal "main" profile ported to Konsole.
source "$(dirname "$0")/lib.sh"

log "WezTerm"
if ! command -v wezterm >/dev/null; then
    apt_install curl gpg
    curl -fsSL https://apt.fury.io/wez/gpg.key |
        sudo gpg --yes --dearmor -o /usr/share/keyrings/wezterm-fury.gpg
    echo 'deb [signed-by=/usr/share/keyrings/wezterm-fury.gpg] https://apt.fury.io/wez/ * *' |
        sudo tee /etc/apt/sources.list.d/wezterm.list >/dev/null
    sudo apt-get update
    apt_install wezterm
fi
deploy "$CONFIG_DIR/wezterm.lua" "$HOME/.wezterm.lua"

log "Konsole profile"
deploy "$CONFIG_DIR/konsole/main.colorscheme" "$HOME/.local/share/konsole/main.colorscheme"
deploy "$CONFIG_DIR/konsole/main.profile" "$HOME/.local/share/konsole/main.profile"
if command -v kwriteconfig6 >/dev/null; then
    kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile main.profile
else
    log "kwriteconfig6 not found: set 'main' as default profile inside Konsole."
fi
