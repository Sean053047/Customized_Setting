-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.api.nvim_create_user_command("BlinkDisable", function()
  local ok, config = pcall(require, "blink.cmp.config")
  if ok then
    -- 動態覆蓋記憶體中的設定
    config.completion.menu.auto_show = false
    config.completion.ghost_text.enabled = false

    -- 嘗試把畫面上卡著的選單清掉 (防呆機制)
    pcall(function()
      require("blink.cmp").hide()
    end)

    vim.notify("Blink auto-show & ghost-text OFF. (manually call by <C-Space>)", vim.log.levels.INFO)
  else
    vim.notify("Blink module isn't loaded.", vim.log.levels.WARN)
  end
end, {})

-- 2. 建立開啟指令：:BlinkEnableAuto
vim.api.nvim_create_user_command("BlinkEnable", function()
  local ok, config = pcall(require, "blink.cmp.config")
  if ok then
    config.completion.menu.auto_show = true
    config.completion.ghost_text.enabled = true
    vim.notify("Blink auto-show & ghost-text options", vim.log.levels.INFO)
  else
    vim.notify("Blink isn't loaded.", vim.log.levels.WARN)
  end
end, {})
vim.opt.clipboard = "unnamedplus"
vim.g.clipboard = {
  name = "OSC 52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = function()
      return { vim.fn.getreg('"', 1, true), vim.fn.getregtype('"') }
    end,
    ["*"] = function()
      return { vim.fn.getreg('"', 1, true), vim.fn.getregtype('"') }
    end,
  },
}
