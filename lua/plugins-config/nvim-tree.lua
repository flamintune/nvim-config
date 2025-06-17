return {
  "nvim-tree/nvim-tree.lua",
  config = function()
    local status, nvim_tree = pcall(require, "nvim-tree")
    if not status then
      vim.notify("没有找到 nvim-tree")
      return
    end

    nvim_tree.setup({
      sort_by = "case_sensitive",
      git = {
        enable = true,
      },
      filters = {
        dotfiles = true,           -- 过滤 dotfile
        custom = { "node_modules" } -- 其他过滤目录
      },
      view = {
        side = "left",             -- 文件浏览器展示位置
        number = false,            -- 行号是否显示
        relativenumber = false,
        signcolumn = "yes",        -- 显示图标
        width = 30,
      },
      renderer = {
        group_empty = true,
      },
    })
  end,
}

