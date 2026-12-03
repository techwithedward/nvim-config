-- Clearer inline diagnostics that blend into the muted current-line band.
-- Neovim's built-in virtual text is disabled in lsp-config.lua to avoid
-- duplicate messages.
return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  priority = 1000,
  opts = {
    preset = "modern",
    transparent_bg = true,
    transparent_cursorline = true,
    options = {
      show_source = { enabled = false },
      enable_on_insert = false,
      multilines = { enabled = true },
      overflow = { mode = "wrap" },
    },
  },
  config = function(_, opts)
    require("tiny-inline-diagnostic").setup(opts)
    vim.diagnostic.config({ virtual_text = false })
  end,
}
