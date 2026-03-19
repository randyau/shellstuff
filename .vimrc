" ~/.vimrc

" --- General Settings ---
set nocompatible
filetype plugin indent on
syntax on

set mouse=a                " Enable mouse support in all modes
set history=1000           " Remember more commands
set undolevels=1000        " More undo steps
set autoread               " Auto-reload files changed outside vim
set hidden                 " Allow buffer switching without saving

" --- Display/UI ---
set number                 " Show line numbers
set cursorline             " Highlight current line
set showmatch              " Highlight matching brackets
set hlsearch               " Highlight search results
set incsearch              " Incremental search
set ignorecase             " Case-insensitive search
set smartcase              " ...unless it contains a capital letter
set lazyredraw             " Don't redraw during macros
set t_Co=256               " Use 256 colors
set title                  " Set terminal title
set noerrorbells           " No annoying beeps
set visualbell             " Use visual bell instead
set wildignore=*.pyc,*.swp,*.class,*.bak,*.obj " Ignore binary files in completion

" --- Indentation ---
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab              " Use spaces instead of tabs
set autoindent
set smarttab

" --- Text Formatting ---
set textwidth=72
set formatoptions=tcqro
set nowrap                 " Don't wrap long lines

" --- Key Mappings ---
" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Paste toggle
set pastetoggle=<F2>

" Search clearing
nnoremap <silent> <leader>/ :nohlsearch<CR>

" --- Autocommands ---
" File-specific indentation
autocmd FileType python setlocal cinwords=if,elif,else,for,while,try,except,finally,def,class,with tw=79 
autocmd FileType html,javascript,css setlocal sts=2 sw=2 ts=2 tw=0
autocmd FileType markdown,rst,text setlocal tw=72 

" Automatically source .vimrc on save
autocmd BufWritePost $MYVIMRC source $MYVIMRC

" Strip trailing whitespace on save for code files
fun! StripTrailingWhitespace()
    if &ft =~ 'python\|javascript\|html\|php\|go\|c\|cpp'
        let l:save = winsaveview()
        keeppatterns %s/\s\+$//e
        call winrestview(l:save)
    endif
endfun
autocmd BufWritePre * call StripTrailingWhitespace()

" --- Statusline ---
set laststatus=2           " Always show statusline
set statusline=%f\ %y\ %r\ %m\ %=\ %l/%L\ (%p%%)\ %c

" --- Plugins (Native Vim 8+) ---
" Plugins are located in ~/.vim/pack/plugins/start/
" This is the zero-dependency way to load plugins.
if version >= 800
    packloadall
endif

" --- Plugin-specific Settings ---
" vim-go: Don't check for binaries on startup (avoids network/errors)
let g:go_disable_autoinstall = 1


" --- Colors ---
hi ColorColumn ctermbg=black
hi Comment ctermbg=none ctermfg=gray
hi Search ctermfg=0 ctermbg=11
