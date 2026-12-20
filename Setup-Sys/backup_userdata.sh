#!/bin/bash
# Run on the OLD system: save learned phrases / dictionaries.
# The archive is personal typing data, so userdata/ is git-ignored.
source "$(dirname "$0")/lib.sh"

mkdir -p "$SETUP_DIR/userdata"
cd "$HOME"
paths=()
for p in .chewing .config/mozc; do [[ -e "$p" ]] && paths+=("$p"); done
((${#paths[@]})) || { echo "Nothing to back up." >&2; exit 1; }

umask 077
tar --exclude='*.ipc' --exclude='*.lock' -czf "$SETUP_DIR/userdata/ime.tar.gz" "${paths[@]}"
log "saved $SETUP_DIR/userdata/ime.tar.gz"
