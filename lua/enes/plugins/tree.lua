require("nvim-tree").setup({
	sort_by = "case_sensitive",
	view = {
		width = 35,
		side = "left",
	},
	renderer = {
		group_empty = true,
	},
	filters = {
		dotfiles = false,
	},
	git = {
		enable = true,
		ignore = false,
	},
})
