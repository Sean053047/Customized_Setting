#!/bin/bash
# The old GNOME Terminal "main" profile ported to Konsole.
source "$(dirname "$0")/lib.sh"

log "Konsole profile"
deploy "$CONFIG_DIR/konsole/main.colorscheme" "$HOME/.local/share/konsole/main.colorscheme"
deploy "$CONFIG_DIR/konsole/main.profile" "$HOME/.local/share/konsole/main.profile"
if command -v kwriteconfig6 >/dev/null; then
    kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile main.profile
else
    log "kwriteconfig6 not found: set 'main' as default profile inside Konsole."
fi
