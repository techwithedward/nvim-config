# Neovim IDE setup

Neovim 0.12+ configuration managed by [lazy.nvim](https://github.com/folke/lazy.nvim).
Focused on Lua and Rust, with a complete editing/LSP/debug workflow.

## What is included

- **LSP**: `lua_ls`, `rust_analyzer` (clippy), and `taplo` for TOML, installed
  via Mason. Configs load at startup, so buffers opened from the command line
  attach too
- **Completion**: nvim-cmp + LuaSnip + friendly snippets
- **Formatting**: conform.nvim with StyLua / rustfmt / shfmt / jq / Prettier,
  format-on-save
- **Linting**: selene (Lua) and markdownlint-cli2 (Markdown) via nvim-lint;
  clippy through rust-analyzer. Linters are skipped gracefully if their binary
  is not installed yet
- **Debugging**: nvim-dap + DAP UI + virtual text, codelldb for Rust (adapter
  auto-registered by mason-nvim-dap), osv for Lua
- **Navigation**: Telescope (+ fzf native), Neo-tree, Flash, Aerial outline, Trouble
- **Top bar**: bufferline showing every open file (VS Code-style tabs)
- **Markdown**: rendered in-editor by default, with a render/edit toggle;
  Prettier formatting + markdownlint on save
- **Search & replace**: grug-far for ripgrep-powered project-wide replace
- **Diagnostics**: tiny-inline-diagnostic for compact inline messages
- **Todos**: todo-comments highlights and jumps for TODO / FIXME / HACK / NOTE
- **Git**: gitsigns and lazygit (floating terminal)
- **UI**: Catppuccin, Lualine, which-key, dressing, notifications, sessions

## Keymaps

Press `<leader>` (Space) to see the which-key menu. The main ones:

| Keys                                        | Action                                               |
| ------------------------------------------- | ---------------------------------------------------- |
| `<C-p>` / `<leader>ff`                      | Find files                                           |
| `<leader>fg` / `<leader>fc`                 | Live grep / grep word under cursor                   |
| `<C-n>`                                     | Toggle Neo-tree                                      |
| `<leader>o`                                 | Toggle symbol outline                                |
| `<leader>xx` / `<leader>xX`                 | Workspace / buffer diagnostics                       |
| `K`, `gd`, `gr`, `<leader>ca`, `<leader>cr` | Hover, definition, references, code action, rename   |
| `[d` / `]d`                                 | Previous / next diagnostic                           |
| `<leader>cf`                                | Format buffer                                        |
| `<F5>` / `<F9>` / `<F10>` / `<F11>`         | Continue / breakpoint / step over / step into        |
| `<leader>du`                                | Toggle debug UI                                      |
| `<leader>dl`                                | Launch Lua debug server (osv)                        |
| `<leader>gg`                                | Lazygit                                              |
| `]h` / `[h` / `<leader>hs`                  | Next hunk / previous hunk / stage hunk               |
| `<leader>ss` / `<leader>sl`                 | Save / restore session                               |
| `<leader>tt` / `<C-\>`                      | Floating / default terminal                          |
| `<leader>bp` / `<leader>bo`                 | Pin buffer / close other buffers                     |
| `<leader>br` / `<leader>bl`                 | Close buffers to the right / left                    |
| `<leader>um`                                | Toggle Markdown render / edit mode (current buffer)  |
| `<leader>rr` / `<leader>rw`                 | Project search & replace / replace word under cursor |
| `<leader>xt`                                | Send todo comments to the quickfix list              |
| `]t` / `[t`                                 | Next / previous todo comment                         |

## Markdown

Markdown files are **rendered by default** (headings, bullets, checkboxes,
tables, code blocks, links). Press `<leader>um` in a Markdown buffer to flip
between the rendered view and raw Markdown editing; press it again to restore
the rendered view. The toggle is per-buffer, so other Markdown buffers keep
their state.

Markdown is formatted with Prettier and linted with markdownlint-cli2 on save.
Run `:RenderMarkdown buf_toggle` manually if you prefer the command for the
current buffer.

## Colours

The current-line highlight and the selected file in the top bar use a muted
Gruvbox-Material-inspired band (`#32302f`) to match the terminal (GNOME Ptyxis,
dark) instead of a bright accent colour. Override them in
`lua/highlights.lua` if the terminal palette changes.

The old 100-column ruler (`colorcolumn`) was removed: it drew a vertical line
whenever the editing area was wide enough (side panel closed or window
maximized).

## Setup notes

- Plugins and tools are installed automatically. Check with `:Lazy` and `:Mason`.
- `ripgrep` is detected automatically (currently `/usr/bin/rg`). If it is ever
  missing, `bin/vimgrep` is used as a fallback for Telescope's live grep.
- Neovim's `:terminal`, both toggleterm layouts, and `:!`/`system()` shell
  commands use `zsh` when it is on `PATH`; otherwise the default shell is kept.
  Press `<C-\>` or `<leader>tt` to open a terminal.
- To debug Lua code: run `<leader>dl` in the Neovim instance running the code,
  open the source in another Neovim instance, set a breakpoint with `<F9>`, and
  press `<F5>` to attach.
- Rust support uses the stable toolchain from rustup (`~/.cargo/bin`), which
  Neovim adds to `PATH` automatically even when launched from a desktop icon.
  `rustfmt` and `clippy` come with the default rustup profile, so formatting and
  clippy diagnostics work without extra setup.
- Rust debugging uses codelldb from Mason. It is preinstalled, and
  `mason-nvim-dap` registers the adapter plus the LLDB launch configurations
  used by `dap.configurations.rust`. Build your binary with debug symbols
  (`cargo build`), open it, then `<F5>` and pick the executable path.
- Prettier and markdownlint-cli2 are npm packages and need Node. If no system
  `node` is on `PATH`, Neovim automatically uses the newest nvm-managed Node
  (`~/.nvm/versions/node/*/bin`) so these tools keep working. The Node provider
  package (`neovim@5.5.0`) is installed globally under that nvm version.
- The Python provider uses a dedicated virtualenv at
  `~/.local/share/nvim/provider-venv` with `pynvim`, because the system Python
  is externally managed. Delete the venv to fall back to the built-in Python.
- The Perl and Ruby providers are disabled: this Neovim build has no Perl
  interface, and no plugin uses Ruby remote plugins. Remove the
  `loaded_perl_provider` / `loaded_ruby_provider` lines in `lua/options.lua`
  if you start using them.
- LuaRocks support in lazy.nvim is disabled (`rocks.enabled = false`) because
  no plugin requires it; otherwise `:checkhealth` tries to bootstrap hererocks.
- Lua formatting style (2-space indent) is pinned in `stylua.toml`, so
  format-on-save leaves this config consistent. Files inside a project with
  their own `stylua.toml` / `.stylua.toml` use that project's settings instead.
- Only one LSP attaches per buffer. Mason would otherwise enable `stylua` as a
  second Lua client; it is excluded because conform.nvim handles formatting.
- `.markdownlint.json` relaxes the 80-column rule (`MD013`) for documentation
  tables in this repo, so editing `README.md` stays lint-clean.
- Run `:checkhealth` after changes to diagnose issues.

## Dotfiles

Shell and terminal configs are tracked in this repo and symlinked into your
home directory, so editing them in place updates the tracked copies:

| Live path                  | Tracked copy             |
| -------------------------- | ------------------------ |
| `~/.zshrc`                 | `dotfiles/zshrc`         |
| `~/.zshenv`                | `dotfiles/zshenv`        |
| `~/.config/zsh/devops.zsh` | `dotfiles/devops.zsh`    |
| `~/.tmux.conf`             | `dotfiles/tmux.conf`     |
| `~/.config/starship.toml`  | `dotfiles/starship.toml` |

If you move or re-clone the repo, recreate the links with:

```sh
~/.config/nvim/dotfiles/install.sh
```

## Troubleshooting

- **`Invalid 'border'` from toggleterm** — borders must be a valid preset.
  This config uses `"curved"` (not `"curvy"`) in `lua/plugins/terminal.lua`.
- **`cargo not found` on `.rs` files** — `rust_analyzer` needs the Rust
  toolchain. Install it with `rustup`; `~/.cargo/bin` is added to `PATH` on
  startup.
- **`env: 'node': No such file or directory`** — a Mason npm tool cannot find
  Node. Installing Node via nvm is enough; the config falls back to the newest
  nvm version automatically.
- **A linter reports `ENOENT`** — the tool is not installed yet. Install it with
  `:MasonInstall <name>`; until then the linter is skipped instead of erroring.
- **`:checkhealth` warnings about luarocks, Ruby, PHP, Java, Julia** — these
  are unused language runtimes. They do not affect Lua, Rust, Markdown, or
  TOML support and can be ignored. LuaRocks is disabled in lazy.nvim; Mason
  still lists it because no `luarocks` binary is on `PATH`.
- **`Nvim 0.12.7 is available`** — an upstream release notice, not a config
  problem. Update Neovim through your system package manager when convenient.
