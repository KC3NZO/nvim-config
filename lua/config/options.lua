-- Command line
vim.opt.showcmd = true
vim.opt.showmode = false -- lualine shows the mode
vim.opt.showcmdloc = "statusline" -- lualine shows it with %S
-- Sign column
vim.opt.signcolumn = "yes"
-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
-- Splitting
vim.opt.splitbelow = true
vim.opt.splitright = true
-- Wrapping
vim.opt.linebreak = true
-- Mouse
vim.opt.mouse = "a"
-- Terminal colors
vim.opt.termguicolors = true
-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.breakindent = true
vim.opt.autoindent = true
-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
-- Appearance
vim.opt.fillchars:append({ eob = " " }) -- hide the ~ after the end of the file
vim.opt.linespace = 2 -- only works in GUIs
-- Keep the undo history after a file is closed
vim.opt.undofile = true
