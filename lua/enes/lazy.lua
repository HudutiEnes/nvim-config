local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	{ "lewis6991/gitsigns.nvim" },

	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {},
	},
	{
		"folke/trouble.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons", "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
		opts = { icons = false },
	},
	{
		"kevinhwang91/nvim-hlslens",
		config = function()
			require("hlslens").setup()
		end,
	},

	-- Theme
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"navarasu/onedark.nvim",
		priority = 1000, -- make sure to load this before all the other start plugins
		config = function()
			require("enes.plugins.onedark")
		end,
	},
	{
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		lazy = false, -- make sure we load this during startup if it is your main colorscheme
		priority = 1000, -- make sure to load this before all the other start plugins
		config = function()
			require("enes.plugins.github")
		end,
	},

	{ "ellisonleao/gruvbox.nvim", priority = 1000, config = true, opts = {} },
	{
		"rose-pine/neovim",
		config = function()
			require("enes.plugins.rose")
		end,
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},

	-- Syntax highlighting
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("enes.plugins.tresitter")
		end,
	},

	{
		"akinsho/toggleterm.nvim",
		version = "*",
		opts = {
			size = 12,
			open_mapping = [[<c-\>]],
			direction = "horizontal",
			start_in_insert = true,
			persist_size = true,
			shade_terminals = false,
		},
	},

	-- LSP and installer
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			require("enes.plugins.lsp")
		end,
	},
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{ "williamboman/mason-lspconfig.nvim" },

	-- Completion
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = {
			{
				"L3MON4D3/LuaSnip",
				version = "v2.*",
				dependencies = {
					"rafamadriz/friendly-snippets",
				},
			},
		},
		opts = {
			keymap = {
				preset = "super-tab",

				["<C-j>"] = { "select_next", "fallback" },
				["<C-k>"] = { "select_prev", "fallback" },
				["<S-Tab>"] = {
					"select_prev",
					"snippet_backward",
					"fallback",
				},
				["<CR>"] = { "fallback" },
			},

			snippets = {
				preset = "luasnip",
			},

			sources = {
				default = { "lsp", "path", "snippets", "buffer" },

				providers = {
					lsp = {
						score_offset = 5,
					},
					buffer = {
						score_offset = 3,
						min_keyword_length = 2,
					},
					path = {
						score_offset = 0,
					},
					snippets = {
						score_offset = -3,
					},
				},
			},

			fuzzy = {
				implementation = "prefer_rust_with_warning",
				frecency = {
					enabled = true,
				},
				use_proximity = true,
			},
			completion = {
				list = {
					selection = {
						preselect = true,
						auto_insert = false,
					},
				},

				menu = {
					max_height = 10,
				},

				documentation = {
					auto_show = true,
					auto_show_delay_ms = 500,
				},

				ghost_text = {
					enabled = false,
				},
			},

			signature = {
				enabled = true,
			},
		},
		config = function(_, opts)
			require("luasnip.loaders.from_vscode").lazy_load()
			require("enes.plugins.customsnip")
			require("blink.cmp").setup(opts)
		end,
	},

	-- Debugging
	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
		},
		config = function()
			require("enes.plugins.dap")
		end,
	},

	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("enes.plugins.lualine")
		end,
	},

	--Mini.nvim editing utils
	{
		"nvim-mini/mini.nvim",
		version = false,
		config = function()
			require("enes.plugins.mini")
		end,
	},
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		config = function()
			require("copilot").setup({
				suggestion = {
					enabled = true,
					debounce = 500,
					auto_trigger = true,
					keymap = {
						accept = "<M-a>",
						next = "<M-]>",
						prev = "<M-[>",
						dismiss = "<C-]>",
					},
				},
				panel = {
					enabled = false,
				},
				filetypes = {
					["*"] = false,
					cs = false,
					php = false,
					cpp = true,
				},
			})
		end,
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		config = function()
			require("enes.plugins.formatting")
		end,
	},
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		priority = 1000,

		config = function()
			require("tiny-inline-diagnostic").setup({
				preset = "modern",
			})

			-- Disable Neovim's default inline messages
			-- so they don't duplicate the plugin's messages.
			vim.diagnostic.config({
				virtual_text = false,
			})
		end,
	},
})
