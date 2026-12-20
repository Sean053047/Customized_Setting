return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "VeryLazy", -- 當你進入打字模式時自動啟動
    config = function()
      require("copilot").setup({
        -- 關閉預設的面板，因為我們通常直接看行內提示
        panel = {
          enabled = false,
        },
        -- 開啟行內幽靈文字 (Ghost Text) 的建議
        suggestion = {
          enabled = true,
          auto_trigger = true, -- 自動跳出提示
          debounce = 700, -- 延遲 700 毫秒，避免打字卡頓
          keymap = {
            accept = "<C-a>", -- 按 Tab 全盤接受
            accept_word = "<M-l>", -- 按 Alt + l 只吃一個單字 (Linux/Win) 或 Option + l (Mac)
            accept_line = "<M-j>", -- 按 Alt + j 吃一整行
            next = "<M-]>", -- 切換下一個建議
            prev = "<M-[>", -- 切換上一個建議
            dismiss = "<C-]>", -- 關閉當前提示
          },
        },
        -- 確保它會對你常用的語言啟動
        filetypes = {
          yaml = true,
          markdown = true,
          help = true,
          gitcommit = true,
          gitrebase = true,
          hgcommit = false,
          svn = false,
          cvs = false,
          ["."] = false,
          cpp = true, -- 開啟 C++ 支援
          python = true, -- 開啟 Python 支援
        },
      })
    end,
  },
}
