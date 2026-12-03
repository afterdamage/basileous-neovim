-- Basileous for Neovim
-- https://basileous.com

local config = require("basileous.config")

local M = {}

---@param opts? table
function M.setup(opts)
  config.setup(opts)
end

---@param variant? "dark"|"light"|"auto"
---@return "dark"|"light"
local function resolve(variant)
  variant = variant or config.options.variant
  if variant ~= "dark" and variant ~= "light" then
    variant = vim.o.background == "light" and "light" or "dark"
  end
  return variant
end

--- Palette for a variant (defaults to the configured or current one), after on_colors.
---@param variant? "dark"|"light"|"auto"
---@return table
function M.colors(variant)
  local c = vim.deepcopy(require("basileous.palette")[resolve(variant)])
  config.options.on_colors(c)
  return c
end

--- Load the colorscheme.
---@param variant? "dark"|"light"|"auto"
function M.load(variant)
  local requested = variant or config.options.variant
  local resolved = resolve(requested)

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  if vim.o.background ~= resolved then
    vim.o.background = resolved
  end

  local c = M.colors(resolved)
  local groups = require("basileous.groups").get(c, config.options)
  config.options.on_highlights(groups, c)

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  if config.options.terminal_colors then
    for i, color in ipairs(c.terminal) do
      vim.g["terminal_color_" .. (i - 1)] = color
    end
  end

  -- "basileous" follows 'background'; the named variants stay fixed
  if variant == "dark" or variant == "light" then
    vim.g.colors_name = "basileous-" .. resolved
  else
    vim.g.colors_name = "basileous"
  end
end

return M
