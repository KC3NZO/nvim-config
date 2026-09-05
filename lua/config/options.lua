-- CMD
vim.opt.showcmd = true
vim.opt.showmode = false -- For now
vim.opt.showcmdloc = "statusline"
-- Sign Column
vim.opt.signcolumn = "yes"
-- Numbser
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
-- Tab
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
-- vim.opt.cindent = true
vim.opt.breakindent = true
vim.opt.autoindent = true
-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
-- Empty space
vim.opt.fillchars:append({ eob = " " })
vim.opt.linespace = 2
-- Undoing
vim.opt.undofile = true
