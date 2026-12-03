-- Basileous palette
-- https://basileous.com

local M = {}

M.dark = {
  -- backgrounds
  bg = "#150c0d", -- stain
  bg_dark = "#100a0b", -- statusline, sidebars
  bg_darker = "#0b0708",
  bg_float = "#100a0b",
  bg_highlight = "#1e1214", -- cursorline
  bg_visual = "#3f1820", -- oxblood

  -- foregrounds
  fg = "#eee6e8",
  fg_alt = "#d4cacc",
  fg_bright = "#ffffff",
  muted = "#958a8c",
  subtle = "#5c4f52", -- line numbers, whitespace

  -- borders
  border = "#3f1820",
  border_float = "#6b2a37",

  -- accents
  accent = "#ff4d6d",
  red = "#ff4d6d", -- blood
  orange = "#ff8a4c", -- ember
  yellow = "#ffd166", -- gold
  green = "#a6f26b", -- absinthe
  cyan = "#4de8e0", -- glacier
  blue = "#6cb6ff", -- sapphire
  purple = "#b48cff", -- amethyst
  magenta = "#ff6ac1", -- rose
  brown = "#935230",

  -- terminal (ANSI 0-15)
  terminal = {
    "#1e1214", "#ff4d6d", "#a6f26b", "#ffd166", "#6cb6ff", "#ff6ac1", "#4de8e0", "#d4cacc",
    "#958a8c", "#ff7a92", "#bcf590", "#ffdc8c", "#b48cff", "#ff8fd0", "#7aeee8", "#ffffff",
  },
}

M.light = {
  -- backgrounds
  bg = "#f8f3f3", -- stained cream
  bg_dark = "#efe7e8",
  bg_darker = "#e5dbdc",
  bg_float = "#fffbfb",
  bg_highlight = "#efe7e8",
  bg_visual = "#f2d0d6", -- oxblood

  -- foregrounds
  fg = "#1c1415",
  fg_alt = "#3d3133",
  fg_bright = "#000000",
  muted = "#6f6466",
  subtle = "#b5a9ab",

  -- borders
  border = "#dcc2c7",
  border_float = "#d4a6af",

  -- accents
  accent = "#d6234a",
  red = "#d6234a", -- blood
  orange = "#b84a0a", -- ember
  yellow = "#946500", -- gold
  green = "#3f7d08", -- absinthe
  cyan = "#087a75", -- glacier
  blue = "#1c66cc", -- sapphire
  purple = "#7c4ddb", -- amethyst
  magenta = "#c2288a", -- rose
  brown = "#7a3f1e",

  -- terminal (ANSI 0-15)
  terminal = {
    "#1c1415", "#d6234a", "#3f7d08", "#946500", "#1c66cc", "#c2288a", "#087a75", "#6f6466",
    "#6f6466", "#b01a3c", "#336806", "#7a5300", "#7c4ddb", "#a01f72", "#066461", "#3d3133",
  },
}

return M
