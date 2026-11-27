local mason_dap = require("mason-nvim-dap")
local dap = require("dap")

mason_dap.setup({
  ensure_installed = { "js", "python" },
  automatic_setup = true,
})

-- Optional: JS adapter setup (if needed manually)
-- dap.adapters.node2 = {
--   type = "executable",
--   command = "node",
--   args = { os.getenv("HOME") .. "/.local/share/nvim/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js" },
-- }

-- dap.configurations.javascript = {
--   {
--     type = "node2",
--     request = "launch",
--     program = "${file}",
--     cwd = vim.fn.getcwd(),
--     sourceMaps = true,
--     protocol = "inspector",
--     console = "integratedTerminal",
--   },
-- }


