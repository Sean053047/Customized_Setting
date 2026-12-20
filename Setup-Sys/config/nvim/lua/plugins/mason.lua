return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- 🐍 Python 核心開發工具
        "pyright", -- Python 的語言分析器 (LSP)，負責精準的型別推導與跳轉
        "ruff", -- 現代 Python 開發的極速 Linter 與 Formatter (直接取代 flake8 與 black)

        -- ⚙️ C/C++ 核心開發工具
        "clangd", -- C/C++ 的權威語言分析器 (LSP)，提供最準確的語法樹解析
        "clang-format", -- C/C++ 程式碼排版工具
      },
    },
  },
}
