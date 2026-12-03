vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Make user-installed toolchains visible even when Neovim was launched
-- without sourcing the shell profile (for example from a desktop launcher).
local function prepend_path(dir)
  if vim.fn.isdirectory(dir) == 1 and not (vim.env.PATH or ""):find(dir, 1, true) then
    vim.env.PATH = dir .. ":" .. (vim.env.PATH or "")
  end
end

prepend_path(vim.fn.expand("~/.cargo/bin"))

-- Mason's Prettier / markdownlint are npm packages and need `node`. Fall back
-- to the newest nvm-managed Node when no system node is on PATH.
if vim.fn.executable("node") == 0 then
  local node_bins = vim.fn.glob(vim.fn.expand("~/.nvm/versions/node/*/bin"), false, true)
  table.sort(node_bins)
  if #node_bins > 0 then prepend_path(node_bins[#node_bins]) end
end

-- This Neovim build has no Perl interface (has("perl") == 0), so the optional
-- provider can never work and only adds warnings to :checkhealth.
vim.g.loaded_perl_provider = 0

-- No installed plugin uses the Ruby provider; leaving it on only produces a
-- "ruby and gem must be in $PATH" warning. Set this back to a function or
-- remove the line if you start using Ruby remote plugins.
vim.g.loaded_ruby_provider = 0

-- Use a dedicated virtualenv for the Python provider. The system Python is
-- externally managed, so installing `pynvim` there would need --break-system-packages.
local provider_venv = vim.fn.expand("~/.local/share/nvim/provider-venv")
if vim.fn.executable(provider_venv .. "/bin/python") == 1 then
  vim.g.python3_host_prog = provider_venv .. "/bin/python"
end

local opt = vim.opt

-- Indentation (kept from your original config)
opt.expandtab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4

-- Line numbers (kept from your original config)
opt.number = true
opt.relativenumber = true

-- Core editor behaviour
opt.termguicolors = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true
opt.hidden = true
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.splitbelow = true
opt.splitright = true
opt.signcolumn = "yes"
opt.cursorline = true
-- No `colorcolumn`: an always-on ruler drew a distracting vertical line
-- whenever the editing area was wide enough (side panel closed / maximized).
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.updatetime = 250
opt.timeoutlen = 400
opt.showmode = false
opt.completeopt = { "menu", "menuone", "noselect" }
opt.fillchars = { eob = " " }
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", extends = "›", precedes = "‹" }

-- Use zsh for :terminal, toggleterm, and shell commands when it is available.
-- toggleterm reads `vim.o.shell`, so this covers both terminal kinds.
local zsh = vim.fn.exepath("zsh")
if zsh ~= "" then opt.shell = zsh end

-- Treesitter-backed folding (parser-aware setup lives in lua/autocmds.lua)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = "v:lua.vim.treesitter.foldtext()"
opt.foldlevelstart = 99

opt.sessionoptions = "buffers,curdir,folds,help,tabpages,winsize,winpos,terminal"
