let mapleader = " "
let maplocalleader = "\\"

call plug#begin('~/.vim/plugged')
" LSP client and completion are not pinned: they are updated together with gopls
Plug 'yegappan/lsp'
Plug 'girishji/vimcomplete'

Plug 'morhetz/gruvbox', { 'commit': 'ef8864bb42bf244f0295d1c5a403b27e3d139695' }
Plug 'girishji/autosuggest.vim', { 'commit': 'cef62ad9e29a0516aa3933e3c896c9f9c60bb70b' }
Plug 'junegunn/fzf', { 'commit': '75bf7e10a37a1083bad048e520b61214652773a8', 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim', { 'commit': 'fe5f1fd45418c1a4d905f44a59357008058cc789' }
Plug 'lambdalisue/fern.vim', { 'commit': 'eaf8395c355bbc1e09d273b59affc92ede28dadd' }
Plug 'lambdalisue/fern-git-status.vim', { 'commit': '151336335d3b6975153dad77e60049ca7111da8e' }
Plug 'lambdalisue/fern-hijack.vim', { 'commit': 'f65524899231b15528066744e714fb344abf0892' }
Plug 'vim-airline/vim-airline', { 'commit': '059052c8ed4252e90398271c831a9aafd35a84c9' }
Plug 'airblade/vim-gitgutter', { 'commit': '90b75207bd9b55d8ac4af15f72b4e935462014d0' }
Plug 'APZelos/blamer.nvim', { 'commit': 'e0d43c11697300eb68f00d69df8b87deb0bf52dc' }
Plug 'rhysd/conflict-marker.vim', { 'commit': '62742b2ffe7a433988759c67b5c5a22eff74a14b' }
Plug 'tpope/vim-fugitive', { 'commit': '3b753cf8c6a4dcde6edee8827d464ba9b8c4a6f0' }
Plug 'tpope/vim-surround', { 'commit': '3d188ed2113431cf8dac77be61b842acb64433d9' }
Plug 'tpope/vim-repeat', { 'commit': '65846025c15494983dafe5e3b46c8f88ab2e9635' }
Plug 'LunarWatcher/auto-pairs', { 'commit': '94d0577fea5c0b3dc71dbd2df7667dcffb830b3b' }
Plug 'tpope/vim-sleuth', { 'commit': 'be69bff86754b1aa5adcbb527d7fcd1635a84080' }
Plug 'easymotion/vim-easymotion', { 'commit': 'b3cfab2a6302b3b39f53d9fd2cd997e1127d7878' }
Plug 'RRethy/vim-illuminate', { 'commit': '1cc33d347c574c3bd21a4852fc9ffed677c1c58c' }
Plug 'mg979/vim-visual-multi', { 'commit': 'a6975e7c1ee157615bbc80fc25e4392f71c344d4' }
Plug 'dyng/ctrlsf.vim', { 'commit': '39db9af4d26a91a8a6261c66ffb624f8b3d29114' }
Plug 'voldikss/vim-floaterm', { 'commit': 'a5eceb4b74284853c9ca6845e83cd81b7c441d06' }
Plug 'xolox/vim-misc', { 'commit': '3e6b8fb6f03f13434543ce1f5d24f6a5d3f34f0b' }
Plug 'xolox/vim-session', { 'commit': '9e9a6088f0554f6940c19889d0b2a8f39d13f2bb' }
Plug 'wfxr/minimap.vim', { 'commit': '28c530f8e0929b73ef27c86f705ff8bcfcec97d8' }
call plug#end()

packadd! comment

set encoding=utf-8
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯЖХЪ;ABCDEFGHIJKLMNOPQRSTUVWXYZ:{},фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz
" Without this, langmap is applied to the output of mappings and breaks them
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
" Enter accepts the menu item, otherwise inserts a newline with auto-pairs bracket expansion
inoremap <expr> <CR> pumvisible() ? "\<Plug>(vimcomplete-skip)\<C-y>" : "\<C-g>u\<CR>\<Plug>AutoPairsReturn"
imap <C-a> <Plug>(vimcomplete-do-complete)

let g:fern#default_hidden = 1
let g:fern#renderer#default#leaf_symbol = '  '
let g:fern#renderer#default#collapsed_symbol = '> '
let g:fern#renderer#default#expanded_symbol = 'v '
highlight FernBranchText guifg=#83a598 ctermfg=109 gui=bold cterm=bold
highlight link FernBranchSymbol FernBranchText
highlight link FernRootText FernBranchText
let g:fern#disable_drawer_hover_popup = 1
augroup fern_maps
  autocmd!
  autocmd FileType fern {
    nmap <buffer><expr><nowait> <CR> fern#smart#leaf("\<Plug>(fern-action-open)", "\<Plug>(fern-action-expand)", "\<Plug>(fern-action-collapse)")
    nmap <buffer><expr><nowait> o fern#smart#leaf("\<Plug>(fern-action-open)", "\<Plug>(fern-action-expand)", "\<Plug>(fern-action-collapse)")
    nmap <buffer><expr><nowait> щ fern#smart#leaf("\<Plug>(fern-action-open)", "\<Plug>(fern-action-expand)", "\<Plug>(fern-action-collapse)")
    nmap <buffer><nowait> s <Plug>(fern-action-open:vsplit)
    nmap <buffer><nowait> S <Plug>(fern-action-open:split)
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
nnoremap <silent> <Leader>e :Fern . -drawer -width=48 -reveal=% -toggle<CR>
nnoremap <silent> <Leader>у :Fern . -drawer -width=48 -reveal=% -toggle<CR>
nnoremap <silent> <Leader>] :FernDo 5wincmd > -drawer -stay<CR>
nnoremap <silent> <Leader>ъ :FernDo 5wincmd > -drawer -stay<CR>
nnoremap <silent> <Leader>[ :FernDo 5wincmd <lt> -drawer -stay<CR>
nnoremap <silent> <Leader>х :FernDo 5wincmd <lt> -drawer -stay<CR>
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
nnoremap <Leader>H <C-w>h
nnoremap <Leader>J <C-w>j
nnoremap <Leader>K <C-w>k
nnoremap <Leader>L <C-w>l
nnoremap <Leader>Р <C-w>h
nnoremap <Leader>О <C-w>j
nnoremap <Leader>Л <C-w>k
nnoremap <Leader>Д <C-w>l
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
highlight Terminal guifg=#ebdbb2 guibg=#1d2021 ctermfg=223 ctermbg=234
" N<C-\> toggles terminal number N (the first one without a count), like toggleterm
nnoremap <silent> <C-\> :<C-u>execute 'FloatermToggle term' . v:count1<CR>
nnoremap <silent> <C-ё> :<C-u>execute 'FloatermToggle term' . v:count1<CR>
tnoremap <silent> <C-\> <Cmd>FloatermToggle<CR>
tnoremap <silent> <C-ё> <Cmd>FloatermToggle<CR>
tnoremap <C-n> <C-\><C-n>
" Without this, :q refuses to quit while a background terminal is running (E947); this ends them on exit, like nvim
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
