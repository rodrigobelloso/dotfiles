" Minimal Vim configuration
set nocompatible
set encoding=utf-8
syntax enable
filetype plugin indent on

" Interface
set shortmess+=I
set number
set noshowmode
set noshowcmd
set laststatus=0
set noruler
set noshowmatch
set signcolumn=no
set nocursorline
set background=dark
set fillchars=vert:\ ,eob:\ 
set nolist
set nofoldenable
set scrolloff=4
set sidescrolloff=4
set linebreak
set wrap
if has('gui_running')
  set guioptions-=m
  set guioptions-=T
  set guioptions-=r
  set guioptions-=L
  set guioptions-=l
  set guioptions-=R
endif

" Editing
set hidden
set autoread
set noswapfile
set nobackup
set nowritebackup
set viminfo=
set noerrorbells
set visualbell
set t_vb=
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smartindent

" Search
set incsearch
set ignorecase
set smartcase
set nohlsearch

" Shortcuts
let mapleader = " "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :set hlsearch!<CR>
nnoremap j gj
nnoremap k gk

" Remove trailing whitespace on save
augroup zen
  autocmd!
  autocmd BufWritePre * let s:pos = getpos('.') | silent! %s/\s\+$//e | call setpos('.', s:pos)
augroup END
