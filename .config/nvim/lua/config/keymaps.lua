local map = vim.keymap.set

-- Save / quit
map("n", "<leader>.", ":w<CR>")
map("n", "<leader>;", ":wq<CR>")
map("n", "<leader>/", ":q<CR>")
map("n", "<leader>\\", ":q!<CR>")

-- Clipboard
map("v", "<M-c>", '"+y')
map("v", "<Esc>c", '"+y')
map("n", "<A-c>", '"+y')

-- Case
map("n", "<leader>u", "<Esc>viwUi")

-- Spell check
map("n", "<F6>", ":setlocal spell! spelllang=es<CR>")

-- Edit / source vimrc
map("n", "<leader>ev", ":vsplit $MYVIMRC<CR>")
map("n", "<leader>sv", ":source $MYVIMRC<CR>")

-- Guides navigation
map("i", "<leader><leader>", "<Esc>/<++><CR>\"_c4l")
map("v", "<leader><leader>", "<Esc>/<++><CR>\"_c4l")
map("n", "<leader><leader>", "<Esc>/<++><CR>\"_c4l")

-- Autocomplete pairs
map("i", "{", "{}<Esc>i")
map("i", "{<CR>", "{<CR>}<Esc>O")
map("i", "[", "[]<Esc>li")
map("i", "(", "()<Esc>i")
map("i", "<", "<><Esc>i")
map("i", "'", "''<Esc>i")
map('i', '"', '""<Esc>i')

-- Terminal
map("t", "<leader><Esc>", "<C-\\><C-n>")
map("n", "<leader>ts", ":bo term<CR>")

-- Spell autocorrect
map("i", "<C-l>", "<c-g>u<Esc>[s1z=`]a<c-g>u")

-- NERDTree
map("n", "<C-f>", ":NERDTreeToggle<CR>")

-- Font size resize (matches kitty C-- / C-+)
map("n", "<leader>c", ":w! | !pdflatex <C-r>%<CR><CR>")
map("n", "<leader>p", ":!zathura <C-r>%<BS><BS><BS>pdf &<CR><CR>")
