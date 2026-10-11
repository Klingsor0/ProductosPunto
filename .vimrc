" Set leaders "
let mapleader=","
let fortran_leader=","
let maplocalleader=","

set spelllang=es
" hifhlight current line
set cursorline
:highlight Cursorline cterm=bold ctermbg=black


"" Enable hifhlight search pattern
set hlsearch


" Disable case sensitive in search "
set ignorecase
set smartcase 


" enable syntax "
syntax on


" enable use of mouse "
set mouse	=a

" set of clipboard "
" Copy selected text in Visual Mode
vnoremap <M-c> "+y
vnoremap <Esc>c "+y
nnoremap <A-c> "+y


" set enumeration config "
set numberwidth	=4
set number relativenumber


" Indentation using spaces "
" tabstop	width of tab character
" softtabstop:	fine tunes the amount of whitespace to be added
" shiftwidth:	determines the amount of whitespace to add in normal mode
" shiftwidth:	determines the amount pf whitespace to add in normal mode
" expadtab: 	when on use  spae instead of tab
" textwidth: text wrap width
" autoindent:	autoindent in newline
set tabstop	=4
set noexpandtab
set autoindent
filetype indent on


" configuracion de teclas 
nnoremap Q !!$SHELL<ENTER>
nnoremap <F6> :setlocal spell! spelllang=es<Enter>
inoremap <leader>dd <esc>ddi
noremap <leader>u <esc>viwUi
noremap <leader>. :w<CR>
noremap <leader>; :wq<Enter>
noremap <leader>/ :q<Enter>
noremap <leader>\ :q!<Enter>


" Navegando con guias
"inoremap ;gui
inoremap <leader><leader> <Esc>/<Enter>"_c4l
vnoremap <leader><leader> <Esc>/<Enter>"_c4l
nnoremap <leader><leader> <Esc><Enter>"_c4l

" Autocompletar
""autocmd FileType *\(^tex\)\@<! inoremap ( ()<Esc>i
inoremap { {}<Esc>i
inoremap {<Enter> {<Enter>}<Esc>0
inoremap [ []<Esc>i
inoremap < <><Esc>i
inoremap ' ''<Esc>i
inoremap " ""<Esc>i
set showmatch

""

"Autocompletar fortran
set statusline=%f
nnoremap <leader>program :-1read $HOME/.config/.fortranprogram.f95<CR>$:put = expand('%:t:r')<cr>i<c-u><esc><Enter>"_c4l

" showcmd "
set showcmd
autocmd VimEnter * echo ">^.^<"

" Edicion de VIMRC
nnoremap <leader>ev :vsplit $MYVIMRC<cr> 

nnoremap <leader>sv :source $MYVIMRC<cr>

" compilar python&fortran
" autocmd FileType python map <buffer> <F9> :w<CR>:exec '!python3' shellescape(@%,1)<CR>
autocmd FileType python map <buffer> <F9> :w<CR>:set makeprg=python3\ %<CR>:make<CR>:copen<CR>
autocmd FileType python setlocal errorformat=%C\ %.%#,%A\ \ File\ \"%f\"\\,\ line\ %l%.%#,%Z%[%^\ ]%\\@=%m
""autocmd FileType python setlocal errorformat=%E\ \ File\ \"%f\"\,\ line\ %l,%Z%m

		"autocmd FileType python set efm=%A\tFile\ \"%f\",\ line\ %l,%C\ %.%,%Z%m
" autocmd FileType python set s:efm='%E  File "%f"\, line %l\,%m%\C,%E  File "%f"\, line %l%\C'
autocmd FileType bash map <buffer>  <F9> :w<CR>:set makeprg=bash\ %<CR>:make<CR>:copen
autocmd FileType fortran map <buffer>  <F9> :w<CR>:set makeprg=gfortran\ %\ -o\ %:r <CR>:make<CR>:copen<CR>
autocmd FileType fortran set efm=%E%f:%l:%c:,%E%f:%l:,%C,%C%p%*[0123456789^],%ZError:\ %m,%C%.%#


let fortran_linter =2

" Trabajar con terminal
"
tnoremap <leader><Esc> <C-\><C-n> 
nnoremap <leader>ts :bo term <cr>
nnoremap <leader>tl yy \| :call term_sendkeys(term_list()[0], @")<CR>
nnoremap <leader>tp yip \| :call term_sendkeys(term_list()[0], @"."\n")<CR>
vnoremap <leader>tv y \| :call term_sendkeys(term_list()[0], @"."\n")<CR>
nnoremap <leader>tb <Esc>v /```<CR>k$ O/```{r}<CR>j y\| :call term_sendkeys(term_list()[0], @"."\n")<CR>
" Rmarkdown
au BufRead,BufNewFile *.Rmd set filetype=rmarkdown 
" autocmd FileType rmarkdown nnoremap <leader>tr  :call term_sendkeys(term_list()[0],'rmarkdown::render("'.expand("%").'")'."\n" )<CR>
autocmd FileType rmarkdown nnoremap <leader>tr  :call RmdRenderAndPreview()<CR>
autocmd FileType rmarkdown nnoremap <leader>tb  :call RmdBlockYank()<CR>
" python 
autocmd FileType python nnoremap <leader>tr  :call term_sendkeys(term_list()[0],'exec(open("'.expand("%").'").read())'."\n" )<CR>

" Inkscape
autocmd FileType tex : silent exec '!python3 ~/.config/inkscape-shortcut-manager/programs/main.py & inkscape-figure watch' 

inoremap <C-d> <Esc>: silent exec '.!inkscape-figures create "'.getline('.').'" "'.b:vimtex.root.'/figures/"'<CR><CR>:w<CR>
nnoremap <C-i> : silent exec '!inkscape-figures edit "'.b:vimtex.root.'/figures/" > /dev/null 2>&1 &'<CR><CR>:redraw!<CR>

"pluggins
call plug#begin()

Plug 'https://github.com/preservim/nerdtree'

"Plug 'ycm-core/YouCompleteMe'
"autocmd FileType tex :let g:ycm_auto_trigger=0

Plug 'preservim/nerdtree'
Plug 'lervag/vimtex'
	let g:tex_flavor='latex'
	let g:vimtex_view_method='zathura'
	let g:vimtex_quicktex_mode=1
	let g:vimtex_latexmk_continous=0

Plug 'https://github.com/tommason14/lammps.vim'

Plug 'SirVer/ultisnips'
    let g:UltiSnipsExpandTrigger = '<tab>'
    let g:UltiSnipsJumpForwardTrigger = '<tab>'
    let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'
" If you want :UltiSnipsEdit to split your window.
	let g:UltiSnipsEditSplit="vertical"


Plug 'dylanaraps/wal.vim'
""colorscheme wal
set background=dark

Plug 'KeitaNakamura/tex-conceal.vim'
    set conceallevel=1
    let g:tex_conceal='abdmg'
    hi Conceal ctermbg=none


 "Plug 'jalvesaq/Nvim-R'
 "Plug 'jalvesaq/vimcmdline'
 "" vimcmdline mappings
 " let cmdline_map_start='<leader>rf'
 " let cmdline_map_send = '<leader>ll'
 " let cmdline_map_send_and_stay  = '<leader>L'
 " let cmdline_map_source_fun     = '<leader>f'
 " let cmdline_map_send_paragraph = '<leader>pp'
 " let cmdline_map_send_block     = '<leader>bb'
 " let cmdline_map_send_motion    = '<leader>mm'
 " let cmdline_map_quit           = '<leader>rq'
 "
Plug 'vim-airline/vim-airline'
	let g:airline_theme='wal'

Plug 'ianding1/leetcode.vim'
	let g:leetcode_browser = 'firefox'
	let g:leetcode_china = 1

Plug 'JuliaEditorSupport/julia-vim'

Plug 'tpope/vim-fugitive'

Plug 'blindFS/vim-taskwarrior'

Plug 'vim-pandoc/vim-pandoc'

Plug 'vim-pandoc/vim-pandoc-syntax'

Plug 'vim-pandoc/vim-rmarkdown'
call plug#end()

" filetype "
set nocompatible
filetype on
filetype plugin on

" configuracion de nerdtree
nmap <c-f> :NERDTreeToggle<CR>
"autocmd VimEnter * NERDTree
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree() ) | q | endif 

inoremap <C-l> <c-g>u<Esc>[s1z=`]a<c-g>u


""compilar latex
map <leader>c :w! \| :!pdflatex <c-r>%<CR><CR>
"" abrir preview
map <leader>p :!zathura <c-r>%<backspace><backspace><backspace>pdf&<CR><CR>
" VimTex "
	set conceallevel=1
	let g:tex_conceal='abdmg'
	hi Conceal ctermbg=none



