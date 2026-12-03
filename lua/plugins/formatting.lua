return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = "ConformInfo",
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      rust = { "rustfmt", lsp_format = "fallback" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      json = { "jq" },
      markdown = { "prettier" },
      ["markdown.mdx"] = { "prettier" },
      ["_"] = { "trim_whitespace" },
    },
    formatters = {
      stylua = {
        -- Honour a project's own StyLua config. Otherwise use the config in
        -- this repo (2-space indent) instead of StyLua's default tabs, which
        -- would rewrite files on save.
        prepend_args = function(_, ctx)
          local dir = ctx.filename and vim.fs.dirname(ctx.filename) or vim.fn.getcwd()
          local found = vim.fs.find({ "stylua.toml", ".stylua.toml" }, {
            upward = true,
            path = dir,
          })[1]
          if found then
            return {}
          end
          return { "--config-path", vim.fn.stdpath("config") .. "/stylua.toml" }
        end,
      },
    },
    format_on_save = {
      timeout_ms = 1000,
      lsp_format = "fallback",
    },
  },
  config = function(_, opts)
    require("conform").setup(opts)
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  end,
}
