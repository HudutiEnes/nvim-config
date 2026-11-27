local M = {}

function M.load()
	vim.cmd("hi clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end
	vim.o.termguicolors = true
	vim.o.background = "dark"
	vim.g.colors_name = "amethyst"

	local c = require("enes.theme.amethyst.palette")

	local hl = {

		-- Editor UI
		Normal = { fg = c.fg, bg = c.bg },
		NormalNC = { fg = c.fg, bg = c.bg },

		NormalFloat = { fg = c.fg, bg = c.bg_float },
		FloatBorder = { fg = c.purple, bg = c.bg_float },
		FloatTitle = { fg = c.magenta, bg = c.bg_float, bold = true },

		Cursor = { fg = c.bg, bg = c.lilac },
		CursorLine = { bg = c.bg_hl },
		CursorColumn = { bg = c.bg_hl },
		ColorColumn = { bg = c.bg_hl },

		CursorLineNr = { fg = c.yellow, bold = true },
		LineNr = { fg = c.fg_gutter },
		SignColumn = { fg = c.fg_gutter, bg = c.bg },

		FoldColumn = { fg = c.comment, bg = c.bg },
		Folded = { fg = c.purple, bg = c.bg_hl },

		Visual = { bg = c.bg_visual },
		VisualNOS = { bg = c.bg_visual },

		Search = { fg = c.bg_dark, bg = c.yellow },
		IncSearch = { fg = c.bg_dark, bg = c.pink },
		CurSearch = { fg = c.bg_dark, bg = c.pink },
		Substitute = { fg = c.bg_dark, bg = c.red },

		MatchParen = {
			fg = c.yellow,
			bg = c.bg_visual,
			bold = true,
			underline = true,
		},

		Pmenu = { fg = c.fg, bg = c.bg_float },
		PmenuSel = {
			fg = c.lilac,
			bg = c.bg_visual,
			bold = true,
		},
		PmenuSbar = { bg = c.bg_hl },
		PmenuThumb = { bg = c.purple },

		StatusLine = { fg = c.fg_mid, bg = c.bg_bar },
		StatusLineNC = { fg = c.fg_gutter, bg = c.bg_dark },

		WinSeparator = { fg = c.border },
		VertSplit = { fg = c.border },

		TabLine = { fg = c.comment, bg = c.bg_dark },
		TabLineSel = { fg = c.bg_dark, bg = c.purple, bold = true },
		TabLineFill = { bg = c.bg_dark },

		Directory = { fg = c.cyan },
		Title = { fg = c.magenta, bold = true },

		ErrorMsg = { fg = c.red, bold = true },
		WarningMsg = { fg = c.yellow },
		ModeMsg = { fg = c.fg_mid, bold = true },
		MoreMsg = { fg = c.teal },
		Question = { fg = c.purple },

		NonText = { fg = c.fg_gutter },
		Whitespace = { fg = c.fg_gutter },
		SpecialKey = { fg = c.fg_gutter },
		EndOfBuffer = { fg = c.bg },
		Conceal = { fg = c.comment },
		WildMenu = { fg = c.lilac, bg = c.bg_visual },

		-- Classic syntax
		Comment = { fg = c.comment, italic = true },

		Constant = { fg = c.red },
		String = { fg = c.green },
		Character = { fg = c.green },
		Number = { fg = c.orange },
		Boolean = { fg = c.orange, bold = true },
		Float = { fg = c.orange },

		Identifier = { fg = c.fg_mid },
		Function = { fg = c.lilac },

		Statement = { fg = c.magenta },
		Conditional = { fg = c.magenta },
		Repeat = { fg = c.magenta },
		Label = { fg = c.magenta },
		Keyword = { fg = c.magenta },

		Operator = { fg = c.teal },
		Exception = { fg = c.red },

		PreProc = { fg = c.purple },
		Include = { fg = c.magenta },
		Define = { fg = c.magenta },
		Macro = { fg = c.blue },

		Type = { fg = c.yellow },
		StorageClass = { fg = c.magenta },
		Structure = { fg = c.yellow },
		Typedef = { fg = c.yellow },

		Special = { fg = c.cyan },
		SpecialChar = { fg = c.pink },
		Delimiter = { fg = c.fg_dark },
		Debug = { fg = c.orange },

		Underlined = { underline = true },
		Error = { fg = c.red },
		Todo = { fg = c.bg, bg = c.yellow, bold = true },

		-- Treesitter
		["@variable"] = { fg = c.fg_mid },
		["@variable.builtin"] = { fg = c.purple },
		["@variable.parameter"] = { fg = c.pink },
		["@variable.member"] = { fg = c.cyan },

		["@property"] = { fg = c.cyan },
		["@field"] = { fg = c.cyan },

		["@constant"] = { fg = c.red },
		["@constant.builtin"] = { fg = c.orange, bold = true },

		["@module"] = { fg = c.blue },

		["@string"] = { fg = c.green },
		["@string.escape"] = { fg = c.pink },
		["@string.regexp"] = { fg = c.teal },

		["@function"] = { fg = c.lilac },
		["@function.call"] = { fg = c.lilac },
		["@function.method"] = { fg = c.cyan },
		["@function.method.call"] = { fg = c.cyan },
		["@function.builtin"] = { fg = c.purple },

		["@constructor"] = { fg = c.yellow },

		["@keyword"] = { fg = c.magenta },
		["@keyword.function"] = { fg = c.purple, italic = true },
		["@keyword.return"] = { fg = c.red },
		["@keyword.operator"] = { fg = c.teal },
		["@keyword.conditional"] = { fg = c.magenta },
		["@keyword.repeat"] = { fg = c.magenta },
		["@keyword.exception"] = { fg = c.red },

		["@operator"] = { fg = c.teal },

		["@punctuation.delimiter"] = { fg = c.fg_dark },
		["@punctuation.bracket"] = { fg = c.fg_dark },
		["@punctuation.special"] = { fg = c.pink },

		["@type"] = { fg = c.yellow },
		["@type.builtin"] = { fg = c.orange },
		["@attribute"] = { fg = c.purple },
		["@tag"] = { fg = c.magenta },
		["@tag.attribute"] = { fg = c.lilac },
		["@tag.delimiter"] = { fg = c.fg_dark },

		["@comment"] = { fg = c.comment, italic = true },

		["@markup.heading"] = { fg = c.magenta, bold = true },
		["@markup.strong"] = { fg = c.yellow, bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.link"] = { fg = c.cyan, underline = true },
		["@markup.raw"] = { fg = c.green },

		-- LSP
		LspReferenceText = { bg = c.bg_visual },
		LspReferenceRead = { bg = c.bg_visual },
		LspReferenceWrite = { bg = c.bg_visual },
		LspInlayHint = { fg = c.comment, bg = c.bg_hl },

		-- Diagnostics
		DiagnosticError = { fg = c.red },
		DiagnosticWarn = { fg = c.yellow },
		DiagnosticInfo = { fg = c.cyan },
		DiagnosticHint = { fg = c.teal },
		DiagnosticVirtualTextError = { fg = c.red, bg = c.err_bg },
		DiagnosticVirtualTextWarn = { fg = c.yellow, bg = c.warn_bg },
		DiagnosticVirtualTextInfo = { fg = c.cyan, bg = c.info_bg },
		DiagnosticVirtualTextHint = { fg = c.teal, bg = c.hint_bg },
		DiagnosticUnderlineError = { undercurl = true, sp = c.red },
		DiagnosticUnderlineWarn = { undercurl = true, sp = c.yellow },
		DiagnosticUnderlineInfo = { undercurl = true, sp = c.cyan },
		DiagnosticUnderlineHint = { undercurl = true, sp = c.teal },

		-- Diff / Git
		DiffAdd = { bg = c.diff_add },
		DiffChange = { bg = c.diff_change },
		DiffDelete = { bg = c.diff_delete },
		DiffText = { bg = c.bg_visual },
		Added = { fg = c.green },
		Changed = { fg = c.blue },
		Removed = { fg = c.red },
		GitSignsAdd = { fg = c.green },
		GitSignsChange = { fg = c.blue },
		GitSignsDelete = { fg = c.red },

		-- Telescope
		TelescopeNormal = { fg = c.fg, bg = c.bg_float },
		TelescopeBorder = { fg = c.border, bg = c.bg_float },
		TelescopePromptNormal = { fg = c.fg, bg = c.bg_hl },
		TelescopePromptBorder = { fg = c.bg_hl, bg = c.bg_hl },
		TelescopePromptTitle = { fg = c.bg, bg = c.magenta, bold = true },
		TelescopePreviewTitle = { fg = c.bg, bg = c.green, bold = true },
		TelescopeResultsTitle = { fg = c.bg, bg = c.purple, bold = true },
		TelescopeSelection = { bg = c.bg_visual },
		TelescopeMatching = { fg = c.yellow, bold = true },

		-- blink.cmp
		BlinkCmpMenu = { fg = c.fg, bg = c.bg_float },
		BlinkCmpMenuBorder = { fg = c.border, bg = c.bg_float },
		BlinkCmpMenuSelection = {
			fg = c.lilac,
			bg = c.bg_visual,
			bold = true,
		},

		BlinkCmpLabel = { fg = c.fg_mid },
		BlinkCmpLabelDeprecated = {
			fg = c.comment,
			strikethrough = true,
		},
		BlinkCmpLabelMatch = {
			fg = c.yellow,
			bold = true,
		},
		BlinkCmpLabelDetail = { fg = c.fg_dark, italic = true },
		BlinkCmpLabelDescription = { fg = c.comment, italic = true },

		BlinkCmpKind = { fg = c.purple },
		BlinkCmpKindText = { fg = c.fg_mid },
		BlinkCmpKindMethod = { fg = c.cyan },
		BlinkCmpKindFunction = { fg = c.lilac },
		BlinkCmpKindConstructor = { fg = c.yellow },
		BlinkCmpKindField = { fg = c.cyan },
		BlinkCmpKindVariable = { fg = c.fg_mid },
		BlinkCmpKindClass = { fg = c.yellow },
		BlinkCmpKindInterface = { fg = c.yellow },
		BlinkCmpKindModule = { fg = c.blue },
		BlinkCmpKindProperty = { fg = c.cyan },
		BlinkCmpKindKeyword = { fg = c.magenta },
		BlinkCmpKindSnippet = { fg = c.pink },
		BlinkCmpKindConstant = { fg = c.orange },
		BlinkCmpKindEnum = { fg = c.yellow },
		BlinkCmpKindEnumMember = { fg = c.green },
		BlinkCmpKindOperator = { fg = c.teal },
		BlinkCmpKindReference = { fg = c.purple },
		BlinkCmpKindUnit = { fg = c.orange },
		BlinkCmpKindValue = { fg = c.orange },
		BlinkCmpKindColor = { fg = c.pink },
		BlinkCmpKindFile = { fg = c.cyan },
		BlinkCmpKindFolder = { fg = c.blue },
		BlinkCmpKindEvent = { fg = c.magenta },
		BlinkCmpKindStruct = { fg = c.yellow },
		BlinkCmpKindTypeParameter = { fg = c.yellow },

		BlinkCmpDoc = { fg = c.fg, bg = c.bg_float },
		BlinkCmpDocBorder = { fg = c.border, bg = c.bg_float },
		BlinkCmpSignatureHelp = { fg = c.fg, bg = c.bg_float },
		BlinkCmpSignatureHelpBorder = {
			fg = c.purple,
			bg = c.bg_float,
		},

		-- Static indent guides (if you also use indent-blankline) / which-key / trees
		IblIndent = { fg = c.bg_hl },
		IblScope = { fg = c.magenta },
		WhichKey = { fg = c.cyan },
		WhichKeyGroup = { fg = c.purple },
		WhichKeyDesc = { fg = c.fg },
		NvimTreeNormal = { fg = c.fg_dark, bg = c.bg_dark },
		NvimTreeFolderName = { fg = c.purple },
		NvimTreeRootFolder = { fg = c.magenta, bold = true },
		NeoTreeNormal = { fg = c.fg_dark, bg = c.bg_dark },
		NeoTreeNormalNC = { fg = c.fg_dark, bg = c.bg_dark },
		NeoTreeDirectoryName = { fg = c.purple },

		-- mini.indentscope
		MiniIndentscopeSymbol = { fg = c.lilac },
		MiniIndentscopeSymbolOff = { fg = c.comment },

		-- mini.cursorword / trailspace / jump / surround / hipatterns
		MiniCursorword = { bg = c.bg_visual },
		MiniCursorwordCurrent = { bg = c.bg_visual },

		MiniTrailspace = { bg = c.red },

		MiniJump = { fg = c.bg_dark, bg = c.yellow },
		MiniJump2dSpot = {
			fg = c.pink,
			bold = true,
			underline = true,
		},

		MiniSurround = { fg = c.bg_dark, bg = c.purple },

		MiniHipatternsFixme = {
			fg = c.bg_dark,
			bg = c.red,
			bold = true,
		},
		MiniHipatternsHack = {
			fg = c.bg_dark,
			bg = c.orange,
			bold = true,
		},
		MiniHipatternsTodo = {
			fg = c.bg_dark,
			bg = c.yellow,
			bold = true,
		},
		MiniHipatternsNote = {
			fg = c.bg_dark,
			bg = c.green,
			bold = true,
		},

		-- mini.diff
		MiniDiffSignAdd = { fg = c.green },
		MiniDiffSignChange = { fg = c.yellow },
		MiniDiffSignDelete = { fg = c.red },

		MiniDiffOverAdd = { bg = c.diff_add },
		MiniDiffOverChange = { bg = c.diff_change },
		MiniDiffOverDelete = { bg = c.diff_delete },

		-- mini.starter
		MiniStarterHeader = { fg = c.lilac, bold = true },
		MiniStarterFooter = { fg = c.comment, italic = true },
		MiniStarterSection = { fg = c.magenta },
		MiniStarterItem = { fg = c.fg_mid },
		MiniStarterItemPrefix = { fg = c.yellow },
		MiniStarterItemBullet = { fg = c.border },
		MiniStarterQuery = { fg = c.cyan, bold = true },
		MiniStarterCurrent = {
			fg = c.lilac,
			bold = true,
		},

		-- mini.pick
		MiniPickNormal = { fg = c.fg, bg = c.bg_float },
		MiniPickBorder = { fg = c.border, bg = c.bg_float },
		MiniPickBorderBusy = { fg = c.yellow, bg = c.bg_float },
		MiniPickBorderText = {
			fg = c.lilac,
			bg = c.bg_float,
			bold = true,
		},
		MiniPickPrompt = { fg = c.yellow, bg = c.bg_hl },
		MiniPickMatchCurrent = { bg = c.bg_visual },
		MiniPickMatchRanges = { fg = c.yellow, bold = true },
		MiniPickPreviewLine = { bg = c.bg_hl },
		MiniPickPreviewRegion = { bg = c.bg_visual },

		-- mini.files
		MiniFilesNormal = { fg = c.fg, bg = c.bg_float },
		MiniFilesBorder = { fg = c.border, bg = c.bg_float },
		MiniFilesTitle = { fg = c.purple, bg = c.bg_float },
		MiniFilesTitleFocused = {
			fg = c.lilac,
			bg = c.bg_float,
			bold = true,
		},
		MiniFilesDirectory = { fg = c.cyan },
		MiniFilesFile = { fg = c.fg_mid },

		-- mini.notify
		MiniNotifyNormal = { fg = c.fg, bg = c.bg_float },
		MiniNotifyBorder = { fg = c.border, bg = c.bg_float },
		MiniNotifyTitle = { fg = c.lilac, bold = true },

		-- mini.clue
		MiniClueBorder = { fg = c.border, bg = c.bg_float },
		MiniClueTitle = {
			fg = c.lilac,
			bg = c.bg_float,
			bold = true,
		},
		MiniClueNextKey = { fg = c.yellow },
		MiniClueDescGroup = { fg = c.purple },
		MiniClueDescSingle = { fg = c.fg_mid },
	}

	for group, spec in pairs(hl) do
		vim.api.nvim_set_hl(0, group, spec)
	end

	-- :terminal colors
	local term = {
		c.bg_dark,
		c.red,
		c.green,
		c.yellow,
		c.blue,
		c.purple,
		c.cyan,
		c.fg_dark,
		c.comment,
		c.red,
		c.green,
		c.yellow,
		c.blue,
		c.magenta,
		c.teal,
		c.fg,
	}
	for i, color in ipairs(term) do
		vim.g["terminal_color_" .. (i - 1)] = color
	end
end

return M
