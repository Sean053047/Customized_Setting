#!/bin/bash
# Traditional Chinese (新酷音) + Japanese (Mozc) input with fcitx5.
# The old system used iBus; fcitx5 integrates better with KDE.
source "$(dirname "$0")/lib.sh"

log "packages"
apt_install fcitx5 fcitx5-chewing fcitx5-mozc fcitx5-config-qt kde-config-fcitx5 \
    fcitx5-frontend-gtk3 fcitx5-frontend-gtk4 fcitx5-frontend-qt5 fcitx5-frontend-qt6 \
    mozc-utils-gui im-config language-pack-zh-hant language-pack-ja fonts-noto-cjk

log "use fcitx5 as the input method"
im-config -n fcitx5
if command -v kwriteconfig6 >/dev/null; then
    # Wayland: same as System Settings > Keyboard > Virtual Keyboard > Fcitx 5
    kwriteconfig6 --file kwinrc --group Wayland --key InputMethod \
        /usr/share/applications/org.fcitx.Fcitx5.desktop
fi

log "config"
pkill -x fcitx5 || true   # a running fcitx5 overwrites its config on exit
for f in profile config conf/chewing.conf; do
    deploy "$CONFIG_DIR/fcitx5/$f" "$HOME/.config/fcitx5/$f"
done
deploy "$CONFIG_DIR/mozc/config1.db" "$HOME/.config/mozc/config1.db"

archive="$SETUP_DIR/userdata/ime.tar.gz"
if [[ -f "$archive" ]]; then
    log "restore learned phrases and user dictionaries"
    stamp="$(date +%Y%m%d-%H%M%S)"
    for d in .chewing .config/mozc; do
        [[ -e "$HOME/$d" ]] && cp -a "$HOME/$d" "$HOME/$d.bak.$stamp"
    done
    tar -C "$HOME" -xzf "$archive"
else
    log "no userdata/ime.tar.gz: starting with empty dictionaries"
fi
