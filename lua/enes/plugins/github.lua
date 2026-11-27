require("github-theme").setup({
	options = {
		terminal_colors = true, --
		styles = {
			comments = "italic",
			keywords = "bold",
			types = "italic,bold",
		},
	},
})

--vim.cmd('colorscheme github_dark')
--vim.cmd('colorscheme github_dark_dimmed')
--vim.cmd('colorscheme github_dark_default')
