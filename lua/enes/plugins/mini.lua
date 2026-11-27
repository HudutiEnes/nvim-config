require("mini.ai").setup()
require("mini.surround").setup()
require("mini.comment").setup()
require("mini.bracketed").setup()
require("mini.trailspace").setup()
require("mini.pairs").setup()
require("mini.pick").setup()
require("mini.files").setup()
require("mini.splitjoin").setup()

local miniclue = require("mini.clue")

miniclue.setup({
	triggers = {
		{ mode = { "n", "x" }, keys = "<Leader>" },
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
		{ mode = { "n", "x" }, keys = "g" },
		{ mode = "n", keys = "z" },
		{ mode = "n", keys = "<C-w>" },
		{ mode = "i", keys = "<C-x>" },
	},

	clues = {
		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.z(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.builtin_completion(),
	},

	window = {
		delay = 300,
		config = {
			border = "rounded",
		},
	},
})

require("mini.move").setup({
	mappings = {
		left = "<M-h>",
		right = "<M-l>",
		down = "<M-j>",
		up = "<M-k>",

		line_left = "<M-h>",
		line_right = "<M-l>",
		line_down = "<M-j>",
		line_up = "<M-k>",
	},
})

require("mini.indentscope").setup({
	symbol = "▏", -- try "▏", "╎" or "┃" for other looks
	options = { try_as_border = true },
	draw = {
		delay = 0,
		-- total animation time in ms; swap easing/function to taste:
		-- gen_animation.linear / quadratic / cubic / quartic / exponential
		animation = require("mini.indentscope").gen_animation.cubic({
			easing = "in-out",
			duration = 140,
			unit = "total",
		}),
	},
})

-- no scope line in non-code buffers
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"help",
		"lazy",
		"mason",
		"neo-tree",
		"NvimTree",
		"alpha",
		"dashboard",
		"ministarter",
		"TelescopePrompt",
	},
	callback = function()
		vim.b.miniindentscope_disable = true
	end,
})
