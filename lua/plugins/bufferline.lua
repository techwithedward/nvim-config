-- VS Code-style tab bar at the top showing every open file.
return {
  "akinsho/bufferline.nvim",
  version = "*",
  lazy = false,
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Pin/unpin buffer" },
    { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<CR>", desc = "Close unpinned buffers" },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other buffers" },
    { "<leader>br", "<cmd>BufferLineCloseRight<CR>", desc = "Close buffers to the right" },
    { "<leader>bl", "<cmd>BufferLineCloseLeft<CR>", desc = "Close buffers to the left" },
  },
  opts = {
    options = {
      mode = "buffers",
      numbers = "none",
      close_command = "bdelete %d",
      right_mouse_command = "bdelete %d",
      left_mouse_command = "buffer %d",
      middle_mouse_command = "bdelete %d",
      indicator = { style = "underline" },
      buffer_close_icon = "✕",
      modified_icon = "●",
      close_icon = "✕",
      show_close_icon = false,
      show_buffer_close_icons = true,
      always_show_bufferline = true,
      separator_style = "thin",
      color_icons = true,
      show_buffer_icons = true,
      icon_size = 16,
      max_name_length = 30,
      tab_size = 20,
      enforce_regular_tabs = false,
      trim_namespace = true,
      diagnostics = false, -- keep the bar calm; diagnostics live in the editor
      offsets = {
        {
          filetype = "neo-tree",
          text = "Explorer",
          highlight = "Directory",
          separator = true,
        },
      },
    },
  },
  config = function(_, opts)
    require("bufferline").setup(opts)
    -- Bufferline defines its own highlight groups at setup time, so re-apply
    -- the muted palette afterwards (and on every ColorScheme event).
    require("highlights").apply()
  end,
}
