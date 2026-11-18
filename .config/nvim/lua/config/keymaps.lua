local map = vim.keymap.set

-- Terminal integration (nvim equivalent of vim's term_sendkeys)
vim.g.terminal_job_id = nil

local function send_to_term(text)
  local job = vim.g.terminal_job_id
  if job and job > 0 then
    vim.fn.chansend(job, text .. "\n")
  else
    vim.notify("No terminal (use <leader>ts first)", vim.log.levels.WARN)
  end
end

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

-- Shell filter current line (vim Q → !!$SHELL)
map("n", "Q", "!!$SHELL<CR>")

-- Delete line from insert mode
map("i", "<leader>dd", "<Esc>ddi")

-- Fortran template
map("n", "<leader>program", ":-1read $HOME/.config/.fortranprogram.f95<CR>")

-- Terminal
map("t", "<leader><Esc>", "<C-\\><C-n>")
map("n", "<leader>ts", function()
  vim.cmd("bo split | terminal")
  vim.g.terminal_job_id = vim.b.terminal_job_id
end)

-- Send current line to terminal
map("n", "<leader>tl", function()
  send_to_term(vim.api.nvim_get_current_line())
end)

-- Send current paragraph to terminal
map("n", "<leader>tp", function()
  local start = vim.fn.line("'{")
  local finish = vim.fn.line("'}")
  local lines = vim.api.nvim_buf_get_lines(0, start - 1, finish, false)
  send_to_term(table.concat(lines, "\n"))
end)

-- Send visual selection to terminal
map("v", "<leader>tv", function()
  local s = vim.fn.getpos("'<")
  local e = vim.fn.getpos("'>")
  local lines = vim.api.nvim_buf_get_lines(0, s[2] - 1, e[2], false)
  send_to_term(table.concat(lines, "\n"))
end)

-- Spell autocorrect
map("i", "<C-l>", "<c-g>u<Esc>[s1z=`]a<c-g>u")

-- NERDTree
map("n", "<C-f>", ":NERDTreeToggle<CR>")

-- LaTeX compile / preview
map("n", "<leader>c", ":w! | !pdflatex <C-r>%<CR><CR>")
map("n", "<leader>p", ":!zathura <C-r>%<BS><BS><BS>pdf &<CR><CR>")

-- Filetype autocommands
local au = vim.api.nvim_create_autocmd

-- Rmarkdown / Quarto filetype
au({ "BufRead", "BufNewFile" }, { pattern = "*.Rmd", command = "set filetype=rmarkdown" })
au({ "BufRead", "BufNewFile" }, { pattern = "*.qmd", command = "set filetype=quarto" })

-- Quarto keymaps (cell-aware execution via molten)
au("FileType", { pattern = "quarto", callback = function()
  local ok, runner = pcall(require, "quarto.runner")
  if not ok then return end
  map("n", "<leader>rc", runner.run_cell,  { buffer = true, silent = true, desc = "Run cell" })
  map("n", "<leader>ra", runner.run_above, { buffer = true, silent = true, desc = "Run above" })
  map("n", "<leader>rA", runner.run_all,   { buffer = true, silent = true, desc = "Run all" })
  map("n", "<leader>rl", runner.run_line,  { buffer = true, silent = true, desc = "Run line" })
  map("v", "<leader>r",  runner.run_range, { buffer = true, silent = true, desc = "Run range" })
end })

-- Rmarkdown functions
local function rmd_render_and_preview()
  vim.cmd("write")
  send_to_term('rmarkdown::render("' .. vim.fn.expand("%") .. '")')
end

local function rmd_block_yank()
  local start = vim.fn.search("^```{", "bnW")
  local finish = vim.fn.search("^```$", "nW")
  if start > 0 and finish > 0 then
    local lines = vim.api.nvim_buf_get_lines(0, start, finish - 1, false)
    send_to_term(table.concat(lines, "\n"))
  end
end

au("FileType", { pattern = "rmarkdown", callback = function()
  map("n", "<leader>tr", rmd_render_and_preview, { buffer = true })
  map("n", "<leader>tb", rmd_block_yank, { buffer = true })
end })

-- Python: F9 → run via make; <leader>tr → exec in terminal
au("FileType", { pattern = "python", callback = function()
  map("n", "<F9>", ":w<CR>:set makeprg=python3\\ %<CR>:make<CR>:copen<CR>", { buffer = true })
  vim.opt_local.errorformat = "%C %.%#,%A  File \"%f\"\\, line %l%.%#,%Z%[%^ ]%\\@=%m"
  map("n", "<leader>tr", function()
    send_to_term('exec(open("' .. vim.fn.expand("%") .. '").read())')
  end, { buffer = true })
end })

-- Bash: F9 → run via make
au("FileType", { pattern = "sh", callback = function()
  map("n", "<F9>", ":w<CR>:set makeprg=bash\\ %<CR>:make<CR>:copen<CR>", { buffer = true })
end })

-- Fortran: F9 → compile
au("FileType", { pattern = "fortran", callback = function()
  map("n", "<F9>", ":w<CR>:set makeprg=gfortran\\ %\\ -o\\ %:r<CR>:make<CR>:copen<CR>", { buffer = true })
  vim.opt_local.errorformat = "%E%f:%l:%c:,%E%f:%l:,%C,%C%p%*[0123456789^],%ZError: %m,%C%.%#"
end })

-- Inkscape figures (TeX only)
au("FileType", { pattern = "tex", callback = function()
  vim.fn.system("python3 ~/.config/inkscape-shortcut-manager/programs/main.py & inkscape-figure watch &")
  map("i", "<C-d>", function()
    local line = vim.api.nvim_get_current_line()
    local root = vim.b.vimtex and vim.b.vimtex.root or "."
    vim.cmd("silent .!inkscape-figures create '" .. line .. "' '" .. root .. "/figures/'")
    vim.cmd("write")
  end, { buffer = true })
  map("n", "<C-i>", function()
    local root = vim.b.vimtex and vim.b.vimtex.root or "."
    vim.fn.system("inkscape-figures edit '" .. root .. "/figures/' > /dev/null 2>&1 &")
    vim.cmd("redraw!")
  end, { buffer = true })
end })
