let mapleader = " "
let maplocalleader = "\\"

call plug#begin('~/.vim/plugged')
Plug 'morhetz/gruvbox'
Plug 'yegappan/lsp'
Plug 'girishji/vimcomplete'
Plug 'girishji/autosuggest.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'lambdalisue/fern.vim'
Plug 'lambdalisue/fern-git-status.vim'
Plug 'lambdalisue/fern-hijack.vim'
Plug 'vim-airline/vim-airline'
Plug 'airblade/vim-gitgutter'
Plug 'APZelos/blamer.nvim'
Plug 'rhysd/conflict-marker.vim'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'LunarWatcher/auto-pairs'
Plug 'tpope/vim-sleuth'
Plug 'easymotion/vim-easymotion'
Plug 'RRethy/vim-illuminate'
Plug 'mg979/vim-visual-multi'
Plug 'dyng/ctrlsf.vim'
Plug 'voldikss/vim-floaterm'
Plug 'xolox/vim-misc'
Plug 'xolox/vim-session'
Plug 'wfxr/minimap.vim'
call plug#end()

packadd! comment

set encoding=utf-8
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯЖХЪ;ABCDEFGHIJKLMNOPQRSTUVWXYZ:{},фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz
" Без этого langmap применяется к результату маппингов и ломает их
set nolangremap
set hidden autoread
set incsearch hlsearch
set backspace=indent,eol,start
set laststatus=2
set wildmenu wildoptions=pum
set ttimeout ttimeoutlen=50
set number
set expandtab smartindent autoindent tabstop=4 shiftwidth=4
set mouse=
set colorcolumn=140
set termguicolors
set background=dark
set undolevels=1000 undoreload=10000
set clipboard=unnamed
set updatetime=500
set directory=$HOME/.vim/swap//
set completeopt=menuone,noinsert,popup

let g:gruvbox_sign_column = 'bg0'
colorscheme gruvbox

augroup lsp_setup
  autocmd!
  autocmd User LspSetup call LspOptionsSet(#{
        \ autoHighlightDiags: v:true,
        \ showDiagWithSign: v:true,
        \ showDiagWithVirtualText: v:true,
        \ diagVirtualTextAlign: 'after',
        \ highlightDiagInline: v:true,
        \ showDiagInPopup: v:true,
        \ showSignature: v:true,
        \ })
  autocmd User LspSetup call LspAddServer([#{
        \ name: 'gopls',
        \ filetype: ['go', 'gomod'],
        \ path: '$HOME/go/bin/gopls',
        \ args: ['serve'],
        \ syncInit: v:true,
        \ workspaceConfig: #{gopls: #{
        \   analyses: #{unusedparams: v:true, unreachable: v:true},
        \   staticcheck: v:true,
        \   completeUnimported: v:true,
        \ }},
        \ }])
  autocmd User LspAttached nnoremap <buffer><silent> gd <Cmd>LspGotoDefinition<CR>
  autocmd User LspAttached nnoremap <buffer><silent> K <Cmd>LspHover<CR>
  autocmd User LspAttached nnoremap <buffer><silent> <Leader>rn <Cmd>LspRename<CR>
  autocmd User LspAttached nnoremap <buffer><silent> L <Cmd>LspDiag current<CR>
augroup END

let g:vimcomplete_tab_enable = 1
let g:vimcomplete_cr_enable = 0
let g:AutoPairsMapCR = 0
augroup completion_setup
  autocmd!
  autocmd VimEnter * call VimCompleteOptionsSet(#{
        \ completor: #{setCompleteOpt: v:false},
        \ buffer: #{enable: v:true, otherBuffersCount: 0},
        \ path: #{enable: v:true},
        \ lsp: #{enable: v:true, maxCount: 1000},
        \ })
augroup END
" Enter принимает пункт меню, иначе перенос строки с раскрытием скобок от auto-pairs
inoremap <expr> <CR> pumvisible() ? "\<Plug>(vimcomplete-skip)\<C-y>" : "\<C-g>u\<CR>\<Plug>AutoPairsReturn"
imap <C-a> <Plug>(vimcomplete-do-complete)

let g:fern#default_hidden = 1
augroup fern_maps
  autocmd!
  autocmd FileType fern {
    nmap <buffer><expr><nowait> <CR> fern#smart#leaf("\<Plug>(fern-action-open)\<Cmd>FernDo close -drawer -stay\<CR>", "\<Plug>(fern-action-expand)", "\<Plug>(fern-action-collapse)")
    nmap <buffer><expr><nowait> o fern#smart#leaf("\<Plug>(fern-action-open)\<Cmd>FernDo close -drawer -stay\<CR>", "\<Plug>(fern-action-expand)", "\<Plug>(fern-action-collapse)")
    nmap <buffer><expr><nowait> щ fern#smart#leaf("\<Plug>(fern-action-open)\<Cmd>FernDo close -drawer -stay\<CR>", "\<Plug>(fern-action-expand)", "\<Plug>(fern-action-collapse)")
    nmap <buffer><nowait> s <Plug>(fern-action-open:vsplit)<Cmd>FernDo close -drawer -stay<CR>
    nmap <buffer><nowait> S <Plug>(fern-action-open:split)<Cmd>FernDo close -drawer -stay<CR>
    nmap <buffer><nowait> w <Plug>(fern-action-open:select)
    nmap <buffer><nowait> C <Plug>(fern-action-collapse)
    nmap <buffer><nowait> a <Plug>(fern-action-new-path)
    nmap <buffer><nowait> A <Plug>(fern-action-new-dir)
    nmap <buffer><nowait> d <Plug>(fern-action-remove)
    nmap <buffer><nowait> r <Plug>(fern-action-move)
    nmap <buffer><nowait> y <Plug>(fern-action-clipboard-copy)
    nmap <buffer><nowait> x <Plug>(fern-action-clipboard-move)
    nmap <buffer><nowait> p <Plug>(fern-action-clipboard-paste)
    nmap <buffer><nowait> H <Plug>(fern-action-hidden:toggle)
    nmap <buffer><nowait> R <Plug>(fern-action-reload)
    nmap <buffer><nowait> . <Plug>(fern-action-enter)
    nmap <buffer><nowait> P <Plug>(fern-action-preview)
    nmap <buffer><expr><nowait> q fern#smart#drawer("\<Cmd>close\<CR>", "\<C-^>")
    nmap <buffer> ga <Plug>(fern-action-choice)
    nmap <buffer> g. <Plug>(fern-action-repeat)
  }
augroup END
nnoremap <silent> <Leader>e :Fern . -drawer -width=40 -reveal=% -toggle<CR>
nnoremap <silent> <Leader>у :Fern . -drawer -width=40 -reveal=% -toggle<CR>
nnoremap <silent> <Leader>gs :Git<CR>
nnoremap <silent> <Leader>пы :Git<CR>

nnoremap <silent> <C-p> :Files<CR>
nnoremap <silent> <C-з> :Files<CR>
nnoremap <silent> <Leader>fg :RG<CR>
nnoremap <silent> <Leader>ап :RG<CR>
nnoremap <silent> <Leader>fb :Buffers<CR>
nnoremap <silent> <Leader>аи :Buffers<CR>
nnoremap <silent> <Leader>fh :Helptags<CR>
nnoremap <silent> <Leader>ар :Helptags<CR>

let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_idx_mode = 1
nnoremap <silent> <Leader>l :bnext<CR>
nnoremap <silent> <Leader>д :bnext<CR>
nnoremap <silent> <Leader>h :bprevious<CR>
nnoremap <silent> <Leader>р :bprevious<CR>
nnoremap <silent> <Leader>x :bd<CR>
nnoremap <silent> <Leader>ч :bd<CR>
nmap <Leader>1 <Plug>AirlineSelectTab1
nmap <Leader>2 <Plug>AirlineSelectTab2
nmap <Leader>3 <Plug>AirlineSelectTab3
nmap <Leader>4 <Plug>AirlineSelectTab4
nmap <Leader>5 <Plug>AirlineSelectTab5
nmap <Leader>6 <Plug>AirlineSelectTab6
nmap <Leader>7 <Plug>AirlineSelectTab7
nmap <Leader>8 <Plug>AirlineSelectTab8
nmap <Leader>9 <Plug>AirlineSelectTab9

let g:gitgutter_map_keys = 0
let g:gitgutter_preview_win_floating = 1
nmap <Leader>ghp <Plug>(GitGutterPreviewHunk)
nmap <Leader>прз <Plug>(GitGutterPreviewHunk)
nmap <Leader>ghu <Plug>(GitGutterUndoHunk)
nmap <Leader>прг <Plug>(GitGutterUndoHunk)

let g:blamer_enabled = 1
let g:blamer_delay = 1000
let g:blamer_relative_time = 1
let g:blamer_template = '<commit-short> • <author>, <author-time> - <summary>'

let g:Illuminate_delay = 300
let g:Illuminate_ftblacklist = ['fugitive', 'fern']

let g:VM_show_warnings = 0
nmap <C-j> <Plug>(VM-Add-Cursor-Down)
nmap <C-о> <Plug>(VM-Add-Cursor-Down)
nmap <C-k> <Plug>(VM-Add-Cursor-Up)
nmap <C-л> <Plug>(VM-Add-Cursor-Up)
xmap <Leader>m <Plug>(VM-Visual-Cursors)
xmap <Leader>ь <Plug>(VM-Visual-Cursors)
nmap <Leader>a <Plug>(VM-Select-All)
nmap <Leader>ф <Plug>(VM-Select-All)
xmap <Leader>a <Plug>(VM-Visual-All)
xmap <Leader>ф <Plug>(VM-Visual-All)
xmap <Leader>A <Plug>(VM-Visual-Find)
xmap <Leader>Ф <Plug>(VM-Visual-Find)
nmap <Leader>d <Plug>(VM-Find-Under)
nmap <Leader>в <Plug>(VM-Find-Under)
let g:VM_maps = {}
let g:VM_maps['Skip Region'] = '<Leader>D'

let g:ctrlsf_backend = 'rg'
nnoremap <silent> <Leader>S :CtrlSFToggle<CR>
nmap <Leader>sw <Plug>CtrlSFCwordExec
xmap <Leader>sw <Plug>CtrlSFVwordExec
nnoremap <Leader>sp :CtrlSF <C-R><C-W> %<CR>

let g:floaterm_wintype = 'split'
let g:floaterm_height = 0.7
" N<C-\> переключает терминал номер N (без числа — первый), как в toggleterm
nnoremap <silent> <C-\> :<C-u>execute 'FloatermToggle term' . v:count1<CR>
nnoremap <silent> <C-ё> :<C-u>execute 'FloatermToggle term' . v:count1<CR>
tnoremap <silent> <C-\> <Cmd>FloatermToggle<CR>
tnoremap <silent> <C-ё> <Cmd>FloatermToggle<CR>
tnoremap <C-n> <C-\><C-n>
" Без этого :q не выходит, пока в фоне живёт терминал (E947); так фоновые терминалы завершаются, как в nvim
augroup terminal_kill
  autocmd!
  autocmd TerminalOpen * call term_setkill(str2nr(expand('<abuf>')), 'hup')
augroup END

let g:session_autosave = 'no'
let g:session_autoload = 'no'
nnoremap <Leader>ss :SaveSession<Space>
nnoremap <Leader>sl :OpenSession<Space>
nnoremap <Leader>sd :DeleteSession<Space>

let g:minimap_git_colors = 1
nnoremap <silent> <Leader>mo :Minimap<CR>
nnoremap <silent> <Leader>mc :MinimapClose<CR>
nnoremap <silent> <Leader>mm :MinimapToggle<CR>

nmap пв gd
nnoremap <silent> <C-d> <C-d>zz
nnoremap <silent> <C-в> <C-d>zz
nnoremap <silent> <C-u> <C-u>zz
nnoremap <silent> <C-г> <C-u>zz
nnoremap <Up> <Nop>
nnoremap <Down> <Nop>
nnoremap <Left> <Nop>
nnoremap <Right> <Nop>
inoremap <M-3> #
nnoremap <silent> <Leader><Leader>h :nohlsearch<CR>
nnoremap <silent> <Leader><Leader>р :nohlsearch<CR>
