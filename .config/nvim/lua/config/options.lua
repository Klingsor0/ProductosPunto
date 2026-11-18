vim.g.mapleader = ","
vim.g.maplocalleader = ","

vim.opt.spelllang = "es"
vim.opt.cursorline = true
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.syntax = "on"
vim.opt.mouse = "a"
vim.opt.numberwidth = 4
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.expandtab = false
vim.opt.autoindent = true
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.statusline = "%f"
vim.opt.termguicolors = false
vim.opt.background = "dark"

-- highlight bold cursor line
vim.cmd("highlight Cursorline cterm=bold ctermbg=black")
vim.cmd("autocmd VimEnter * echo '>^.^<'")
