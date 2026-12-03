-- Markdown is rendered in-editor by default. Toggle the current buffer between
-- the rendered view and raw (edit) view with <leader>um.
return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown", "gitcommit" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    {
      "<leader>um",
      function()
        require("render-markdown").buf_toggle()
      end,
      ft = "markdown",
      desc = "Toggle Markdown render/edit mode",
    },
  },
  opts = {
    enabled = true,
    preset = "none",
    heading = {
      position = "inline",
      width = "full",
    },
    code = {
      style = "full",
    },
    checkbox = {
      enabled = true,
    },
    completions = {
      lsp = { enabled = true },
    },
  },
}
