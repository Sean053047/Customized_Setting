#!/bin/bash
# Neovim (same version as the old machine) + LazyVim config.
source "$(dirname "$0")/lib.sh"

NVIM_VERSION=v0.11.6

log "dependencies"
# python3-venv is used by mason to install ruff / clang-format.
# nodejs / npm are used by copilot.lua and by mason to install pyright.
apt_install git curl unzip build-essential ripgrep fd-find python3-venv wl-clipboard nodejs npm

log "Neovim $NVIM_VERSION"
if ! /opt/nvim-linux-x86_64/bin/nvim --version 2>/dev/null | grep -q "NVIM $NVIM_VERSION"; then
    tarball="$(mktemp)"
    curl -fL -o "$tarball" "https://github.com/neovim/neovim/releases/download/$NVIM_VERSION/nvim-linux-x86_64.tar.gz"
    sudo rm -rf /opt/nvim-linux-x86_64
    sudo tar -C /opt -xzf "$tarball"
    rm "$tarball"
fi
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

log "nvim config"
deploy "$CONFIG_DIR/nvim" "$HOME/.config/nvim"

log "install plugins at the versions in lazy-lock.json"
/usr/local/bin/nvim --headless "+Lazy! restore" +qa
log "language servers / formatters (same list as lua/plugins/mason.lua)"
# Loading mason starts the ensure_installed jobs; wait so exiting doesn't abort them.
wait_mason="$(mktemp --suffix=.lua)"
cat > "$wait_mason" <<'LUA'
local registry = require("mason-registry")
local done = vim.wait(600000, function()
  for _, name in ipairs({ "pyright", "ruff", "clangd", "clang-format", "stylua", "shfmt" }) do
    local ok, pkg = pcall(registry.get_package, name)
    if not ok or not pkg:is_installed() or pkg:is_installing() then
      return false
    end
  end
  return true
end, 500)
if not done then
  io.stderr:write("\nMason did not finish; open nvim and run :Mason\n")
  vim.cmd("cquit")
end
LUA
/usr/local/bin/nvim --headless "+Lazy! load mason.nvim" "+luafile $wait_mason" +qa
rm "$wait_mason"

log "Run :Copilot auth once inside nvim."
