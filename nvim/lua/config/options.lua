vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

-- Appearance and line numbers
opt.number = true
opt.relativenumber = false
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.scrolloff = 8

-- IDE-like behavior
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.ignorecase = true
opt.smartcase = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.splitright = true
opt.splitbelow = true
opt.updatetime = 250
opt.undofile = true -- Persistent undo history across editor restarts

-- Auto-reload when files change on disk (e.g. via AI CLI agents)
opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  command = "if mode() != 'c' | checktime | endif",
})
