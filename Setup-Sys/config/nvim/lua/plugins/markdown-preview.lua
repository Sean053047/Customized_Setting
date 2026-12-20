return {
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    -- 讓它自動下載需要的依賴
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    config = function()
      -- 1. 絕對不要讓伺服器嘗試打開瀏覽器 (會報錯)
      vim.g.mkdp_open_to_the_browser = 0

      -- 2. 固定伺服器的 Port，這樣我們才好做 SSH 轉發
      vim.g.mkdp_port = "8080"

      -- 3. 強制在終端機底下印出網址，讓我們手動複製
      vim.g.mkdp_echo_preview_url = 1

      -- 4. 限制只綁定在 localhost，確保安全
      vim.g.mkdp_open_ip = ""
    end,
  },
}
