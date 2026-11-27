-- ====================================================================
-- THE MODERN DEVOPS NVIM OPTIONS BLUEPRINT
-- ====================================================================

-- 1. General System Performance
vim.opt.clipboard = "unnamedplus" -- Sync clipboard with your Fedora system
vim.opt.mouse = "a" -- Allow mouse scrolling/clicks if needed
vim.opt.updatetime = 250 -- Faster completion & cursorhold diagnostics
vim.opt.timeoutlen = 300 -- Faster keymap execution sequence response
vim.opt.termguicolors = true -- Full 24-bit RGB true color rendering

-- 2. Line Numbering & The Visual Grid
vim.opt.number = true -- Show absolute line number at cursor
vim.opt.relativenumber = true -- Show relative numbers (Crucial for fast jumping!)
vim.opt.signcolumn = "yes" -- Keep gutter open permanently (Prevents layout stutter)
vim.opt.cursorline = true -- Highlight the line your cursor is sitting on

-- 3. Search Mechanics
vim.opt.ignorecase = true -- Ignore case when typing search terms
vim.opt.smartcase = true -- Automatically switch to case-sensitive if caps typed
vim.opt.hlsearch = true -- Highlight all search text matches
vim.opt.incsearch = true -- Highlight matches dynamically as you type string

-- 4. Indentation & Tab Metrics (Global Fallback Layout)
vim.opt.tabstop = 4 -- Render a tab character as 4 spaces
vim.opt.softtabstop = 4 -- Number of spaces inserted when editing a tab
vim.opt.shiftwidth = 4 -- Number of spaces inserted for auto-indents
vim.opt.expandtab = true -- Convert all physical tab hits to spaces

-- 5. Text Splitting/Wrapping
vim.opt.wrap = false -- Long lines won't wrap around (Keep code clean)
vim.opt.scrolloff = 8 -- Keep 8 context lines visible above/below cursor

-- 6. Backup Controls (Speeds up saving files)
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

-- ====================================================================
-- MODERN NATIVE DEV & DEVOPS AUTOMATION ENGINE
-- ====================================================================

-- 1. Explicit Filetype Matrix Routing
vim.filetype.add({
	extension = {
		jsx = "javascriptreact",
		tsx = "typescriptreact",
		yaml = "yaml",
		yml = "yaml",
		dockerfile = "dockerfile",
	},
	pattern = {
		-- Match file variations like 'Dockerfile.prod' or 'dockerfile'
		[".*%.blade%.php"] = "blade",
		["Containerfile.*"] = "dockerfile",
		["Dockerfile.*"] = "dockerfile",
		["dockerfile.*"] = "dockerfile",
		-- Force .js files with markup hints to load with React capabilities
		[".*%.js"] = {
			priority = os.time(),
			function(path, bufnr)
				local lines = vim.api.nvim_buf_get_lines(bufnr, 0, 30, false)
				for _, line in ipairs(lines) do
					if line:match("import.*React") or line:match("from 'react'") then
						return "javascriptreact"
					end
				end
				return "javascript"
			end,
		},
	},
})

-- 2. Core Language Auto-Ignition Engine
local devops_speed_group = vim.api.nvim_create_augroup("DevOpsSpeedGroup", { clear = true })

-- 3. Standardized Tabs & Indentation Profiles
-- Keeps layouts looking clean across development and cloud platform code bases

vim.api.nvim_create_autocmd("FileType", {
	group = devops_speed_group,
	pattern = { "yaml", "html", "css", "blade", "yaml.docker-compose" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.softtabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- 4-space indentation
vim.api.nvim_create_autocmd("FileType", {
	group = devops_speed_group,
	pattern = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"python",
		"bash",
		"sh",
		"c",
		"cpp",
		"dockerfile",
		"php",
		"cs",
	},
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.softtabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = devops_speed_group,
	pattern = "blade",
	callback = function()
		vim.opt_local.autoindent = true
		vim.opt_local.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
