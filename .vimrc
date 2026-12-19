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
Plug 'vlds1/vim-inline-blame', { 'commit': 'fde8e1da29eb95f1bcc575e2dc190dea8066f250' }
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
Plug 'wfxr/minimap.vim', { 'commit': '28c530f8e0929b73ef27c86f705ff8bcfcec97d8' }
Plug 'moll/vim-bbye', { 'commit': '25ef93ac5a87526111f43e5110675032dbcacf56' }
Plug 'sbdchd/neoformat', { 'commit': '9d95e5ca3ab263363758d5b1d7a174a30556ab2d' }
Plug 'vlds1/vim-terminal-tabs', { 'commit': '41ed50547e0280af9388837b74ab26f35ef59ad5' }
call plug#end()

packadd! comment

set encoding=utf-8
" Icons like ⏸ and ⏺ take one cell, as in Terminal and in programs; Vim's 'emoji' gives them two,
" and full-screen programs in the terminal leave stray characters
set noemoji
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯЖХЪ;ABCDEFGHIJKLMNOPQRSTUVWXYZ:{},фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz
" Without this, langmap is applied to the output of mappings and breaks them
set nolangremap
set hidden autoread
" Ask instead of refusing when unsaved changes are in the way: an empty buffer left by <Leader>x
" that got a stray change (p, .) would otherwise stop files from the tree opening in its window
set confirm
set incsearch hlsearch ignorecase smartcase
set backspace=indent,eol,start
set laststatus=2
set wildmenu wildoptions=pum
set ttimeout ttimeoutlen=50
" Cursor: a bar in Insert mode, an underline in Replace mode, a block elsewhere
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"
set number signcolumn=yes
set expandtab smartindent autoindent tabstop=4 shiftwidth=4
set mouse=
set colorcolumn=140
set termguicolors
set background=dark
set undolevels=1000 undoreload=10000
set clipboard=unnamed
set updatetime=500
set directory=$HOME/.vim/swap//
set undofile undodir=$HOME/.vim/undo//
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
  autocmd User LspAttached nnoremap <buffer><silent> gr <Cmd>LspShowReferences<CR>
  autocmd User LspAttached nnoremap <buffer><silent> gi <Cmd>LspGotoImpl<CR>
  autocmd User LspAttached nnoremap <buffer><silent> <Leader>ca <Cmd>LspCodeAction<CR>
  autocmd User LspAttached nnoremap <buffer><silent> [d <Cmd>LspDiag prevWrap<CR>
  autocmd User LspAttached nnoremap <buffer><silent> ]d <Cmd>LspDiag nextWrap<CR>
augroup END

" goimports formats (gofmt) and fixes imports in one pass, only for Go files;
" on a syntax error neoformat leaves the buffer untouched
let g:neoformat_enabled_go = ['goimports']
let g:neoformat_go_goimports = #{exe: expand('~/go/bin/goimports'), stdin: 1}
let g:neoformat_only_msg_on_error = 1
augroup format_on_save
  autocmd!
  autocmd BufWritePre *.go Neoformat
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
let g:fern_git_status#indexed_character = '●'
let g:fern_git_status#stained_character = '●'
highlight FernGitStatusIndex     guifg=#E2C08D ctermfg=180
highlight FernGitStatusWorktree  guifg=#E2C08D ctermfg=180
highlight FernGitStatusUntracked guifg=#73C991 ctermfg=78
highlight FernGitStatusIgnored   guifg=#8C8C8C ctermfg=245
highlight FernGitStatusUnmerged  guifg=#E4676B ctermfg=167
" fern-git-status refreshes only when the tree is redrawn; redraw it after saving and on returning to Vim
augroup fern_git_refresh
  autocmd!
  autocmd BufWritePost,FocusGained * call map(filter(tabpagebuflist(), 'getbufvar(v:val, "&filetype") ==# "fern"'), 'fern#helper#new(v:val).async.redraw()')
augroup END
let g:fern#renderer#default#leaf_symbol = '  '
let g:fern#renderer#default#collapsed_symbol = '> '
let g:fern#renderer#default#expanded_symbol = 'v '
highlight FernBranchText guifg=#83a598 ctermfg=109 gui=bold cterm=bold
highlight link FernBranchSymbol FernBranchText
highlight link FernRootText FernBranchText
let g:fern#disable_drawer_hover_popup = 1
" The file tree is a bit darker than the code, the same as the terminal; no line numbers, no ~
highlight link FernWindow Terminal
augroup fern_window
  autocmd!
  autocmd FileType fern setlocal nonumber norelativenumber | let &l:fillchars = 'eob: '
  " 'winhighlight' appeared in Vim 9.2; without the check the tree breaks in the older macOS /usr/bin/vim
  if exists('+winhighlight')
    autocmd FileType fern setlocal winhighlight=Normal:FernWindow,SignColumn:FernWindow
  endif
augroup END
augroup fern_maps
  autocmd!
  autocmd FileType fern {
    nmap <buffer> <Plug>(fern-action-expand) <Plug>(fern-action-expand:stay)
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
" The tree follows the current file; a file outside the project leaves it as it is
augroup fern_follow
  autocmd!
  autocmd BufEnter * if &buftype ==# '' && stridx(expand('%:p'), getcwd() . '/') == 0
        \ | silent! execute 'FernDo -drawer -stay FernReveal' fnameescape(expand('%:p')) | endif
augroup END
nnoremap <silent> <Leader>gs :Git<CR>
nnoremap <silent> <Leader>пы :Git<CR>

" Buffer and file commands always act on a code window: from the terminal or the file tree, jump to one first
function! s:FocusCodeWindow() abort
  let IsCode = {w -> getbufvar(winbufnr(w), '&buftype') ==# '' && getbufvar(winbufnr(w), '&filetype') !=# 'fern'}
  if IsCode(winnr())
    return
  endif
  let target = IsCode(winnr('#')) ? winnr('#') : get(filter(range(1, winnr('$')), {_, w -> IsCode(w)}), 0, 0)
  if target > 0
    execute target . 'wincmd w'
  endif
endfunction

nnoremap <silent> <C-p> <Cmd>call <SID>FocusCodeWindow()<CR>:Files<CR>
nnoremap <silent> <C-з> <Cmd>call <SID>FocusCodeWindow()<CR>:Files<CR>
nnoremap <silent> <Leader>fg <Cmd>call <SID>FocusCodeWindow()<CR>:RG<CR>
nnoremap <silent> <Leader>ап <Cmd>call <SID>FocusCodeWindow()<CR>:RG<CR>
nnoremap <silent> <Leader>fb <Cmd>call <SID>FocusCodeWindow()<CR>:Buffers<CR>
nnoremap <silent> <Leader>аи <Cmd>call <SID>FocusCodeWindow()<CR>:Buffers<CR>
nnoremap <silent> <Leader>fh :Helptags<CR>
nnoremap <silent> <Leader>ар :Helptags<CR>

let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_idx_mode = 1
" gruvbox paints the empty part of the buffer line like the code; make it a bar, like the status line
augroup airline_tabfill
  autocmd!
  autocmd User AirlineAfterTheme highlight airline_tabfill guibg=#3c3836 ctermbg=237
augroup END
nnoremap <silent> <Leader>l <Cmd>call <SID>FocusCodeWindow()<CR>:bnext<CR>
nnoremap <silent> <Leader>д <Cmd>call <SID>FocusCodeWindow()<CR>:bnext<CR>
nnoremap <silent> <Leader>h <Cmd>call <SID>FocusCodeWindow()<CR>:bprevious<CR>
nnoremap <silent> <Leader>р <Cmd>call <SID>FocusCodeWindow()<CR>:bprevious<CR>
nnoremap <silent> <Leader>x <Cmd>call <SID>FocusCodeWindow()<CR>:Bdelete<CR>
nnoremap <silent> <Leader>ч <Cmd>call <SID>FocusCodeWindow()<CR>:Bdelete<CR>
nnoremap <Leader>H <C-w>h
nnoremap <Leader>J <C-w>j
nnoremap <Leader>K <C-w>k
nnoremap <Leader>L <C-w>l
nnoremap <Leader>Р <C-w>h
nnoremap <Leader>О <C-w>j
nnoremap <Leader>Л <C-w>k
nnoremap <Leader>Д <C-w>l
" With "Use Option as Meta key" (Terminal → Settings → Profiles → Keyboard) the terminal sends
" Option+key as Esc+key; this tells Vim which of those are Alt keys
execute "set <M-h>=\eh <M-j>=\ej <M-k>=\ek <M-l>=\el <M-n>=\en <M-x>=\ex <M-r>=\er <M-3>=\e3"
" Option with the Russian layout (Esc+р and so on) has no <M-…> names in Vim; <t_rh> and the rest name
" these codes and are mapped next to <M-h> and the rest. The last byte of р is 0x80, which Vim reads as 0x80 0xfe X
execute "set <t_rh>=\eр\xfeX <t_rj>=\eо <t_rk>=\eл <t_rl>=\eд <t_rn>=\eт <t_rx>=\eч <t_rr>=\eк"
" Where they aren't mapped they would type their names (<t_rh>): in Insert and Command-line mode they type the letter,
" in the terminal Option+о/л reach the program as before
noremap! <t_rh> р| noremap! <t_rj> о| noremap! <t_rk> л| noremap! <t_rl> д
noremap! <t_rn> т| noremap! <t_rx> ч| noremap! <t_rr> к
tnoremap <t_rj> <Esc>о| tnoremap <t_rk> <Esc>л
inoremap <M-3> #
" Option+h/j/k/l move between windows too; inside a terminal Option+h/l switch its tabs instead
nnoremap <M-h> <C-w>h
nnoremap <M-j> <C-w>j
nnoremap <M-k> <C-w>k
nnoremap <M-l> <C-w>l
nnoremap <t_rh> <C-w>h
nnoremap <t_rj> <C-w>j
nnoremap <t_rk> <C-w>k
nnoremap <t_rl> <C-w>l
nmap <Leader>1 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab1
nmap <Leader>2 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab2
nmap <Leader>3 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab3
nmap <Leader>4 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab4
nmap <Leader>5 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab5
nmap <Leader>6 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab6
nmap <Leader>7 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab7
nmap <Leader>8 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab8
nmap <Leader>9 <Cmd>call <SID>FocusCodeWindow()<CR><Plug>AirlineSelectTab9

let g:gitgutter_map_keys = 0
let g:gitgutter_preview_win_floating = 1
" Signs show changes since the last commit, so staged lines keep them until the commit
let g:gitgutter_diff_base = 'HEAD'
nmap <Leader>ghp <Plug>(GitGutterPreviewHunk)
nmap <Leader>прз <Plug>(GitGutterPreviewHunk)
nmap <Leader>ghu <Plug>(GitGutterUndoHunk)
nmap <Leader>прг <Plug>(GitGutterUndoHunk)

let g:inline_blame_delay = 300
let g:inline_blame_format = '<commit-short> • <author>, <author-time> - <summary>'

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
let g:floaterm_height = 0.95
highlight Terminal guifg=#ebdbb2 guibg=#1d2021 ctermfg=223 ctermbg=234
tnoremap <C-n> <C-\><C-n>
" Without this, :q refuses to quit while a background terminal is running (E947); this ends them on exit, like nvim
augroup terminal_kill
  autocmd!
  autocmd TerminalOpen * call term_setkill(str2nr(expand('<abuf>')), 'hup')
augroup END

" Terminal windows always keep their terminal (commands like :edit or :bnext can't replace it)
" and look the same in normal mode (C-n) as in terminal mode: dark background, no line numbers, no ~
augroup terminal_window
  autocmd!
  autocmd User FloatermOpen setlocal winfixbuf nonumber norelativenumber signcolumn=no wincolor=Terminal | let &l:fillchars = 'eob: '
augroup END

" vim-terminal-tabs: C-\ hides the terminal or shows the one shown last (N C-\ terminal N, like toggleterm),
" Russian layout duplicates, Option keys that work only inside the terminal, colors
let g:terminal_tabs_mappings = {
      \ 'toggle': ['<C-\>', '<C-ё>'],
      \ 'new': ['<Leader>tn', '<Leader>ет'],
      \ 'close': ['<Leader>tx', '<Leader>еч'],
      \ 'next': ['<Leader>tl', '<Leader>ед'],
      \ 'prev': ['<Leader>th', '<Leader>ер'],
      \ 'rename': ['<Leader>tr', '<Leader>ек'],
      \ 'tabs': ['<Leader>tt', '<Leader>ее'],
      \ }
let g:terminal_tabs_terminal_mappings = {
      \ 'toggle': ['<C-\>', '<C-ё>'],
      \ 'new': ['<M-n>', '<t_rn>'], 'close': ['<M-x>', '<t_rx>'], 'next': ['<M-l>', '<t_rl>'],
      \ 'prev': ['<M-h>', '<t_rh>'], 'rename': ['<M-r>', '<t_rr>'],
      \ }
highlight TerminalTabSel guifg=#282828 guibg=#83a598 ctermfg=235 ctermbg=109 gui=bold cterm=bold
highlight TerminalTab guifg=#a89984 guibg=#3c3836 ctermfg=246 ctermbg=237
highlight TerminalTabFill guibg=#3c3836 ctermbg=237

let g:minimap_git_colors = 1
nnoremap <silent> <Leader>mo :Minimap<CR>
nnoremap <silent> <Leader>mc :MinimapClose<CR>
nnoremap <silent> <Leader>mm :MinimapToggle<CR>

nmap пв gd
nmap пк gr
nmap пш gi
nmap <Leader>сф <Leader>ca
nmap хв [d
nmap ъв ]d
nmap Л K
nmap Д L
nnoremap <silent> <C-d> <C-d>zz
nnoremap <silent> <C-в> <C-d>zz
nnoremap <silent> <C-u> <C-u>zz
nnoremap <silent> <C-г> <C-u>zz
nnoremap <Up> <Nop>
nnoremap <Down> <Nop>
nnoremap <Left> <Nop>
nnoremap <Right> <Nop>
nnoremap <silent> <Leader><Leader>h :nohlsearch<CR>
nnoremap <silent> <Leader><Leader>р :nohlsearch<CR>
