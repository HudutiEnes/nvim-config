local M = {}

function M.load()
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "nightbloom"

  local c = require("enes.theme.palette")

  local hl = {
    -- Editor UI
    Normal       = { fg = c.fg, bg = c.bg },
    NormalNC     = { fg = c.fg, bg = c.bg },
    NormalFloat  = { fg = c.fg, bg = c.bg_float },
    FloatBorder  = { fg = c.blue, bg = c.bg_float },
    FloatTitle   = { fg = c.purple, bg = c.bg_float, bold = true },
    Cursor       = { fg = c.bg, bg = c.fg },
    CursorLine   = { bg = c.bg_hl },
    CursorColumn = { bg = c.bg_hl },
    ColorColumn  = { bg = c.bg_hl },
    CursorLineNr = { fg = c.orange, bold = true },
    LineNr       = { fg = c.fg_gutter },
    SignColumn   = { fg = c.fg_gutter, bg = c.bg },
    FoldColumn   = { fg = c.comment, bg = c.bg },
    Folded       = { fg = c.blue, bg = c.bg_hl },
    Visual       = { bg = c.bg_visual },
    VisualNOS    = { bg = c.bg_visual },
    Search       = { fg = c.bg, bg = c.yellow },
    IncSearch    = { fg = c.bg, bg = c.orange },
    CurSearch    = { fg = c.bg, bg = c.orange },
    Substitute   = { fg = c.bg, bg = c.red },
    MatchParen   = { fg = c.orange, bold = true, underline = true },
    Pmenu        = { fg = c.fg, bg = c.bg_float },
    PmenuSel     = { bg = c.bg_visual, bold = true },
    PmenuSbar    = { bg = c.bg_hl },
    PmenuThumb   = { bg = c.border },
    StatusLine   = { fg = c.fg_dark, bg = c.bg_float },
    StatusLineNC = { fg = c.fg_gutter, bg = c.bg_dark },
    WinSeparator = { fg = c.border },
    VertSplit    = { fg = c.border },
    TabLine      = { fg = c.comment, bg = c.bg_dark },
    TabLineSel   = { fg = c.bg, bg = c.blue, bold = true },
    TabLineFill  = { bg = c.bg_dark },
    Directory    = { fg = c.blue },
    Title        = { fg = c.blue, bold = true },
    ErrorMsg     = { fg = c.red, bold = true },
    WarningMsg   = { fg = c.yellow },
    ModeMsg      = { fg = c.fg_dark, bold = true },
    MoreMsg      = { fg = c.teal },
    Question     = { fg = c.blue },
    NonText      = { fg = c.fg_gutter },
    Whitespace   = { fg = c.fg_gutter },
    SpecialKey   = { fg = c.fg_gutter },
    EndOfBuffer  = { fg = c.bg },
    Conceal      = { fg = c.comment },
    WildMenu     = { bg = c.bg_visual },

    -- Classic syntax
    Comment      = { fg = c.comment, italic = true },
    Constant     = { fg = c.orange },
    String       = { fg = c.green },
    Character    = { fg = c.green },
    Number       = { fg = c.orange },
    Boolean      = { fg = c.orange },
    Float        = { fg = c.orange },
    Identifier   = { fg = c.fg },
    Function     = { fg = c.blue },
    Statement    = { fg = c.purple },
    Conditional  = { fg = c.purple },
    Repeat       = { fg = c.purple },
    Label        = { fg = c.purple },
    Operator     = { fg = c.cyan },
    Keyword      = { fg = c.purple, italic = true },
    Exception    = { fg = c.magenta },
    PreProc      = { fg = c.cyan },
    Include      = { fg = c.purple },
    Define       = { fg = c.purple },
    Macro        = { fg = c.cyan },
    Type         = { fg = c.teal },
    StorageClass = { fg = c.purple },
    Structure    = { fg = c.teal },
    Typedef      = { fg = c.teal },
    Special      = { fg = c.cyan },
    SpecialChar  = { fg = c.magenta },
    Delimiter    = { fg = c.fg_dark },
    Debug        = { fg = c.orange },
    Underlined   = { underline = true },
    Error        = { fg = c.red },
    Todo         = { fg = c.bg, bg = c.yellow, bold = true },

    -- Treesitter
    ["@variable"]                = { fg = c.fg },
    ["@variable.builtin"]        = { fg = c.red },
    ["@variable.parameter"]      = { fg = c.yellow },
    ["@variable.member"]         = { fg = c.blue_light },
    ["@property"]                = { fg = c.blue_light },
    ["@field"]                   = { fg = c.blue_light },
    ["@constant"]                = { fg = c.orange },
    ["@constant.builtin"]        = { fg = c.orange, bold = true },
    ["@module"]                  = { fg = c.cyan },
    ["@string"]                  = { fg = c.green },
    ["@string.escape"]           = { fg = c.magenta },
    ["@string.regexp"]           = { fg = c.cyan },
    ["@function"]                = { fg = c.blue },
    ["@function.call"]           = { fg = c.blue },
    ["@function.builtin"]        = { fg = c.cyan },
    ["@function.method"]         = { fg = c.blue },
    ["@constructor"]             = { fg = c.yellow },
    ["@keyword"]                 = { fg = c.purple, italic = true },
    ["@keyword.function"]        = { fg = c.magenta, italic = true },
    ["@keyword.return"]          = { fg = c.magenta, italic = true },
    ["@keyword.operator"]        = { fg = c.purple },
    ["@operator"]                = { fg = c.cyan },
    ["@punctuation.delimiter"]   = { fg = c.fg_dark },
    ["@punctuation.bracket"]     = { fg = c.fg_dark },
    ["@type"]                    = { fg = c.teal },
    ["@type.builtin"]            = { fg = c.cyan },
    ["@attribute"]               = { fg = c.cyan },
    ["@tag"]                     = { fg = c.red },
    ["@tag.attribute"]           = { fg = c.yellow },
    ["@tag.delimiter"]           = { fg = c.fg_dark },
    ["@comment"]                 = { fg = c.comment, italic = true },
    ["@markup.heading"]          = { fg = c.blue, bold = true },
    ["@markup.strong"]           = { bold = true },
    ["@markup.italic"]           = { italic = true },
    ["@markup.link"]             = { fg = c.cyan, underline = true },
    ["@markup.raw"]              = { fg = c.green },

    -- LSP
    LspReferenceText  = { bg = c.bg_visual },
    LspReferenceRead  = { bg = c.bg_visual },
    LspReferenceWrite = { bg = c.bg_visual },
    LspInlayHint      = { fg = c.comment, bg = c.bg_hl },

    -- Diagnostics
    DiagnosticError            = { fg = c.red },
    DiagnosticWarn             = { fg = c.yellow },
    DiagnosticInfo             = { fg = c.cyan },
    DiagnosticHint             = { fg = c.teal },
    DiagnosticVirtualTextError = { fg = c.red,    bg = c.err_bg },
    DiagnosticVirtualTextWarn  = { fg = c.yellow, bg = c.warn_bg },
    DiagnosticVirtualTextInfo  = { fg = c.cyan,   bg = c.info_bg },
    DiagnosticVirtualTextHint  = { fg = c.teal,   bg = c.hint_bg },
    DiagnosticUnderlineError   = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn    = { undercurl = true, sp = c.yellow },
    DiagnosticUnderlineInfo    = { undercurl = true, sp = c.cyan },
    DiagnosticUnderlineHint    = { undercurl = true, sp = c.teal },

    -- Diff / Git
    DiffAdd      = { bg = c.diff_add },
    DiffChange   = { bg = c.diff_change },
    DiffDelete   = { bg = c.diff_delete },
    DiffText     = { bg = c.bg_visual },
    Added        = { fg = c.green },
    Changed      = { fg = c.blue },
    Removed      = { fg = c.red },
    GitSignsAdd    = { fg = c.green },
    GitSignsChange = { fg = c.blue },
    GitSignsDelete = { fg = c.red },

    -- Telescope
    TelescopeNormal         = { fg = c.fg, bg = c.bg_float },
    TelescopeBorder         = { fg = c.border, bg = c.bg_float },
    TelescopePromptNormal   = { fg = c.fg, bg = c.bg_hl },
    TelescopePromptBorder   = { fg = c.bg_hl, bg = c.bg_hl },
    TelescopePromptTitle    = { fg = c.bg, bg = c.magenta, bold = true },
    TelescopePreviewTitle   = { fg = c.bg, bg = c.green, bold = true },
    TelescopeResultsTitle   = { fg = c.bg, bg = c.blue, bold = true },
    TelescopeSelection      = { bg = c.bg_visual },
    TelescopeMatching       = { fg = c.orange, bold = true },

    -- nvim-cmp
    CmpItemAbbrMatch         = { fg = c.blue, bold = true },
    CmpItemAbbrMatchFuzzy    = { fg = c.blue, bold = true },
    CmpItemAbbrDeprecated    = { fg = c.comment, strikethrough = true },
    CmpItemKindFunction      = { fg = c.blue },
    CmpItemKindMethod        = { fg = c.blue },
    CmpItemKindVariable      = { fg = c.fg_dark },
    CmpItemKindKeyword       = { fg = c.purple },
    CmpItemKindClass         = { fg = c.yellow },
    CmpItemKindSnippet       = { fg = c.magenta },

    -- Indent guides / which-key / trees
    IblIndent        = { fg = c.bg_hl },
    IblScope         = { fg = c.purple },
    WhichKey         = { fg = c.cyan },
    WhichKeyGroup    = { fg = c.blue },
    WhichKeyDesc     = { fg = c.fg },
    NvimTreeNormal       = { fg = c.fg_dark, bg = c.bg_dark },
    NvimTreeFolderName   = { fg = c.blue },
    NvimTreeRootFolder   = { fg = c.purple, bold = true },
    NeoTreeNormal        = { fg = c.fg_dark, bg = c.bg_dark },
    NeoTreeNormalNC      = { fg = c.fg_dark, bg = c.bg_dark },
    NeoTreeDirectoryName = { fg = c.blue },
  }

  for group, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  -- :terminal colors
  local term = {
    c.bg_dark, c.red, c.green, c.yellow, c.blue, c.purple, c.cyan, c.fg_dark,
    c.comment, c.red, c.green, c.yellow, c.blue, c.magenta, c.teal, c.fg,
  }
  for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
