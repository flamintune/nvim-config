return {
  "nvim-telescope/telescope.nvim",
  config = function()
    local ok, builtin = pcall(require, "telescope.builtin")
    if not ok then
      vim.notify("Telescope 加载失败", vim.log.levels.WARN)
      return
    end
    -- 查找文件
    vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Telescope 查找文件" })
    -- 全局搜索
    vim.keymap.set("n", "<C-f>", builtin.live_grep, { desc = "Telescope 全局搜索" })
  end,
}

