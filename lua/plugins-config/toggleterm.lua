return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      open_mapping = [[<C-`>]],      -- 打开/关闭终端的快捷键（可自定义）
      direction = "horizontal",      -- 水平弹出终端（也可选 vertical/float/tab）
      size = 15,                     -- 终端高度
      start_in_insert = true,        -- 打开后自动进入插入模式
      shade_terminals = true,        -- 终端窗口加阴影
      persist_size = true,           -- 记住上次终端尺寸
    })
  end,
}

