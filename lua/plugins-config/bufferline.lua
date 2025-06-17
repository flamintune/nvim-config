return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local status, bufferline = pcall(require, "bufferline")
    if not status then
      vim.notify("没有找到 bufferline", vim.log.levels.WARN)
      return
    end
    bufferline.setup({
      options = {
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            text_align = "left",
            separator = true,
          },
        },
      },
    })
  end,
}

