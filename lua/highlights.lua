-- Muted highlight overrides that blend with the terminal theme
-- (GNOME Ptyxis "Gruvbox Material", dark). Kept intentionally low-contrast:
-- a soft band for the current line and a calm selected tab in the top bar.

local M = {}

local palette = {
  band = "#32302f", -- Gruvbox Material bg1
  edge = "#3c3836", -- Gruvbox Material bg2
  text = "#d4be98", -- Gruvbox Material fg
  gray = "#a89984", -- Gruvbox Material gray
  dim = "#7c6f64", -- muted gray
  accent = "#d8a657", -- muted yellow for modified markers
}

function M.apply()
  local set = vim.api.nvim_set_hl

  -- Current line: a quiet horizontal band instead of a loud accent color.
  set(0, "CursorLine", { bg = palette.band })
  set(0, "CursorLineNr", { fg = palette.text, bg = palette.band, bold = false })
  set(0, "CursorLineSign", { bg = palette.band })
  set(0, "CursorLineFold", { bg = palette.band })

  -- Top buffer bar (bufferline.nvim). The selected file uses the same soft
  -- band as the current line so the two stay visually consistent.
  set(0, "BufferLineFill", { bg = "NONE", fg = palette.dim })
  set(0, "BufferLineBackground", { fg = palette.dim, bg = "NONE" })
  set(0, "BufferLineBuffer", { fg = palette.dim, bg = "NONE" })
  set(0, "BufferLineBufferVisible", { fg = palette.gray, bg = "NONE" })
  set(0, "BufferLineBufferSelected", { fg = palette.text, bg = palette.band, bold = true })
  set(0, "BufferLineIndicator", { fg = "NONE", bg = "NONE" })
  set(0, "BufferLineIndicatorVisible", { fg = palette.edge, bg = "NONE" })
  set(0, "BufferLineIndicatorSelected", { fg = palette.gray, bg = palette.band })
  set(0, "BufferLineSeparator", { fg = palette.edge, bg = "NONE" })
  set(0, "BufferLineSeparatorVisible", { fg = palette.edge, bg = "NONE" })
  set(0, "BufferLineSeparatorSelected", { fg = palette.band, bg = palette.band })
  set(0, "BufferLineCloseButton", { fg = palette.dim, bg = "NONE" })
  set(0, "BufferLineCloseButtonVisible", { fg = palette.gray, bg = "NONE" })
  set(0, "BufferLineCloseButtonSelected", { fg = palette.gray, bg = palette.band })
  set(0, "BufferLineModified", { fg = palette.accent, bg = "NONE" })
  set(0, "BufferLineModifiedVisible", { fg = palette.accent, bg = "NONE" })
  set(0, "BufferLineModifiedSelected", { fg = palette.accent, bg = palette.band })
  set(0, "BufferLineDuplicate", { fg = palette.dim, bg = "NONE", italic = true })
  set(0, "BufferLineDuplicateVisible", { fg = palette.gray, bg = "NONE", italic = true })
  set(0, "BufferLineDuplicateSelected", { fg = palette.gray, bg = palette.band, italic = true })
  set(0, "BufferLineOffsetSeparator", { fg = palette.edge, bg = "NONE" })
  set(0, "BufferLineTruncMarker", { fg = palette.dim, bg = "NONE" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("muted_highlights", { clear = true }),
  callback = function()
    vim.schedule(M.apply)
  end,
})

vim.schedule(M.apply)

return M
