vim.diagnostic.config({
	virtual_text = {
		prefix = "●", -- could be '■', '▶', etc.
		spacing = 2,
	},
	signs = true,
	underline = true,
	update_in_insert = true,
	severity_sort = true,
})
