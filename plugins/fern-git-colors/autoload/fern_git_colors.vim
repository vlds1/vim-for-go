" fern-git-colors - git status in the fern.vim tree, colored as in VS Code

let s:Process = vital#fern#import('Async.Promise.Process')

let s:DOT = '●'
" Hidden after the badge: the kind of change, which picks the color of the name, the badge and the dot
let s:MARK = "\x02"
let s:GROUPS = {'M': 'Modified', 'A': 'Added', 'U': 'Untracked', 'R': 'Renamed', 'D': 'Deleted', '!': 'Conflict', 'I': 'Ignored'}
" A folder takes the color of the most important change inside it
let s:PRIORITY = {'!': 6, 'M': 5, 'D': 4, 'A': 3, 'R': 3, 'U': 2}
let s:CONFLICT = '^\%(DD\|AU\|UD\|UA\|DU\|AA\|UU\)$'
" A folder's left dot: something inside is staged; right dot: something inside is not
let s:INDEXED = '^\%([MARC][ MD]\|D[ RC]\)$'
let s:STAINED = '^\%([ MARC][MD]\|[ D][RC]\|DD\|AU\|UD\|UA\|DU\|AA\|UU\|??\)$'

function! fern_git_colors#init() abort
  if exists('s:ready')
    return
  endif
  let s:ready = 1
  call fern#hook#add('viewer:highlight', { ... -> fern_git_colors#highlight() })
  call fern#hook#add('viewer:syntax', function('s:on_syntax'))
  call fern#hook#add('viewer:redraw', function('s:on_redraw'))
endfunction

" Redraw the trees on screen: a redraw brings their badges up to date
function! fern_git_colors#redraw() abort
  for bufnr in tabpagebuflist()
    if getbufvar(bufnr, '&filetype') ==# 'fern'
      call fern#helper#new(bufnr).async.redraw()
    endif
  endfor
endfunction

function! fern_git_colors#highlight() abort
  highlight default FernGitColorsModified  guifg=#E2C08D ctermfg=180
  highlight default FernGitColorsAdded     guifg=#81B88B ctermfg=108
  highlight default FernGitColorsUntracked guifg=#73C991 ctermfg=78
  highlight default FernGitColorsRenamed   guifg=#73C991 ctermfg=78
  highlight default FernGitColorsDeleted   guifg=#C74E39 ctermfg=167
  highlight default FernGitColorsConflict  guifg=#E4676B ctermfg=167
  highlight default FernGitColorsIgnored   guifg=#8C8C8C ctermfg=245
  highlight default link FernGitColorsBracket Comment
  " Folder names in the same colors, bold
  for name in values(s:GROUPS)
    let id = synIDtrans(hlID('FernGitColors' . name))
    let colors = map([['guifg', synIDattr(id, 'fg#', 'gui')], ['ctermfg', synIDattr(id, 'fg', 'cterm')]], {_, c -> empty(c[1]) ? '' : c[0] . '=' . c[1]})
    execute 'highlight default FernGitColors' . name . 'Folder gui=bold cterm=bold' join(colors)
  endfor
  for name in values(s:GROUPS)
    for part in ['Name', 'Letter', 'Dot']
      execute printf('highlight default link FernGitColors%s%s FernGitColors%s', name, part, name)
    endfor
  endfor
endfunction

function! s:on_syntax(...) abort
  syntax match FernGitColorsBracket /.*/ contained containedin=FernBadge
  syntax match FernGitColorsMark /\%x02./ contained containedin=FernGitColorsBracket conceal
  syntax match FernGitColorsStatus /\[\zs..\ze\]/ contained containedin=FernGitColorsBracket
  " Each letter of a badge in the color of what it says; a conflict pair over its letters
  syntax match FernGitColorsModifiedLetter  /[MT]/ contained containedin=FernGitColorsStatus
  syntax match FernGitColorsAddedLetter     /[AC]/ contained containedin=FernGitColorsStatus
  syntax match FernGitColorsDeletedLetter   /D/    contained containedin=FernGitColorsStatus
  syntax match FernGitColorsRenamedLetter   /R/    contained containedin=FernGitColorsStatus
  syntax match FernGitColorsUntrackedLetter /??/   contained containedin=FernGitColorsStatus
  syntax match FernGitColorsIgnoredLetter   /!!/   contained containedin=FernGitColorsStatus
  syntax match FernGitColorsConflictLetter  /DD\|AU\|UD\|UA\|DU\|AA\|UU/ contained containedin=FernGitColorsStatus
  " The name and a folder's dots in the color given by the hidden mark at the end of the line
  for [code, name] in items(s:GROUPS)
    execute printf('syntax match FernGitColors%sName /.*\ze\%%x1f.*\%%x02%s$/ contained containedin=FernLeafText', name, code)
    execute printf('syntax match FernGitColors%sFolder /.*\ze\%%x1f.*\%%x02%s$/ contained containedin=FernBranchText', name, code)
    execute printf('syntax match FernGitColors%sDot /%s\ze.*\%%x02%s$/ contained containedin=FernGitColorsStatus', name, s:DOT, code)
  endfor
endfunction

function! s:on_redraw(helper) abort
  let bufnr = a:helper.bufnr
  if a:helper.fern.scheme !=# 'file' || getbufvar(bufnr, 'fern_git_colors_redrawing', 0)
    return
  endif
  " Only the latest request is applied: an older answer may come after a newer one
  let generation = getbufvar(bufnr, 'fern_git_colors_generation', 0) + 1
  call setbufvar(bufnr, 'fern_git_colors_generation', generation)
  let root = a:helper.fern.root._path
  call s:toplevel(root)
        \.then({ top -> s:status(root).then({ lines -> s:changes(top, lines) }) })
        \.then({ changes -> s:apply(a:helper, changes, generation) })
        \.catch({ e -> s:on_error(e) })
endfunction

let s:toplevels = {}

function! s:toplevel(root) abort
  if !has_key(s:toplevels, a:root)
    let s:toplevels[a:root] = s:git(a:root, ['rev-parse', '--show-toplevel'])
          \.then({ lines -> fern#internal#filepath#to_slash(lines[0]) })
  endif
  return s:toplevels[a:root]
endfunction

" Untracked and ignored folders come as one line each, not file by file
function! s:status(root) abort
  return s:git(a:root, ['status', '--porcelain=v1', '-z', '--ignored=traditional', '--untracked-files=normal', '--', '.'])
endfunction

function! s:git(root, args) abort
  return s:Process.start(['git', '-C', a:root] + a:args, {'reject_on_failure': v:true})
        \.then({ result -> result.stdout })
endfunction

" `git status -z` entries, paths relative to the top of the repository
function! s:changes(top, lines) abort
  let changes = {'top': a:top, 'files': {}, 'dirs': {}, 'untracked': [], 'ignored': []}
  let i = 0
  while i < len(a:lines)
    let line = a:lines[i]
    let i += 1
    if len(line) < 4
      continue
    endif
    let xy = line[:1]
    let path = line[3:]
    if xy =~# '[RC]'
      " the path it was renamed or copied from
      let i += 1
    endif
    let folder = path[-1:] ==# '/'
    let path = folder ? path[:-2] : path
    let changes.files[path] = xy
    if xy ==# '!!'
      if folder
        call add(changes.ignored, path . '/')
      endif
      continue
    endif
    if folder
      call add(changes.untracked, path . '/')
    endif
    let code = s:code(xy)
    let dir = s:parent(path)
    while dir !=# ''
      let entry = get(changes.dirs, dir, {'indexed': 0, 'stained': 0, 'code': ''})
      let entry.indexed = entry.indexed || xy =~# s:INDEXED
      let entry.stained = entry.stained || xy =~# s:STAINED
      if s:PRIORITY[code] > get(s:PRIORITY, entry.code, 0)
        let entry.code = code
      endif
      let changes.dirs[dir] = entry
      let dir = s:parent(dir)
    endwhile
  endwhile
  return changes
endfunction

function! s:parent(path) abort
  let i = strridx(a:path, '/')
  return i < 0 ? '' : a:path[: i - 1]
endfunction

" The kind of change, as in VS Code: a change in the work tree over a staged one
function! s:code(xy) abort
  if a:xy =~# s:CONFLICT
    return '!'
  elseif a:xy ==# '??'
    return 'U'
  elseif a:xy ==# '!!'
    return 'I'
  endif
  let letter = a:xy[1] !=# ' ' ? a:xy[1] : a:xy[0]
  return get({'T': 'M', 'C': 'A'}, letter, letter)
endfunction

function! s:apply(helper, changes, generation) abort
  let bufnr = a:helper.bufnr
  if getbufvar(bufnr, 'fern_git_colors_generation', 0) != a:generation
    return
  endif
  let root = a:helper.fern.root._path
  let changed = 0
  for node in a:helper.fern.visible_nodes
    let badge = node._path ==# root ? '' : s:badge(a:changes, node)
    if get(node, 'badge', '') !=# badge
      let node.badge = badge
      let changed = 1
    endif
  endfor
  if changed
    call setbufvar(bufnr, 'fern_git_colors_redrawing', 1)
    return a:helper.async.redraw()
          \.finally({ -> setbufvar(bufnr, 'fern_git_colors_redrawing', 0) })
  endif
endfunction

function! s:badge(changes, node) abort
  let path = fern#internal#filepath#to_slash(a:node._path)
  if stridx(path, a:changes.top . '/') != 0
    return ''
  endif
  let path = path[len(a:changes.top) + 1 :]
  let folder = a:node.status isnot# 0
  let xy = get(a:changes.files, path, s:inherited(a:changes, path))
  if xy ==# '??' && folder
    " a new folder shows a dot, as a folder with new files does
    return printf(' [ %s]%sU', s:DOT, s:MARK)
  elseif xy !=# ''
    return printf(' [%s]%s%s', xy, s:MARK, s:code(xy))
  endif
  let dir = get(a:changes.dirs, path, {})
  if empty(dir)
    return ''
  endif
  return printf(' [%s%s]%s%s', dir.indexed ? s:DOT : ' ', dir.stained ? s:DOT : ' ', s:MARK, dir.code)
endfunction

" Inside an untracked or ignored folder, git names only the folder
function! s:inherited(changes, path) abort
  for dir in a:changes.ignored
    if stridx(a:path . '/', dir) == 0
      return '!!'
    endif
  endfor
  for dir in a:changes.untracked
    if stridx(a:path . '/', dir) == 0
      return '??'
    endif
  endfor
  return ''
endfunction

function! s:on_error(error) abort
  let message = type(a:error) == v:t_dict ? join(get(a:error, 'stderr', []), "\n") : string(a:error)
  if message !~# 'not a git repository'
    call fern#logger#error(message)
  endif
endfunction
