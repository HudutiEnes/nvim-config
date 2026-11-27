vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable Space's default behavior so it can be used as Leader.
vim.keymap.set({ "n", "v", "x", "o" }, "<Space>", "<Nop>", {
    noremap = true,
    silent = true,
})

local wk_ok, wk = pcall(require, "which-key")

-- =========================================================
-- SAVE / QUIT
-- =========================================================

vim.keymap.set("n", "<leader>w", "<cmd>write<cr>", {
    desc = "Save file",
})

vim.keymap.set("n", "<leader>q", "<cmd>quit<cr>", {
    desc = "Close window",
})

vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<cr>", {
    desc = "Close buffer",
})

-- =========================================================
-- TELESCOPE: FIND / SEARCH / NAVIGATE
-- =========================================================

vim.keymap.set("n", "<leader>ff", function()
    MiniPick.builtin.files()
end, { desc = "Find files", })

vim.keymap.set("n", "<leader>fg", function()
        MiniPick.builtin.grep_live()
    end,
    { desc = "Search project text", })

vim.keymap.set("n", "<leader>fb", function()
    MiniPick.builtin.buffers()
end, {
    desc = "Switch buffers",
})

-- =========================================================
-- FILE TREE
-- =========================================================

vim.keymap.set("n", "<leader>e", function ()
    MiniFiles.open()
end, {
    desc = "Toggle file tree",
})

-- =========================================================
-- BUFFER NAVIGATION
-- =========================================================

vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", {
    desc = "Next buffer",
})

vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", {
    desc = "Previous buffer",
})

-- =========================================================
-- LSP / CODE
-- =========================================================

vim.keymap.set("n", "<leader>cf", function()
    require("conform").format({
        async = false,
        lsp_format = "never",
    })
end, {
    desc = "Format code",
})

vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
    desc = "Code actions",
})

vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {
    desc = "Rename symbol",
})

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, {
    desc = "Show diagnostics",
})

vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
    desc = "Go to definition",
})

vim.keymap.set("n", "gr", vim.lsp.buf.references, {
    desc = "Find references",
})

-- K remains the standard LSP hover/documentation key.

-- =========================================================
-- SEARCH / HLSLENS
-- =========================================================

vim.keymap.set("n", "<C-d>", "<C-d>zz", {
    desc = "Scroll down and center",
})

vim.keymap.set("n", "<C-u>", "<C-u>zz", {
    desc = "Scroll up and center",
})

local function search_jump(key)
    return function()
        local count = vim.v.count1
        vim.cmd("normal! " .. count .. key)
        pcall(function()
            require("hlslens").start()
        end)
        vim.cmd("normal! zz")
    end
end

vim.keymap.set("n", "n", search_jump("n"), {
    desc = "Next search match",
})

vim.keymap.set("n", "N", search_jump("N"), {
    desc = "Previous search match",
})

vim.keymap.set("n", "*", search_jump("*"), {
    desc = "Search word forward",
})

vim.keymap.set("n", "#", search_jump("#"), {
    desc = "Search word backward",
})

-- =========================================================
-- EDITING
-- =========================================================

vim.keymap.set("n", "<A-j>", "<cmd>move .+1<cr>==", {
    desc = "Move line down",
})

vim.keymap.set("n", "<A-k>", "<cmd>move .-2<cr>==", {
    desc = "Move line up",
})

vim.keymap.set("v", "J", ":move '>+1<cr>gv=gv", {
    desc = "Move selection down",
})

vim.keymap.set("v", "K", ":move '<-2<cr>gv=gv", {
    desc = "Move selection up",
})

-- =========================================================
-- WINDOWS
-- =========================================================

vim.keymap.set("n", "<C-h>", "<C-w>h", {
    desc = "Go to left window",
})

vim.keymap.set("n", "<C-j>", "<C-w>j", {
    desc = "Go to lower window",
})

vim.keymap.set("n", "<C-k>", "<C-w>k", {
    desc = "Go to upper window",
})

vim.keymap.set("n", "<C-l>", "<C-w>l", {
    desc = "Go to right window",
})

vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<cr>", {
    desc = "Split vertically",
})

vim.keymap.set("n", "<leader>ws", "<cmd>split<cr>", {
    desc = "Split horizontally",
})

vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", {
    desc = "Shrink window width",
})

vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", {
    desc = "Grow window width",
})

-- =========================================================
-- GIT / DEBUGGER: REGISTER WITH WHICH-KEY
-- =========================================================
--

local map = vim.keymap.set

-- Git
map("n", "<leader>gs", "<cmd>Git<cr>", { desc = "Git status" })
map("n", "<leader>gd", "<cmd>Gitsigns diffthis<cr>", { desc = "Git diff" })

-- Debugger
map("n", "<leader>Db", function()
    require("dap").toggle_breakpoint()
end, { desc = "Toggle breakpoint" })

map("n", "<leader>Dc", function()
    require("dap").continue()
end, { desc = "Continue" })

map("n", "<leader>Dn", function()
    require("dap").step_over()
end, { desc = "Step over" })

map("n", "<leader>Di", function()
    require("dap").step_into()
end, { desc = "Step into" })

map("n", "<leader>Do", function()
    require("dap").step_out()
end, { desc = "Step out" })

