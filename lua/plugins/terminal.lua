return {
  "akinsho/toggleterm.nvim",
  version = "*",
  -- Load on demand for both the keymaps and the :ToggleTerm command.
  cmd = "ToggleTerm",
  keys = {
    { "<C-\\>", "<cmd>ToggleTerm<CR>", desc = "Toggle terminal" },
    { "<leader>tt", "<cmd>ToggleTerm direction=float<CR>", desc = "Floating terminal" },
    { "<leader>tg", function() _G._lazygit_toggle() end, desc = "Lazygit" },
  },
  opts = {
    size = 20,
    direction = "horizontal",
    shade_terminals = true,
    -- Toggleterm uses its own "curved" preset; "curvy" is invalid for
    -- nvim_open_win and raises `Invalid 'border': 'curvy'`.
    float_opts = { border = "curved" },
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    local Terminal = require("toggleterm.terminal").Terminal
    local lazygit = Terminal:new({
      cmd = "lazygit",
      hidden = true,
      direction = "float",
      close_on_exit = true,
    })

    function _G._lazygit_toggle() lazygit:toggle() end
  end,
}
