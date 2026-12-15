-- Leader keys must be set before lazy.nvim loads
vim.g.mapleader = " "
vim.g.maplocalleader = ","

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.wrap = false
opt.clipboard = "unnamedplus"
