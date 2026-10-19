syntax on
filetype plugin indent on
set number
set viminfo=

set nocompatible
set encoding=utf-8
set hidden                      " switch buffers without ceremony
set noswapfile                  " no clutter files
set nobackup
set nowritebackup
set autoread                    " pick up outside changes quietly

set noerrorbells
set visualbell
set t_vb=
set shortmess+=I                " no intro splash
set noshowmode                  " keep the bottom line clean
set laststatus
set ruler

set scrolloff=8
set sidescrolloff=8
set linebreak
set wrap
set nofoldenable
set cursorline
set signcolumn=no

set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smartindent

set incsearch
set ignorecase
set smartcase
set nohlsearch

set background=dark
set fillchars=vert:\ ,eob:\      " hide ~ and window borders
set listchars=tab:»\ ,trail:·
set nolist

let mapleader = " "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :set hlsearch!<CR>
nnoremap j gj
nnoremap k gk

augroup zen
  autocmd!
  autocmd BufWritePre * let s:pos = getpos('.') | silent! %s/\s\+$//e | call setpos('.', s:pos)
augroup END
