-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave", "WinLeave" }, {
  desc = "失去焦點時自動存檔",
  pattern = "*",
  callback = function()
    -- 確認檔案有被修改 (modified)、不是唯讀 (readonly)、且是一般的實體檔案
    if vim.bo.modified and not vim.bo.readonly and vim.bo.buftype == "" then
      -- 使用 update 而不是 write，這樣只有在檔案真的有變更時才會執行磁碟寫入
      vim.cmd("silent! update")
      -- (選用) 如果你想在存檔時看到提示，可以解除下面這行的註解
      -- vim.notify("已自動存檔 💾", vim.log.levels.INFO)
    end
  end,
})
