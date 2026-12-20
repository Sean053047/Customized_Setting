return {
  -- 1. 安裝並設定 Kanagawa 主題
  {
    "rebelot/kanagawa.nvim",
    name = "kanagawa",
    priority = 1000, -- 確保主題在加載其他 UI 元件前優先載入
    opts = {
      compile = false, -- 啟用編譯可以加速啟動 (設定好後可以改成 true)
      undercurl = true, -- 啟用波浪底線 (在程式碼報錯時很直覺)
      commentStyle = { italic = true },
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      transparent = false, -- 如果你的終端機有好看的背景，想弄成半透明可以設為 true
      dimInactive = false, -- 是否把沒有 focus 的視窗變暗
      terminalColors = true, -- 定義終端機的顏色
      theme = "lotus", -- 預設款式 (可選: "wave", "dragon", "lotus")
      background = { -- 根據 Neovim 的 background 設定來決定款式
        dark = "wave",
        light = "lotus",
      },
    },
  },

  -- 2. 覆蓋 LazyVim 的預設設定，強制啟用 kanagawa
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa",
    },
  },
}
