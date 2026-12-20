#!/bin/bash
# NYCU VPN: openfortivpn + the nycu-vpn tmux launcher.
source "$(dirname "$0")/lib.sh"

apt_install openfortivpn tmux

log "nycu-vpn command"
sudo install -m 755 "$CONFIG_DIR/vpn/nycu-vpn" /usr/local/bin/nycu-vpn

log "VPN config"
dst=/etc/openfortivpn/nycu
if sudo test -e "$dst"; then
    log "$dst exists, left unchanged"
else
    # root-only: it will hold the password, and nycu-vpn runs openfortivpn with sudo.
    sudo install -D -m 600 "$CONFIG_DIR/vpn/nycu.conf.example" "$dst"
    log "Fill in your account: sudoedit $dst"
fi
