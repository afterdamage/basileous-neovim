local blend = require("basileous.util").blend

local M = {}

---@param c table palette
---@param o basileous.Config options
---@return table<string, vim.api.keyset.highlight>
function M.get(c, o)
  local s = o.styles
  local function style(base, extra)
    return vim.tbl_extend("force", base, extra or {})
  end

  local bg = o.transparent and "NONE" or c.bg
  local bg_side = o.transparent and "NONE" or c.bg_dark
  local bg_float = o.transparent and "NONE" or c.bg_float
  local bg_nc = (o.dim_inactive and not o.transparent) and c.bg_dark or bg

  local diag = {
    Error = c.red,
    Warn = c.yellow,
    Info = c.blue,
    Hint = c.cyan,
    Ok = c.green,
  }

  local g = {
    -- Editor ---------------------------------------------------------------
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = bg_nc },
    NormalFloat = { fg = c.fg, bg = bg_float },
    FloatBorder = { fg = c.border_float, bg = bg_float },
    FloatTitle = { fg = c.accent, bg = bg_float, bold = true },
    FloatFooter = { fg = c.muted, bg = bg_float },
    WinSeparator = { fg = c.border, bold = true },
    VertSplit = { link = "WinSeparator" },
    Cursor = { fg = c.bg, bg = c.accent },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    TermCursor = { link = "Cursor" },
    CursorLine = { bg = c.bg_highlight },
    CursorColumn = { bg = c.bg_highlight },
    ColorColumn = { bg = c.bg_highlight },
    LineNr = { fg = c.subtle },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },
    CursorLineNr = { fg = c.accent, bold = true },
    SignColumn = { fg = c.subtle, bg = bg },
    FoldColumn = { fg = c.subtle, bg = bg },
    Folded = { fg = c.muted, bg = c.bg_highlight },
    Visual = { bg = c.bg_visual },
    VisualNOS = { bg = c.bg_visual },
    Search = { fg = c.bg, bg = c.yellow },
    IncSearch = { fg = c.bg, bg = c.accent },
    CurSearch = { link = "IncSearch" },
    Substitute = { fg = c.bg, bg = c.magenta },
    MatchParen = { fg = c.accent, bold = true, underline = true },
    NonText = { fg = c.subtle },
    Whitespace = { fg = c.subtle },
    SpecialKey = { fg = c.subtle },
    EndOfBuffer = { fg = o.transparent and c.subtle or c.bg },
    Conceal = { fg = c.muted },
    Directory = { fg = c.blue },
    Title = { fg = c.accent, bold = true },
    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.yellow },
    MoreMsg = { fg = c.green },
    ModeMsg = { fg = c.fg, bold = true },
    Question = { fg = c.blue },
    MsgArea = { fg = c.fg },
    Pmenu = { fg = c.fg, bg = c.bg_float },
    PmenuSel = { bg = c.bg_visual, bold = true },
    PmenuSbar = { bg = c.bg_highlight },
    PmenuThumb = { bg = c.subtle },
    PmenuKind = { fg = c.cyan, bg = c.bg_float },
    PmenuKindSel = { fg = c.cyan, bg = c.bg_visual },
    PmenuExtra = { fg = c.muted, bg = c.bg_float },
    PmenuExtraSel = { fg = c.muted, bg = c.bg_visual },
    PmenuMatch = { fg = c.accent, bold = true },
    PmenuMatchSel = { fg = c.accent, bg = c.bg_visual, bold = true },
    WildMenu = { link = "PmenuSel" },
    StatusLine = { fg = c.fg_alt, bg = c.bg_dark },
    StatusLineNC = { fg = c.muted, bg = c.bg_dark },
    TabLine = { fg = c.muted, bg = c.bg_dark },
    TabLineFill = { bg = c.bg_dark },
    TabLineSel = { fg = c.fg, bg = c.bg, bold = true },
    WinBar = { fg = c.fg_alt, bg = bg },
    WinBarNC = { fg = c.muted, bg = bg },
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.yellow, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.purple, undercurl = true },
    QuickFixLine = { bg = c.bg_visual, bold = true },
    DiffAdd = { bg = blend(c.green, c.bg, 0.15) },
    DiffChange = { bg = blend(c.blue, c.bg, 0.12) },
    DiffDelete = { bg = blend(c.red, c.bg, 0.15) },
    DiffText = { bg = blend(c.blue, c.bg, 0.3) },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },
    healthError = { fg = c.red },
    healthSuccess = { fg = c.green },
    healthWarning = { fg = c.yellow },

    -- Syntax ---------------------------------------------------------------
    Comment = style({ fg = c.muted }, s.comments),
    Constant = { fg = c.purple },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.purple },
    Boolean = { fg = c.purple },
    Float = { fg = c.purple },
    Identifier = style({ fg = c.fg }, s.variables),
    Function = style({ fg = c.blue }, s.functions),
    Statement = { fg = c.red },
    Conditional = { fg = c.red },
    Repeat = { fg = c.red },
    Label = { fg = c.yellow },
    Operator = { fg = c.magenta },
    Keyword = style({ fg = c.red }, s.keywords),
    Exception = { fg = c.red },
    PreProc = { fg = c.magenta },
    Include = { fg = c.red },
    Define = { fg = c.magenta },
    Macro = { fg = c.magenta },
    PreCondit = { fg = c.magenta },
    Type = style({ fg = c.cyan }, s.types),
    StorageClass = { fg = c.red },
    Structure = { fg = c.cyan },
    Typedef = { fg = c.cyan },
    Special = { fg = c.magenta },
    SpecialChar = { fg = c.magenta },
    Tag = { fg = c.red },
    Delimiter = { fg = c.fg_alt },
    SpecialComment = { fg = c.muted, bold = true },
    Debug = { fg = c.orange },
    Underlined = { underline = true },
    Ignore = { fg = c.subtle },
    Error = { fg = c.red },
    Todo = { fg = c.bg, bg = c.yellow, bold = true },

    -- Treesitter -----------------------------------------------------------
    ["@variable"] = style({ fg = c.fg }, s.variables),
    ["@variable.builtin"] = { fg = c.red, italic = true },
    ["@variable.parameter"] = { fg = c.orange, italic = true },
    ["@variable.parameter.builtin"] = { fg = c.orange, italic = true },
    ["@variable.member"] = { fg = c.fg_alt },

    ["@constant"] = { link = "Constant" },
    ["@constant.builtin"] = { fg = c.purple },
    ["@constant.macro"] = { fg = c.magenta },

    ["@module"] = { fg = c.yellow },
    ["@module.builtin"] = { fg = c.yellow, italic = true },
    ["@label"] = { link = "Label" },

    ["@string"] = { link = "String" },
    ["@string.documentation"] = { fg = c.muted },
    ["@string.regexp"] = { fg = c.orange },
    ["@string.escape"] = { fg = c.magenta },
    ["@string.special"] = { fg = c.magenta },
    ["@string.special.symbol"] = { fg = c.purple },
    ["@string.special.url"] = { fg = c.blue, underline = true },
    ["@string.special.path"] = { fg = c.blue },

    ["@character"] = { link = "Character" },
    ["@character.special"] = { fg = c.magenta },

    ["@boolean"] = { link = "Boolean" },
    ["@number"] = { link = "Number" },
    ["@number.float"] = { link = "Float" },

    ["@type"] = style({ fg = c.cyan }, s.types),
    ["@type.builtin"] = { fg = c.cyan, italic = true },
    ["@type.definition"] = { fg = c.cyan },
    ["@attribute"] = { fg = c.yellow },
    ["@attribute.builtin"] = { fg = c.yellow, italic = true },
    ["@property"] = { fg = c.fg_alt },

    ["@function"] = style({ fg = c.blue }, s.functions),
    ["@function.builtin"] = { fg = c.blue, italic = true },
    ["@function.call"] = { link = "@function" },
    ["@function.macro"] = { fg = c.magenta },
    ["@function.method"] = { link = "@function" },
    ["@function.method.call"] = { link = "@function" },
    ["@constructor"] = { fg = c.cyan },
    ["@operator"] = { link = "Operator" },

    ["@keyword"] = style({ fg = c.red }, s.keywords),
    ["@keyword.coroutine"] = { link = "@keyword" },
    ["@keyword.function"] = { link = "@keyword" },
    ["@keyword.operator"] = { fg = c.magenta },
    ["@keyword.import"] = { link = "@keyword" },
    ["@keyword.type"] = { link = "@keyword" },
    ["@keyword.modifier"] = { link = "@keyword" },
    ["@keyword.repeat"] = { link = "@keyword" },
    ["@keyword.return"] = { link = "@keyword" },
    ["@keyword.debug"] = { fg = c.orange },
    ["@keyword.exception"] = { link = "@keyword" },
    ["@keyword.conditional"] = { link = "@keyword" },
    ["@keyword.conditional.ternary"] = { fg = c.magenta },
    ["@keyword.directive"] = { fg = c.magenta },
    ["@keyword.directive.define"] = { fg = c.magenta },

    ["@punctuation.delimiter"] = { fg = c.fg_alt },
    ["@punctuation.bracket"] = { fg = c.fg_alt },
    ["@punctuation.special"] = { fg = c.magenta },

    ["@comment"] = { link = "Comment" },
    ["@comment.documentation"] = { link = "Comment" },
    ["@comment.error"] = { fg = c.bg, bg = c.red, bold = true },
    ["@comment.warning"] = { fg = c.bg, bg = c.yellow, bold = true },
    ["@comment.todo"] = { fg = c.bg, bg = c.blue, bold = true },
    ["@comment.note"] = { fg = c.bg, bg = c.cyan, bold = true },

    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = c.accent, bold = true },
    ["@markup.heading.1"] = { fg = c.red, bold = true },
    ["@markup.heading.2"] = { fg = c.orange, bold = true },
    ["@markup.heading.3"] = { fg = c.yellow, bold = true },
    ["@markup.heading.4"] = { fg = c.green, bold = true },
    ["@markup.heading.5"] = { fg = c.cyan, bold = true },
    ["@markup.heading.6"] = { fg = c.purple, bold = true },
    ["@markup.quote"] = { fg = c.muted, italic = true },
    ["@markup.math"] = { fg = c.purple },
    ["@markup.link"] = { fg = c.blue },
    ["@markup.link.label"] = { fg = c.cyan },
    ["@markup.link.url"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.green },
    ["@markup.raw.block"] = { fg = c.fg_alt },
    ["@markup.list"] = { fg = c.magenta },
    ["@markup.list.checked"] = { fg = c.green },
    ["@markup.list.unchecked"] = { fg = c.muted },

    ["@diff.plus"] = { fg = c.green },
    ["@diff.minus"] = { fg = c.red },
    ["@diff.delta"] = { fg = c.yellow },

    ["@tag"] = { fg = c.red },
    ["@tag.builtin"] = { fg = c.red },
    ["@tag.attribute"] = { fg = c.yellow, italic = true },
    ["@tag.delimiter"] = { fg = c.muted },

    -- LSP semantic tokens ----------------------------------------------------
    ["@lsp.type.class"] = { link = "@type" },
    ["@lsp.type.enum"] = { link = "@type" },
    ["@lsp.type.enumMember"] = { link = "@constant" },
    ["@lsp.type.interface"] = { link = "@type" },
    ["@lsp.type.struct"] = { link = "@type" },
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.typeParameter"] = { link = "@type.definition" },
    ["@lsp.type.function"] = { link = "@function" },
    ["@lsp.type.method"] = { link = "@function.method" },
    ["@lsp.type.macro"] = { link = "@function.macro" },
    ["@lsp.type.decorator"] = { link = "@attribute" },
    ["@lsp.type.keyword"] = { link = "@keyword" },
    ["@lsp.type.comment"] = {},
    ["@lsp.type.variable"] = {},
    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.variable.readonly"] = { link = "@constant" },

    LspReferenceText = { bg = c.bg_visual },
    LspReferenceRead = { bg = c.bg_visual },
    LspReferenceWrite = { bg = c.bg_visual, underline = true },
    LspSignatureActiveParameter = { fg = c.orange, bold = true, underline = true },
    LspInlayHint = { fg = c.muted, bg = blend(c.muted, c.bg, 0.1), italic = true },
    LspCodeLens = { fg = c.muted },
    LspInfoBorder = { link = "FloatBorder" },
    DiagnosticUnnecessary = { fg = c.muted },
    DiagnosticDeprecated = { strikethrough = true },

    -- gitsigns ---------------------------------------------------------------
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.yellow },
    GitSignsDelete = { fg = c.red },
    GitSignsCurrentLineBlame = { fg = c.subtle, italic = true },

    -- telescope --------------------------------------------------------------
    TelescopeNormal = { link = "NormalFloat" },
    TelescopeBorder = { link = "FloatBorder" },
    TelescopeTitle = { link = "FloatTitle" },
    TelescopePromptPrefix = { fg = c.accent },
    TelescopeSelection = { fg = c.fg, bg = c.bg_visual, bold = true },
    TelescopeSelectionCaret = { fg = c.accent, bg = c.bg_visual },
    TelescopeMatching = { fg = c.accent, bold = true },
    TelescopeMultiSelection = { fg = c.purple },

    -- nvim-cmp ---------------------------------------------------------------
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrMatch = { fg = c.accent, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.accent },
    CmpItemAbbrDeprecated = { fg = c.muted, strikethrough = true },
    CmpItemMenu = { fg = c.muted },
    CmpItemKindDefault = { fg = c.cyan },
    CmpItemKindText = { fg = c.fg_alt },
    CmpItemKindFunction = { fg = c.blue },
    CmpItemKindMethod = { fg = c.blue },
    CmpItemKindConstructor = { fg = c.cyan },
    CmpItemKindVariable = { fg = c.fg },
    CmpItemKindField = { fg = c.fg_alt },
    CmpItemKindProperty = { fg = c.fg_alt },
    CmpItemKindKeyword = { fg = c.red },
    CmpItemKindSnippet = { fg = c.magenta },
    CmpItemKindClass = { fg = c.cyan },
    CmpItemKindStruct = { fg = c.cyan },
    CmpItemKindInterface = { fg = c.cyan },
    CmpItemKindEnum = { fg = c.cyan },
    CmpItemKindEnumMember = { fg = c.purple },
    CmpItemKindConstant = { fg = c.purple },
    CmpItemKindModule = { fg = c.yellow },
    CmpItemKindFile = { fg = c.fg_alt },
    CmpItemKindFolder = { fg = c.blue },
    CmpItemKindOperator = { fg = c.magenta },
    CmpItemKindTypeParameter = { fg = c.cyan },

    -- blink.cmp --------------------------------------------------------------
    BlinkCmpMenu = { link = "Pmenu" },
    BlinkCmpMenuBorder = { link = "FloatBorder" },
    BlinkCmpMenuSelection = { link = "PmenuSel" },
    BlinkCmpLabelMatch = { fg = c.accent, bold = true },
    BlinkCmpLabelDeprecated = { fg = c.muted, strikethrough = true },
    BlinkCmpKind = { fg = c.cyan },
    BlinkCmpSource = { fg = c.muted },
    BlinkCmpDoc = { link = "NormalFloat" },
    BlinkCmpDocBorder = { link = "FloatBorder" },
    BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },

    -- neo-tree ---------------------------------------------------------------
    NeoTreeNormal = { fg = c.fg, bg = bg_side },
    NeoTreeNormalNC = { fg = c.fg, bg = bg_side },
    NeoTreeWinSeparator = { fg = c.border, bg = bg_side },
    NeoTreeRootName = { fg = c.accent, bold = true },
    NeoTreeDirectoryName = { fg = c.fg },
    NeoTreeDirectoryIcon = { fg = c.blue },
    NeoTreeFileName = { fg = c.fg_alt },
    NeoTreeIndentMarker = { fg = c.subtle },
    NeoTreeExpander = { fg = c.subtle },
    NeoTreeGitAdded = { fg = c.green },
    NeoTreeGitModified = { fg = c.yellow },
    NeoTreeGitDeleted = { fg = c.red },
    NeoTreeGitUntracked = { fg = c.orange },
    NeoTreeGitConflict = { fg = c.magenta, bold = true },
    NeoTreeDimText = { fg = c.subtle },

    -- nvim-tree --------------------------------------------------------------
    NvimTreeNormal = { fg = c.fg, bg = bg_side },
    NvimTreeNormalNC = { fg = c.fg, bg = bg_side },
    NvimTreeWinSeparator = { fg = c.border, bg = bg_side },
    NvimTreeRootFolder = { fg = c.accent, bold = true },
    NvimTreeFolderName = { fg = c.fg },
    NvimTreeOpenedFolderName = { fg = c.fg, bold = true },
    NvimTreeFolderIcon = { fg = c.blue },
    NvimTreeIndentMarker = { fg = c.subtle },
    NvimTreeGitNew = { fg = c.green },
    NvimTreeGitDirty = { fg = c.yellow },
    NvimTreeGitDeleted = { fg = c.red },
    NvimTreeSpecialFile = { fg = c.magenta, underline = true },

    -- which-key --------------------------------------------------------------
    WhichKey = { fg = c.accent },
    WhichKeyGroup = { fg = c.cyan },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.muted },
    WhichKeyNormal = { link = "NormalFloat" },
    WhichKeyBorder = { link = "FloatBorder" },
    WhichKeyValue = { fg = c.muted },

    -- indent-blankline -------------------------------------------------------
    IblIndent = { fg = c.border, nocombine = true },
    IblWhitespace = { fg = c.border, nocombine = true },
    IblScope = { fg = c.border_float, nocombine = true },

    -- lazy.nvim / mason ------------------------------------------------------
    LazyH1 = { fg = c.bg, bg = c.accent, bold = true },
    LazyButton = { fg = c.fg, bg = c.bg_highlight },
    LazyButtonActive = { fg = c.bg, bg = c.accent, bold = true },
    LazySpecial = { fg = c.accent },
    LazyProgressDone = { fg = c.accent },
    LazyProgressTodo = { fg = c.subtle },
    MasonHeader = { fg = c.bg, bg = c.accent, bold = true },
    MasonHighlight = { fg = c.blue },
    MasonHighlightBlockBold = { fg = c.bg, bg = c.accent, bold = true },
    MasonMuted = { fg = c.muted },
    MasonMutedBlock = { fg = c.fg, bg = c.bg_highlight },

    -- flash.nvim -------------------------------------------------------------
    FlashBackdrop = { fg = c.subtle },
    FlashLabel = { fg = c.bg, bg = c.accent, bold = true },
    FlashMatch = { fg = c.fg, bg = c.bg_visual },
    FlashCurrent = { fg = c.bg, bg = c.yellow },

    -- trouble.nvim -----------------------------------------------------------
    TroubleNormal = { fg = c.fg, bg = bg_side },
    TroubleNormalNC = { fg = c.fg, bg = bg_side },

    -- nvim-notify ------------------------------------------------------------
    NotifyBackground = { bg = c.bg_float },

    -- snacks / dashboards ----------------------------------------------------
    SnacksDashboardHeader = { fg = c.accent },
    SnacksDashboardKey = { fg = c.yellow },
    SnacksDashboardDesc = { fg = c.fg },
    SnacksDashboardIcon = { fg = c.blue },
    SnacksDashboardFooter = { fg = c.muted },
    SnacksDashboardSpecial = { fg = c.magenta },
    SnacksPickerMatch = { fg = c.accent, bold = true },
    SnacksIndent = { fg = c.border, nocombine = true },
    SnacksIndentScope = { fg = c.border_float, nocombine = true },
    DashboardHeader = { fg = c.accent },
    DashboardFooter = { fg = c.muted },
    AlphaHeader = { fg = c.accent },
    AlphaButtons = { fg = c.fg },
    AlphaShortcut = { fg = c.yellow },
    AlphaFooter = { fg = c.muted },

    -- mini.nvim --------------------------------------------------------------
    MiniStatuslineModeNormal = { fg = c.bg, bg = c.accent, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg, bg = c.green, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg, bg = c.purple, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg, bg = c.orange, bold = true },
    MiniStatuslineModeCommand = { fg = c.bg, bg = c.yellow, bold = true },
    MiniStatuslineModeOther = { fg = c.bg, bg = c.cyan, bold = true },
    MiniStatuslineDevinfo = { fg = c.fg, bg = c.bg_highlight },
    MiniStatuslineFilename = { fg = c.fg_alt, bg = c.bg_dark },
    MiniStatuslineFileinfo = { fg = c.fg, bg = c.bg_highlight },
    MiniStatuslineInactive = { fg = c.muted, bg = c.bg_dark },
    MiniIndentscopeSymbol = { fg = c.border_float, nocombine = true },
  }

  -- Diagnostics
  for name, color in pairs(diag) do
    g["Diagnostic" .. name] = { fg = color }
    g["DiagnosticVirtualText" .. name] = { fg = color, bg = blend(color, c.bg, 0.1) }
    g["DiagnosticUnderline" .. name] = { sp = color, undercurl = true }
    g["DiagnosticFloating" .. name] = { fg = color }
    g["DiagnosticSign" .. name] = { fg = color }
    g["Notify" .. name:upper() .. "Border"] = { fg = color }
    g["Notify" .. name:upper() .. "Icon"] = { fg = color }
    g["Notify" .. name:upper() .. "Title"] = { fg = color, bold = true }
  end
  -- nvim-notify uses WARN/INFO/ERROR plus DEBUG/TRACE
  g.NotifyDEBUGBorder = { fg = c.muted }
  g.NotifyDEBUGIcon = { fg = c.muted }
  g.NotifyDEBUGTitle = { fg = c.muted, bold = true }
  g.NotifyTRACEBorder = { fg = c.purple }
  g.NotifyTRACEIcon = { fg = c.purple }
  g.NotifyTRACETitle = { fg = c.purple, bold = true }

  return g
end

return M
