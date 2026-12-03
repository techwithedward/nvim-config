-- Highlight TODO / FIXME / HACK / NOTE comments and jump between them.
return {
  "folke/todo-comments.nvim",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    {
      "]t",
      function()
        require("todo-comments").jump_next()
      end,
      desc = "Next todo comment",
    },
    {
      "[t",
      function()
        require("todo-comments").jump_prev()
      end,
      desc = "Previous todo comment",
    },
    { "<leader>xt", "<cmd>TodoQuickFix<CR>", desc = "Todo comments (quickfix)" },
  },
  opts = {
    signs = true,
    merge_keywords = true,
  },
}
