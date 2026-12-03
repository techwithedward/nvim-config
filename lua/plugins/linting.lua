-- Rust linting is handled by rust-analyzer with `check.command = "clippy"`
-- (see lua/plugins/lsp-config.lua). Lua uses selene through nvim-lint.
return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      lua = { "selene" },
      markdown = { "markdownlint-cli2" },
      ["markdown.mdx"] = { "markdownlint-cli2" },
    }

    -- Point selene at our config so Neovim globals don't raise false warnings.
    lint.linters.selene.args = {
      "--display-style", "json",
      "--config", vim.fn.stdpath("config") .. "/selene.toml",
      "-",
    }

    -- Linters can declare `cmd` as a string, a list, or a function returning
    -- either. Resolve it so a tool that Mason is still installing (e.g.
    -- markdownlint-cli2 on first launch) is skipped instead of raising ENOENT.
    local function is_installed(linter)
      local cmd = linter.cmd
      if type(cmd) == "function" then
        cmd = cmd()
      end
      if type(cmd) == "table" then
        cmd = cmd[1]
      end
      return type(cmd) == "string" and vim.fn.executable(cmd) == 1
    end

    local group = vim.api.nvim_create_augroup("lint_on_save", { clear = true })
    vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter" }, {
      group = group,
      callback = function()
        pcall(lint.try_lint, nil, { filter = is_installed })
      end,
    })
  end,
}
