local M = {}

-- Splits window to the left, regardless of global settings
function M.split_left()
    local old = vim.opt.splitright:get()
    vim.opt.splitright = false
    vim.cmd("vs")
    vim.opt.splitright = old
end

-- Splits window to the right, regardless of global settings
function M.split_right()
    local old = vim.opt.splitright:get()
    vim.opt.splitright = true
    vim.cmd("vs")
    vim.opt.splitright = old
end

-- Splits window to the top, regardless of global settings
function M.split_top()
    local old = vim.opt.splitbelow:get()
    vim.opt.splitbelow = false
    vim.cmd("sp")
    vim.opt.splitbelow = old -- FIXED: Correctly resets splitbelow
end

-- Splits window to the bottom, regardless of global settings
function M.split_bottom()
    local old = vim.opt.splitbelow:get()
    vim.opt.splitbelow = true
    vim.cmd("sp")
    vim.opt.splitbelow = old -- FIXED: Correctly resets splitbelow
end

return M
