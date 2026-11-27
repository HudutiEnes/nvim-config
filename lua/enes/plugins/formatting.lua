require("conform").setup({
	formatters_by_ft = {
		-- General programming
		lua = { "stylua" },
		python = { "black" },
		c = { "clang_format" },
		cpp = { "clang_format" },
		cs = { "csharpier" },

		-- Laravel & PHP
		php = { "pint" },
		blade = { "blade_formatter" },

		-- JavaScript & TypeScript
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },

		-- Web development
		html = { "prettier" },
		css = { "prettier" },

		-- Configuration & documentation
		json = { "prettier" },
		yaml = { "prettier" },
		["yaml.docker-compose"] = { "prettier" },
		markdown = { "prettier" },

		-- DevOps & scripting
		sh = { "shfmt" },
		bash = { "shfmt" },
		terraform = { "terraform_fmt" },
		hcl = { "hclfmt" },
	},

	formatters = {
		blade_formatter = {
			command = "blade-formatter",
			args = { "--indent-size", "4", "--stdin" },
			stdin = true,
		},
		shfmt = {
			prepend_args = { "-i", "4" },
		},
	},

	format_on_save = false,
})
