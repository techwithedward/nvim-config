-- ripgrep-powered project-wide search & replace, with a live preview buffer.
return {
  "MagicDuck/grug-far.nvim",
  cmd = { "GrugFar", "GrugFarWithin" },
  keys = {
    {
      "<leader>rr",
      function()
        require("grug-far").open({ transient = true })
      end,
      desc = "Search & replace (project)",
    },
    {
      "<leader>rw",
      function()
        require("grug-far").open({
          transient = true,
          prefills = { search = vim.fn.expand("<cword>") },
        })
      end,
      desc = "Search & replace word under cursor",
    },
  },
  opts = {
    headerMaxWidth = 80,
  },
}
