-- Mason
require("mason").setup()

-- Completion capabilities from Blink
local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("*", {
	capabilities = capabilities,
})

-- Lua LSP configuration
vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.config("laravel_lsp", {
	cmd = { "laravel-lsp" },
	filetypes = { "php", "blade" },
	root_dir = function(bufnr, on_dir)
		local root = vim.fs.root(bufnr, "artisan")

		if root then
			on_dir(root)
		end
	end,
})

vim.lsp.enable("laravel_lsp")

require("mason-lspconfig").setup({
	automatic_enable = true,
})
