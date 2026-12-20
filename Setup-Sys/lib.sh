# Shared helpers, sourced by the numbered scripts.
set -euo pipefail
SETUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SETUP_DIR/config"

log() { printf '\n==> %s\n' "$*"; }

apt_install() { sudo apt-get install -y "$@"; }

# deploy <source> <destination>: copy, keeping a backup of anything replaced.
deploy() {
    local src="$1" dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" ]] && ! diff -rq "$src" "$dst" >/dev/null 2>&1; then
        mv "$dst" "$dst.bak.$(date +%Y%m%d-%H%M%S)"
    fi
    [[ -e "$dst" ]] || cp -r "$src" "$dst"
}
