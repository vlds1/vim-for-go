" fern-git-colors - git status in the fern.vim tree, colored as in VS Code
" Each file shows its `git status -s` badge, and the badge and the name take the color of the change.
" A folder shows a dot where something inside is changed and takes the color of the most important
" change inside. It does what fern-git-status does, so use one or the other.

if exists('g:loaded_fern_git_colors')
  finish
endif
let g:loaded_fern_git_colors = 1

augroup fern_git_colors
  autocmd!
  if v:vim_did_enter
    call fern_git_colors#init()
  else
    autocmd VimEnter * ++once call fern_git_colors#init()
  endif
  " fern asks git only when the tree is redrawn: also after saving a file and on coming back to Vim
  autocmd BufWritePost,FocusGained * call fern_git_colors#redraw()
  " A color scheme clears the colors
  autocmd ColorScheme * call fern_git_colors#highlight()
augroup END
