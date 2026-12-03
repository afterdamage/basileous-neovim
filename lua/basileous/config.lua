local M = {}

---@class basileous.Config
M.defaults = {
  -- "auto" follows vim.o.background; "dark" or "light" forces a variant
  variant = "auto",
  -- leave the editor background unset so the terminal shows through
  transparent = false,
  -- darken inactive windows
  dim_inactive = false,
  -- set vim.g.terminal_color_0 .. 15 for :terminal
  terminal_colors = true,
  -- extra attributes merged into these syntax groups
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    types = {},
  },
  -- change palette colours before highlights are built: function(colors) end
  on_colors = function(_) end,
  -- change or add highlight groups: function(highlights, colors) end
  on_highlights = function(_highlights, _colors) end,
}

M.options = vim.deepcopy(M.defaults)

---@param opts? table
function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

return M
