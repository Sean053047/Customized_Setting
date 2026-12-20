return {
  -- 1. 限制游標單字高光 (Illuminate) 的觸發頻率
  {
    "RRethy/vim-illuminate",
    config = function()
      require("illuminate").configure({
        delay = 300,
        large_file_cutoff = 2000,
      })
    end,
  },

  -- 2. 封印動態縮排線 (Mini Indentscope) 的華麗動畫
  {
    "nvim-mini/mini.indentscope",
    opts = function(_, opts)
      -- 🌟 關鍵：拔掉畫線的動畫效果，改成「瞬間出現」
      opts.draw = {
        delay = 300, -- 一樣加上 350 毫秒的延遲
        animation = require("mini.indentscope").gen_animation.none(), -- 關閉卡頓的動畫
      }
    end,
  },
}
