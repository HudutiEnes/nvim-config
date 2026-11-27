local treesitter = require("nvim-treesitter")

treesitter.setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

treesitter.install({
	"vimdoc",
	"c",
	"rust",
	"dockerfile",
	"jsdoc",
	"lua",
	"bash",
	"python",
	"cpp",
	"c_sharp",
	"php",
	"php_only",
	"blade",
	"html",
	"css",
	"javascript",
	"typescript",
	"tsx",
	"json",
	"yaml",
	"markdown",
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("TreesitterHighlighting", { clear = true }),
	callback = function(args)
		if vim.bo[args.buf].filetype == "php" then
			vim.cmd("syntax enable")
			vim.bo[args.buf].syntax = "php"
			vim.bo[args.buf].autoindent = true
			return
		end

		pcall(vim.treesitter.start, args.buf)
	end,
})
