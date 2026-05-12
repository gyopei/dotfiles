-- This file is automatically loaded by plugins.core
vim.g.mapleader = " "

-- auto format
vim.g.autoformat = true

local opt = vim.opt

opt.autowrite = true -- Enable auto write
opt.clipboard = unnamedplus
opt.cursorline = true -- Enable highlighting of the current line
opt.expandtab = true -- Use spaces instead of tabs
opt.ignorecase = true -- Ignore case
opt.number = true -- Print line number
opt.scrolloff = 4 -- Lines of context
opt.shiftwidth = 4 -- Size of an indent
opt.smartcase = true -- Don't ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.splitbelow = true -- Put new windows below current
opt.tabstop = 4 -- Number of spaces tabs count for
opt.termguicolors = true -- True color support
