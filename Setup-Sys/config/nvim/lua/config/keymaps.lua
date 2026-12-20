-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- 將當前 Buffer (分頁) 往左移動 (Shift + Alt + H)
vim.keymap.set("n", "<A-H>", "<Cmd>BufferLineMovePrev<CR>", { desc = "Move buffer prev" })

-- 將當前 Buffer (分頁) 往右移動 (Shift + Alt + L)
vim.keymap.set("n", "<A-L>", "<Cmd>BufferLineMoveNext<CR>", { desc = "Move buffer next" })
-- Setting Undo
vim.keymap.set("n", "<C-z>", "u", { desc = "Undo" })
vim.keymap.set("i", "<C-z>", "<C-o>u", { desc = "Undo" })

-- Setting Moving
vim.keymap.set("n", "gh", "H", { desc = "Go to Hight" })
vim.keymap.set("n", "gm", "M", { desc = "Go to Middle" })
vim.keymap.set("n", "gl", "L", { desc = "Go to Low" })

vim.keymap.set("v", "gh", "H", { desc = "Go to Hight" })
vim.keymap.set("v", "gm", "M", { desc = "Go to Middle" })
vim.keymap.set("v", "gl", "L", { desc = "Go to Low" })

-- Setting reduce tab
vim.keymap.set("i", "<S-tab>", "<C-d>", { desc = "Outdent" })
