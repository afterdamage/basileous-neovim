# Basileous for Neovim

Dark and light [Basileous](https://basileous.com) colour schemes for [Neovim](https://neovim.io), with Treesitter, LSP and plugin support and a matching lualine theme.

Requires Neovim 0.9 or newer and a terminal with true colour.

## Install

[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "afterdamage/basileous-neovim",
  lazy = false,
  priority = 1000,
  config = function()
    require("basileous").setup({})
    vim.cmd.colorscheme("basileous")
  end,
}
```

[vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'afterdamage/basileous-neovim'
colorscheme basileous
```

## Variants

| Command | What you get |
|---------|--------------|
| `:colorscheme basileous` | Follows `background`: dark when it's `dark`, light when it's `light` |
| `:colorscheme basileous-dark` | Always dark |
| `:colorscheme basileous-light` | Always light |

With `basileous`, `:set background=light` switches to the light variant on the fly.

## Options

These are the defaults. Pass only what you want to change.

```lua
require("basileous").setup({
  variant = "auto",        -- "auto", "dark" or "light"
  transparent = false,     -- leave the background to the terminal
  dim_inactive = false,    -- darken windows that don't have focus
  terminal_colors = true,  -- colour :terminal with the Basileous palette
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    types = {},
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
})
```

Override a colour or a highlight group:

```lua
require("basileous").setup({
  on_colors = function(c)
    c.accent = c.magenta
  end,
  on_highlights = function(hl, c)
    hl.CursorLineNr = { fg = c.yellow, bold = true }
  end,
})
```

Get the palette for your own config: `require("basileous").colors()`.

## lualine

```lua
require("lualine").setup({ options = { theme = "basileous" } })
```

`basileous-dark` and `basileous-light` are also available as lualine themes.

## Supported plugins

Treesitter, LSP semantic tokens and diagnostics, gitsigns, telescope, nvim-cmp, blink.cmp, neo-tree, nvim-tree, which-key, indent-blankline, lazy.nvim, mason, flash, trouble, nvim-notify, snacks, dashboard, alpha, mini.statusline, mini.indentscope.

## Palette

| Name      | Dark      | Light     |
|-----------|-----------|-----------|
| Stain (background) | `#150c0d` | `#f8f3f3` |
| Foreground | `#eee6e8` | `#1c1415` |
| Oxblood (selection) | `#3f1820` | `#f2d0d6` |
| Blood     | `#ff4d6d` | `#d6234a` |
| Ember     | `#ff8a4c` | `#b84a0a` |
| Absinthe  | `#a6f26b` | `#3f7d08` |
| Gold      | `#ffd166` | `#946500` |
| Sapphire  | `#6cb6ff` | `#1c66cc` |
| Rose      | `#ff6ac1` | `#c2288a` |
| Glacier   | `#4de8e0` | `#087a75` |
| Amethyst  | `#b48cff` | `#7c4ddb` |

## License

[MIT](LICENSE)
