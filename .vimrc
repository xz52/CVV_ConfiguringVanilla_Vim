
" ============================================================================
" Modern Vim Configuration for MSYS2/MinGW - V2
" Built-in File Manager + Working Terminal
" ============================================================================

" MSYS2 Compatibility Settings
set encoding=utf-8
set termencoding=utf-8
if has('win32')
  set shell=bash
  set shellcmdflag=-c
endif

" Basic Settings
set nocompatible
filetype plugin indent on
syntax enable

" Performance
set updatetime=300
set timeoutlen=500

" UI Configuration
set number
set relativenumber
set signcolumn=no
set cursorline
set scrolloff=8
set splitbelow
set splitright
set termguicolors
set pumheight=10
set laststatus=2
set noshowmode
set showcmd

" Editor Behavior
set mouse=a
set clipboard=unnamedplus
set ignorecase
set smartcase
set incsearch
set hlsearch
set expandtab
set smartindent
set tabstop=4
set shiftwidth=4
set wrap
set linebreak
set backspace=indent,eol,start

" Files and Backups
set nobackup
set nowritebackup
set noswapfile
set undofile
set undodir=~/.vim/undodir

" Completion
set completeopt=menuone,noinsert,noselect
set shortmess+=c

" Install vim-plug if not installed
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" Plugins
call plug#begin('~/.vim/plugged')

" LSP and Completion
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" File Explorer - Try multiple options
Plug 'preservim/nerdtree', { 'on': ['NERDTreeToggle', 'NERDTree'] }
Plug 'Xuyuanp/nerdtree-git-plugin', { 'on': ['NERDTreeToggle', 'NERDTree'] }

" Alternative file explorer if NERDTree fails
Plug 'justinmk/vim-dirvish'

" Colorschemes (Vim-compatible only)
Plug 'arcticicestudio/nord-vim'
Plug 'ghifarit53/tokyonight-vim'
Plug 'catppuccin/vim', { 'as': 'catppuccin' }
Plug 'cocopon/iceberg.vim'
Plug 'sainnhe/everforest'
Plug 'Mofiqul/dracula.nvim'

" File Icons (optional)
Plug 'ryanoasis/vim-devicons'

" Colorscheme
Plug 'arcticicestudio/nord-vim'

" Status Line
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Fuzzy Finder
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Git Integration
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'

" Utilities
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'
Plug 'jiangmiao/auto-pairs'

" Better syntax highlighting
Plug 'sheerun/vim-polyglot'

call plug#end()

" Colorscheme Configuration
" ============================================================================
set background=dark

" Available colorschemes with transparency function
let g:available_colorschemes = ['nord', 'tokyonight', 'catppuccin_mocha', 'iceberg', 'everforest', 'dracula']
let g:current_colorscheme = 'nord'

" Tokyo Night settings (must be set before loading)
let g:tokyonight_style = 'night'
let g:tokyonight_enable_italic = 0

" Everforest settings
let g:everforest_background = 'hard'

" Set default colorscheme (nord = retrobox-like dark)
try
  colorscheme nord
catch
  colorscheme default
endtry

" Function to apply transparency to any colorscheme
function! ApplyTransparency()
  " Main window transparency
  hi Normal guibg=NONE ctermbg=NONE
  hi NormalNC guibg=NONE ctermbg=NONE
  hi SignColumn guibg=NONE ctermbg=NONE
  hi LineNr guibg=NONE ctermbg=NONE
  hi CursorLineNr guibg=NONE ctermbg=NONE
  hi EndOfBuffer guibg=NONE ctermbg=NONE
  hi Folded guibg=NONE ctermbg=NONE
  hi VertSplit guibg=NONE ctermbg=NONE
  
  " File explorer transparency
  hi netrwDir guibg=NONE ctermbg=NONE
  hi netrwPlain guibg=NONE ctermbg=NONE
  
  " Popup menu (keep background for readability)
  hi Pmenu guibg=#2E3440 ctermbg=237
  hi PmenuSel guibg=#4C566A ctermbg=240
  
  " Make ALL bars transparent
  hi StatusLine guibg=NONE ctermbg=NONE
  hi StatusLineNC guibg=NONE ctermbg=NONE
  hi TabLine guibg=NONE ctermbg=NONE
  hi TabLineFill guibg=NONE ctermbg=NONE
  hi TabLineSel guibg=NONE ctermbg=NONE
  
  " Force redraw
  redraw!
endfunction

" Apply transparency on every colorscheme change
autocmd ColorScheme * call ApplyTransparency()

" Function to switch colorschemes
function! SwitchColorscheme(scheme)
  let g:current_colorscheme = a:scheme
  
  " Change the colorscheme
  try
    execute 'colorscheme ' . a:scheme
    echo "Switched to " . a:scheme . " colorscheme"
    
    " Airline will auto-detect theme, just refresh it
    AirlineRefresh
  catch
    echo "Colorscheme " . a:scheme . " not available"
  endtry
endfunction

" Commands to switch colorschemes easily
" Custom installed themes
command! Nord call SwitchColorscheme('nord')
command! Tokyo call SwitchColorscheme('tokyonight')
command! Catppuccin call SwitchColorscheme('catppuccin_mocha')
command! Iceberg call SwitchColorscheme('iceberg')
command! Everforest call SwitchColorscheme('everforest')
command! Dracula call SwitchColorscheme('dracula')

" Built-in Vim colorschemes (always available)
command! Desert call SwitchColorscheme('desert')
command! Slate call SwitchColorscheme('slate')
command! Torte call SwitchColorscheme('torte')
command! Darkblue call SwitchColorscheme('darkblue')
command! Elflord call SwitchColorscheme('elflord')
command! Koehler call SwitchColorscheme('koehler')
command! Murphy call SwitchColorscheme('murphy')
command! Pablo call SwitchColorscheme('pablo')
command! Ron call SwitchColorscheme('ron')
command! Zellner call SwitchColorscheme('zellner')
command! Habamax call SwitchColorscheme('habamax')
command! Lunaperche call SwitchColorscheme('lunaperche')
command! Retrobox call SwitchColorscheme('retrobox')

" Cycle through colorschemes with F9
function! CycleColorscheme()
  let l:idx = index(g:available_colorschemes, g:current_colorscheme)
  let l:next_idx = (l:idx + 1) % len(g:available_colorschemes)
  call SwitchColorscheme(g:available_colorschemes[l:next_idx])
endfunction

nnoremap <F9> :call CycleColorscheme()<CR>

" Apply transparency on startup
call ApplyTransparency()

" Airline Configuration (Status Bar with Time)
let g:airline_powerline_fonts = 0
let g:airline_symbols_ascii = 1
" Let airline auto-detect theme from colorscheme
let g:airline_theme='auto'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'
let g:airline_section_z = '%3p%% %4l:%3v %{strftime("%H:%M")}'
let g:airline_skip_empty_sections = 0
let g:airline#parts#ffenc#skip_expected_string='utf-8[unix]'
" Disable airline's own background colors to allow transparency
let g:airline#extensions#tabline#show_close_button = 0

" NERDTree Configuration (Built-in File Manager)
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeIgnore = ['^\.git$', '^node_modules$', '^\.DS_Store$']
let g:NERDTreeStatusline = ''
let g:NERDTreeWinSize = 35
let g:NERDTreeShowLineNumbers = 0
let g:NERDTreeQuitOnOpen = 0
let g:NERDTreeAutoDeleteBuffer = 1
let g:NERDTreeDirArrowExpandable = '+'
let g:NERDTreeDirArrowCollapsible = '-'
let g:NERDTreeCaseSensitiveSort = 0
let g:NERDTreeNaturalSort = 1
let g:NERDTreeHighlightCursorline = 1

" Auto close NERDTree if it's the only window left
autocmd BufEnter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

" NERDTree Git Plugin
let g:NERDTreeGitStatusIndicatorMapCustom = {
    \ "Modified"  : "M",
    \ "Staged"    : "S",
    \ "Untracked" : "U",
    \ "Renamed"   : "R",
    \ "Unmerged"  : "!",
    \ "Deleted"   : "D",
    \ "Dirty"     : "~",
    \ "Clean"     : "✔",
    \ "Unknown"   : "?"
    \ }

" CoC Configuration
let g:coc_global_extensions = [
  \ 'coc-json',
  \ 'coc-tsserver',
  \ 'coc-html',
  \ 'coc-css',
  \ 'coc-pyright',
  \ 'coc-clangd',
  \ 'coc-sh',
  \ 'coc-yaml',
  \ ]

" Disable CoC signs completely to avoid MSYS2 errors
let g:coc_diagnostic_enable = 1
augroup DisableCocSigns
  autocmd!
  autocmd VimEnter * silent! call coc#config('diagnostic.enableSign', v:false)
  autocmd VimEnter * silent! call coc#config('diagnostic.virtualText', v:true)
augroup END

" CoC Keybindings
" Tab completion
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" GoTo navigation
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Show documentation
nnoremap <silent> K :call ShowDocumentation()<CR>
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Rename
nmap <leader>rn <Plug>(coc-rename)

" Format
xmap <leader>f  <Plug>(coc-format-selected)
nmap <leader>f  <Plug>(coc-format-selected)

" Code action
xmap <leader>a  <Plug>(coc-codeaction-selected)
nmap <leader>a  <Plug>(coc-codeaction-selected)

" Diagnostics navigation
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

" Key Mappings
let mapleader = " "

" ============================================================================
" FILE MANAGER - Multiple Options
" ============================================================================

" Primary: Use Vim's built-in file explorer (ALWAYS WORKS!)
" Ctrl+e for file explorer
nnoremap <C-e> :Lexplore<CR>
nnoremap <leader>e :Lexplore<CR>

" Alternative: Dirvish (if installed)
nnoremap <leader>ed :Dirvish<CR>

" Netrw settings (built-in file explorer - NO PLUGINS NEEDED)
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_altv = 1
let g:netrw_winsize = 25
let g:netrw_keepdir = 0
let g:netrw_localcopydircmd = 'cp -r'

" Better netrw file opening
let g:netrw_fastbrowse = 2

" ============================================================================
" TERMINAL - Using Vim's built-in terminal (works like nvim!)
" ============================================================================
" Open terminal in horizontal split at bottom with Ctrl+t or :term
nnoremap <C-t> :below terminal ++rows=12<CR>
nnoremap <leader>tt :below terminal ++rows=12<CR>

" Open terminal in new tab
nnoremap <leader>tT :tab terminal<CR>

" Terminal mode mappings
" Exit terminal mode easily with Esc
tnoremap <Esc> <C-\><C-n>

" Navigate from terminal with Ctrl+w
tnoremap <C-w>h <C-\><C-n><C-w>h
tnoremap <C-w>j <C-\><C-n><C-w>j
tnoremap <C-w>k <C-\><C-n><C-w>k
tnoremap <C-w>l <C-\><C-n><C-w>l
tnoremap <C-w>w <C-\><C-n><C-w>w

" Close terminal window
tnoremap <C-d> exit<CR>

" Custom terminal command
command! Term below terminal ++rows=12

" ============================================================================
" OTHER KEY MAPPINGS
" ============================================================================

" Save and Quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>Q :qa!<CR>

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Resize windows
nnoremap <C-Up> :resize +2<CR>
nnoremap <C-Down> :resize -2<CR>
nnoremap <C-Left> :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" Buffer navigation
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

" Clear search highlighting
nnoremap <leader>h :nohlsearch<CR>

" FZF mappings
nnoremap <C-p> :Files<CR>
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :Rg<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fh :History<CR>

" Toggle relative line numbers
nnoremap <leader>n :set relativenumber!<CR>

" Split windows
nnoremap <leader>sv :vsplit<CR>
nnoremap <leader>sh :split<CR>

" Auto Commands
" Return to last edit position
autocmd BufReadPost *
  \ if line("'\"") > 0 && line("'\"") <= line("$") |
  \   exe "normal! g`\"" |
  \ endif

" Remove trailing whitespace on save
autocmd BufWritePre * :%s/\s\+$//e

" Start NERDTree when Vim starts with a directory
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists("s:std_in") | exe 'NERDTree' argv()[0] | wincmd p | ene | exe 'cd '.argv()[0] | endif

" ============================================================================
" QUICK REFERENCE GUIDE
" ============================================================================
" FILE EXPLORER (NERDTree):
"   Ctrl+e          - Toggle file explorer
"   Space+e         - Toggle file explorer
"   Space+e+f       - Find current file in explorer
"
"   Inside NERDTree:
"   Enter           - Open file/directory
"   o               - Open in split
"   i               - Open in vertical split
"   t               - Open in new tab
"   s               - Open file with system default
"   m               - Show menu (create, delete, move files)
"   R               - Refresh
"   ?               - Toggle help
"   q               - Close NERDTree
"
" TERMINAL:
"   Ctrl+t          - Open terminal at bottom
"   Space+t+t       - Open terminal at bottom
"   Space+t+T       - Open terminal in new tab
"   :Term           - Open terminal (manual command)
"   Esc             - Exit terminal mode to normal mode
"   Ctrl+d or exit  - Close terminal
"
" FILES (Fuzzy Finder):
"   Ctrl+p          - Find files
"   Space+f+f       - Find files
"   Space+f+g       - Search in files (ripgrep)
"   Space+f+b       - List open buffers
"   Space+f+h       - File history
"
" LSP (Code Intelligence):
"   gd              - Go to definition
"   gy              - Go to type definition
"   gi              - Go to implementation
"   gr              - Show references
"   K               - Show documentation
"   Space+r+n       - Rename symbol
"   Space+f         - Format code
"   Space+a         - Code actions
"   [g              - Previous diagnostic
"   ]g              - Next diagnostic
"
" WINDOW MANAGEMENT:
"   Ctrl+h/j/k/l    - Navigate between windows
"   Ctrl+arrows     - Resize windows
"   Space+s+v       - Vertical split
"   Space+s+h       - Horizontal split
"
" BUFFERS:
"   Space+b+n       - Next buffer
"   Space+b+p       - Previous buffer
"   Space+b+d       - Delete buffer
"
" GENERAL:
"   Space+w         - Save file
"   Space+q         - Quit
"   Space+h         - Clear search highlight
"   Space+n         - Toggle relative numbers
" ============================================================================
