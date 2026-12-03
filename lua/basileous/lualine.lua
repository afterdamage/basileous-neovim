-- Builds a lualine theme from a Basileous variant
return function(variant)
  local c = require("basileous").colors(variant)

  local function mode(color)
    return {
      a = { fg = c.bg, bg = color, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_highlight },
      c = { fg = c.fg_alt, bg = c.bg_dark },
    }
  end

  return {
    normal = mode(c.accent),
    insert = mode(c.green),
    visual = mode(c.purple),
    replace = mode(c.orange),
    command = mode(c.yellow),
    terminal = mode(c.cyan),
    inactive = {
      a = { fg = c.muted, bg = c.bg_dark },
      b = { fg = c.muted, bg = c.bg_dark },
      c = { fg = c.muted, bg = c.bg_dark },
    },
  }
end
