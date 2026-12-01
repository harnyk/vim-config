set nocompatible
let s:dir = resolve(expand('<sfile>:p:h'))

let g:vim_lsp_enabled = 0

" Per-machine settings (not tracked); must load before plugins.vim.
if filereadable(expand('~/.vimrc.local'))
  execute 'source ' . expand('~/.vimrc.local')
endif

" Bootstrap vim-plug on a fresh machine
if empty(glob(s:dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo ' . s:dir . '/autoload/plug.vim --create-dirs '
        \ . 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

execute 'source ' . s:dir . '/plugins.vim'

set sw=2 ts=2 ai et nu rnu
if has('termguicolors') | set termguicolors | endif

" YATS/typescript (shipped as ft=typescript) is unusable with the old regexp
" engine; macOS /usr/bin/vim defaults to re=1.
set re=0

syntax on
filetype plugin indent on

if g:vim_lsp_enabled
  execute 'source ' . s:dir . '/lsp.vim'
endif
execute 'source ' . s:dir . '/git.vim'

" OS-specific overrides
if has('mac') || has('macunix')
  execute 'source ' . s:dir . '/os/mac.vim'
else
  execute 'source ' . s:dir . '/os/linux.vim'
endif

silent! colorscheme kitty_pastel
