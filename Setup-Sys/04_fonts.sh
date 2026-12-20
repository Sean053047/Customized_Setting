#!/bin/bash
# Fonts used by the terminal and VS Code.
source "$(dirname "$0")/lib.sh"

NERD_VERSION=v3.2.1
FONT_DIR="$HOME/.local/share/fonts"

log "apt fonts (VS Code editor: JetBrains Mono, Noto Sans CJK TC)"
apt_install fonts-jetbrains-mono fonts-noto-cjk fontconfig unzip wget

log "MesloLGS NF (VS Code terminal, WezTerm, Powerlevel10k)"
mkdir -p "$FONT_DIR"
for style in Regular Bold Italic "Bold Italic"; do
    wget -O "$FONT_DIR/MesloLGS NF $style.ttf" \
        "https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20${style// /%20}.ttf"
done

log "Meslo Nerd Font $NERD_VERSION (terminal: MesloLGL Nerd Font)"
zip="$(mktemp --suffix=.zip)"
wget -O "$zip" "https://github.com/ryanoasis/nerd-fonts/releases/download/$NERD_VERSION/Meslo.zip"
unzip -o "$zip" '*.ttf' -d "$FONT_DIR/MesloNerdFont"
rm "$zip"

fc-cache -f
