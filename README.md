# Vim config for Go

A single [`.vimrc`](.vimrc) for plain Vim (not Neovim), built for Go development. It contains only plugins, their settings and key bindings, with no custom code.

What it gives you:
- **Go:** go to definition, docs on hover, rename, errors shown inline (via gopls);
- **writing code:** autocompletion, auto-closing brackets, multiple cursors;
- **files and search:** file tree, fuzzy search for files and text, project-wide search and replace;
- **git:** changes in the sign column, blame next to the line, status and commits, merge conflict resolution;
- **workspace:** built-in terminals, sessions, minimap.

## Contents

- [Installation on macOS](#installation-on-macos)
- [Checking that everything works](#checking-that-everything-works)
- [Versions and updates](#versions-and-updates)
- [Basics](#basics)
- [Key bindings cheat sheet](#key-bindings-cheat-sheet)
- [Common workflows](#common-workflows)
- [Troubleshooting](#troubleshooting)
- [Plugins](#plugins)

## Installation on macOS

### 1. Homebrew and command line tools

If Homebrew is not installed yet, follow the instructions at https://brew.sh. Git is needed to install plugins and for the git features:

```sh
xcode-select --install
```

### 2. Vim

You need Vim **9.1 or newer** with `+terminal`, `+popupwin`, `+textprop`, `+vim9script` and `+clipboard`. The Homebrew build has all of them:

```sh
brew install vim
```

Make sure this is the Vim that runs, not the system `/usr/bin/vim`:

```sh
which vim          # should be /opt/homebrew/bin/vim
vim --version | head -2
vim --version | grep -oE '[+-](terminal|popupwin|textprop|vim9script|clipboard)'
```

All five features must have a `+`. If `which vim` prints `/usr/bin/vim`, put `/opt/homebrew/bin` at the front of `PATH` in `~/.zshrc`.

### 3. Go and gopls

Install Go any way you like: `brew install go`, goenv, or the installer from https://go.dev. Then install the language server:

```sh
go install golang.org/x/tools/gopls@latest
ls ~/go/bin/gopls  # the config looks for gopls exactly here
```

If your `GOPATH` is different (check with `go env GOPATH`), change the path in `.vimrc`, in the line `path: '$HOME/go/bin/gopls'`.

### 4. Command line tools

```sh
brew install ripgrep code-minimap
```

| Tool | Used for |
|---|---|
| `ripgrep` (`rg`) | text search across the project: `<leader>fg`, `<leader>sw` |
| `code-minimap` | minimap: `<leader>mm` |
| `bat` (optional: `brew install bat`) | syntax highlighting in the file search preview |

You don't need to install `fzf` itself: the plugin downloads it into `~/.vim/plugged/fzf/bin` during installation.

### 5. Terminal

Any terminal with true color (24-bit color) support works: iTerm2, kitty, WezTerm, Ghostty. If colors look wrong, see [Troubleshooting](#troubleshooting).

### 6. Config and plugins

If you already have a `~/.vimrc`, back it up first:

```sh
[ -f ~/.vimrc ] && mv ~/.vimrc ~/.vimrc.backup
```

Then:

```sh
git clone git@github.com:vlds1/vim-for-go.git ~/vim-for-go
ln -s ~/vim-for-go/.vimrc ~/.vimrc     # symlink, so updates arrive with git pull

mkdir -p ~/.vim/swap                   # Vim keeps swap files here

# vim-plug at the pinned version (commit 4c4e56b)
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/4c4e56b5f7384369927a075804b6a17de7644edd/plug.vim

vim -es -u ~/.vimrc -i NONE -c 'PlugInstall --sync' -c 'qa'
```

The last command installs all plugins into `~/.vim/plugged` without opening the UI. It takes about a minute. Most plugins are installed at exactly the versions the config was tested with (see [Versions and updates](#versions-and-updates)).

## Checking that everything works

1. Open any `.go` file inside a Go project (a directory with `go.mod`): `vim main.go`.
2. After a couple of seconds, compile errors show up as text at the end of the line, with `E>` next to the line number.
3. Put the cursor on a function name and press `gd`: its definition opens. `Ctrl-t` takes you back.
4. `:LspShowAllServers` should show gopls as running.
5. `:PlugStatus` should show every plugin as OK.
6. `Ctrl-p` should open the file finder.

## Versions and updates

### What is pinned

So that a fresh install behaves exactly like the tested setup, versions are split into two groups.

**Pinned to specific commits**: everything that does not depend on the Go version. If one of these gets old, it does not affect working with code:
- vim-plug (commit `4c4e56b` in the install command above);
- the file tree, search, git plugins, terminal, multiple cursors, sessions, minimap, color scheme, auto-pairs and the rest. The commits are written right in `.vimrc`: `Plug '...', { 'commit': '...' }`;
- fzf 0.75.0: the binary is downloaded to match the pinned `junegunn/fzf` plugin.

**Not pinned, always the latest version**: everything tied to Go that has to keep up with new Go releases:
- gopls (`@latest`);
- `yegappan/lsp` (the LSP client) and `girishji/vimcomplete` (autocompletion). They work together with gopls, and vimcomplete depends directly on `yegappan/lsp`, so they are updated together.

### How to update

| What | How |
|---|---|
| gopls | `go install golang.org/x/tools/gopls@latest` |
| LSP client and autocompletion | `:PlugUpdate` in Vim; pinned plugins stay on their commits |
| A pinned plugin (on purpose) | change or remove its `'commit': '...'` in `.vimrc`, then run `:PlugUpdate` |
| vim-plug | don't use `:PlugUpgrade`, it moves vim-plug off the pinned version; to update, download `plug.vim` from a newer commit with the same `curl` command |
| Remove plugins that are no longer in `.vimrc` | `:PlugClean` |
| Vim | `brew upgrade vim` |
| The config | `cd ~/vim-for-go && git pull`, then `:PlugInstall` |

## Basics

- **Leader is Space.** `<leader>e` means: press Space, then `e`. The local leader is `\`.
- **Russian keyboard layout.** Normal mode commands also work in the Russian layout: `о` moves down like `j`, `Ж` opens the command line like `:`. The main `<leader>` bindings have Russian duplicates, for example `<leader>у` = `<leader>e`. Duplicates exist for the file tree (including `<leader>ъ` / `<leader>х` for its width), search, buffers, window navigation (`<leader>Р` / `<leader>О` / `<leader>Л` / `<leader>Д` = `<leader>H` / `<leader>J` / `<leader>K` / `<leader>L`), git, multiple cursors and clearing search highlight. These work only in the English layout: `<leader>rn`, search and replace (`<leader>sw`, `<leader>sp`, `<leader>S`), sessions (`<leader>ss`, `<leader>sl`, `<leader>sd`) and the minimap (`<leader>mo`, `<leader>mc`, `<leader>mm`).
- **Arrow keys are disabled in normal mode,** use `hjkl`. **The mouse is disabled.**
- **The clipboard is shared with macOS:** `y` copies to the system clipboard, `p` pastes from it.
- **Swap files** are kept in `~/.vim/swap`, not next to your project files.
- **At the bottom** is the status line: mode, git branch, file, position. **At the top** is the list of open buffers with numbers.
- **Help:** `:help <topic>`, or `<leader>fh` to search the help.

In the tables below, `C-x` means `Ctrl` + `x` and `<leader>` is Space.

## Key bindings cheat sheet

### Files and search

| Keys | Action |
|---|---|
| `<leader>e` | open or close the file tree (details in [File tree](#file-tree)) |
| `<leader>]` / `<leader>[` | make the file tree wider / narrower |
| `C-p` | find a file by name |
| `<leader>fg` | live text search across the project: results update as you type |
| `<leader>fb` | list of open buffers |
| `<leader>fh` | search Vim help |

Inside the finder: type to filter; `C-j` / `C-k` move through the list; `Enter` opens; `C-v` opens in a vertical split, `C-x` in a horizontal split, `C-t` in a new tab; `Esc` closes.

### Buffers (the bar at the top)

| Keys | Action |
|---|---|
| `<leader>l` / `<leader>h` | next / previous buffer |
| `<leader>1` … `<leader>9` | go to the buffer with that number in the top bar |
| `<leader>x` | close the current buffer |

### Windows

Move between windows (the file tree, files in splits, the terminal) with `<leader>` and an uppercase `H` / `J` / `K` / `L`. Press Space, then Shift and the letter. The lowercase `<leader>h` / `<leader>l` still switch buffers.

| Keys | Action |
|---|---|
| `<leader>H` | go to the window on the left, e.g. the file tree |
| `<leader>J` | go to the window below, e.g. the terminal |
| `<leader>K` | go to the window above |
| `<leader>L` | go to the window on the right |
| `C-w p` | go back to the previous window |

The terminal spans the full width at the bottom, so `<leader>K` from it goes to the window above the cursor; `C-w p` returns exactly to the window you came from. Inside the terminal, press `C-n` first to leave typing mode.

### Go code (LSP)

These keys work in Go files.

| Keys | Action |
|---|---|
| `gd` | go to definition; `C-t` goes back |
| `K` | docs and type of the symbol under the cursor |
| `<leader>rn` | rename the symbol across the project |
| `L` | show the error or warning for the current line |

Everything else is available as commands:

| Command | Action |
|---|---|
| `:LspShowReferences` | where the symbol is used (a list; `Enter` jumps, `:lclose` closes it) |
| `:LspGotoImpl` | implementations of an interface |
| `:LspCodeAction` | quick fixes from gopls |
| `:LspFormat` | format the file |
| `:LspOrganizeImports` | organize imports |
| `:LspDiag next` / `:LspDiag prev` | next / previous error |
| `:LspDiag show` | all errors in the file as a list |
| `:LspOutline` | file outline: functions and types |
| `:LspServer restart` | restart gopls |

### Autocompletion

The completion menu opens by itself as you type. Suggestions come from gopls, from words in the current file and from file paths. The first item is already selected.

| Keys | Action |
|---|---|
| `Enter` | accept the selected item |
| `Tab` / `Shift-Tab` | next / previous item |
| `C-a` | open the menu manually |
| `C-e` | close the menu and keep what you typed |

These also work automatically:
- after `(` a hint with the function parameters appears;
- brackets and quotes close themselves, and `Enter` between `{}` expands the block;
- the command line (`:`) and search (`/`) show suggestions too: `Tab` / `Shift-Tab` select, `Enter` accepts.

### Editing

| Keys | Action |
|---|---|
| `gcc` | comment or uncomment the line |
| `gc` + motion / `gc` in visual mode | comment a range |
| `ysiw"` | wrap the word in `"` (`ys` + text object + character) |
| `cs"'` | change the surrounding `"` to `'` |
| `ds"` | remove the surrounding `"` |
| `S)` in visual mode | wrap the selection in `()` |
| `.` | repeat the last action, including the commands above |
| `<leader><leader>w` / `b` / `j` / `k` | quick jump: letters appear on screen, press the one you want |
| `<leader><leader>s` + character | jump to that character anywhere on screen |
| `C-d` / `C-u` | half a page down / up, keeping the cursor centered |
| `<leader><leader>h` | clear search highlight |

Indentation is detected automatically from the file. The default is 4 spaces. All occurrences of the word under the cursor are highlighted automatically.

### Multiple cursors

| Keys | Action |
|---|---|
| `C-j` / `C-k` | add a cursor on the line below / above |
| `<leader>d` | select the word under the cursor; then `n` adds the next occurrence, `N` the previous one |
| `<leader>D` | skip the current occurrence and go to the next one |
| `<leader>a` | put cursors on all occurrences of the word under the cursor |
| `<leader>m` in visual mode | a cursor on every selected line |
| `<leader>a` in visual mode | cursors on all occurrences of the selected text |
| `<leader>A` in visual mode | cursors on matches of the last search (`/` or `*`) inside the selection |

Once the cursors are placed, regular commands apply to all of them at once: `i`, `a`, `c`, `x`, `dw` and so on. Also in this mode:
- `Q` removes the cursor at the current position;
- `Tab` switches between cursor mode and selection mode;
- `Esc` leaves multiple-cursor mode.

### Project-wide search and replace

| Keys | Action |
|---|---|
| `<leader>sw` | search the word under the cursor in the whole project; in visual mode, the selected text |
| `<leader>sp` | search the word under the cursor in the current file |
| `<leader>S` | show or hide the results window |
| `:CtrlSF text` | search for any text |

In the results window:
- `Enter` or `o` opens the file at the match, `p` shows a preview;
- `C-j` / `C-k` go to the next / previous match;
- `M` switches between compact and full view, `q` closes the window.

**Replacing across the project:** edit the lines right in the results window, for example with `:%s/old/new/g` or with multiple cursors. Then run `:w` and confirm with `y` or `Enter`: the changes are written to all files.

### Git

| Keys / command | Action |
|---|---|
| signs left of the line numbers | changed lines: `+` added, `~` modified, `_` deleted |
| `<leader>ghp` | preview the change (hunk) under the cursor in a popup; it disappears when you move the cursor |
| `<leader>ghu` | revert the change under the cursor |
| `:GitGutterNextHunk` / `:GitGutterPrevHunk` | next / previous change |
| `:GitGutterStageHunk` | stage just this change |
| gray text at the end of the line | who changed the line and when (blame), appears after a second; `:BlamerToggle` turns it off |
| `<leader>gs` | git status (fugitive) |

Inside git status:
- `-` stages or unstages the file;
- `=` shows the diff inline;
- `X` discards the changes in the file;
- `cc` commits: a window for the message opens, write it and save with `:wq`; `ca` amends;
- `g?` shows all keys, `gq` closes the window.

Useful commands: `:Git push`, `:Git pull`, `:Git blame`, `:Git log`, `:Gvdiffsplit` (file diff in two windows).

**Merge conflicts.** In a file with `<<<<<<<` markers:
- `]x` / `[x` go to the next / previous conflict;
- `co` keeps your version (ours), `ct` keeps theirs;
- `cb` keeps both, `cB` keeps both in reverse order;
- `cn` removes both.

### File tree

`<leader>e` opens the tree on the left and reveals the current file in it; pressing `<leader>e` again closes it (`q` inside the tree closes it too). Opening a file does not close the tree: the file opens in the window next to it. To jump back into the tree from a file, press `<leader>H`. Folders are blue and bold; a closed folder is marked `>`, an open one `v`.

The tree is 48 columns wide. You can change the width from anywhere, the tree or the file window:

| Keys | Action |
|---|---|
| `<leader>]` | make the tree 5 columns wider |
| `<leader>[` | make the tree 5 columns narrower |

The width you set stays until you restart Vim, even if you close and reopen the tree.

Keys inside the tree:

| Key | Action |
|---|---|
| `Enter` / `o` | open the file; for a folder, expand or collapse it |
| `l` / `h` | expand / collapse |
| `s` / `S` | open in a vertical / horizontal split |
| `t` | open in a new tab |
| `w` | choose the window to open in |
| `a` | create a file; a path ending in `/` creates a folder |
| `A` | create a folder |
| `r` | rename or move: type the new path |
| `c` | copy to a new path |
| `d` | delete: asks for confirmation, deletion is permanent |
| `y` / `x` / `p` | copy / cut / paste |
| `-` | mark a file to act on several files at once |
| `H` | show or hide hidden files (shown by default) |
| `R` | refresh |
| `.` | make the folder under the cursor the tree root; `Backspace` goes one level up |
| `P` | preview the file |
| `ga` | menu of all actions |
| `?` | key help |

`vim .` in a project folder opens the tree full screen. Pick a file and it opens in place of the tree.

**Git status in the tree.** A badge in square brackets after a name shows its git status, like `git status -s`. The left character is what is staged (`git add` done), the right one is what changed in the working tree but is not staged yet; a space means no change on that side.

| Badge | Meaning |
|---|---|
| `[??]` | new file that git does not track yet (never added) |
| `[!!]` | ignored by `.gitignore` |
| `[ M]` | modified, not staged |
| `[M ]` | modified and staged |
| `[MM]` | staged, then modified again |
| `[A ]` | new file, staged |
| `[ D]` / `[D ]` | deleted, not staged / staged |
| `[R ]` | renamed, staged |
| `[UU]` | merge conflict: changed on both sides |
| `[ -]` on a folder | the folder contains unstaged changes or new files |
| `[- ]` on a folder | the folder contains staged changes |
| `[--]` on a folder | the folder contains both |

### Terminal

| Keys | Action |
|---|---|
| `C-\` | open or show terminal #1 (at the bottom, 70% of the height) |
| `2 C-\`, `3 C-\`, … | separate terminals #2, #3 and so on |
| `C-\` inside a terminal | hide the terminal; the shell keeps running |
| `C-n` inside a terminal | switch to normal mode to scroll the output, copy, or move to another window with `<leader>K` / `<leader>H`; `i` goes back to typing |
| `C-w .` inside a terminal | send `Ctrl-w` to the shell (Vim itself uses `Ctrl-w` for window commands) |
| `:FloatermKill` | close the current terminal for good |

The terminal has a slightly darker background than the editor, so it doesn't blend with the code. The fzf finder windows are terminals too, so they get the same background.

When you quit Vim (`:q`, `:qa`), background terminals are closed automatically.

### Sessions

| Keys | Action |
|---|---|
| `<leader>ss` | save a session: open files, windows, tabs; type a name and press `Enter`, without a name it is saved as `default` |
| `<leader>sl` | open a session; `Tab` completes names |
| `<leader>sd` | delete a session |

Sessions are stored in `~/.vim/sessions`. They are never saved or opened automatically, only with these commands.

### Minimap

`<leader>mo` opens it, `<leader>mc` closes it, `<leader>mm` toggles it. The minimap shows git changes.

## Common workflows

**Start working on a project**
1. `cd ~/projects/my-service && vim .`
2. Pick a file in the tree or find it by name with `C-p`.

**Find where a function is used**
1. Put the cursor on its name and run `:LspShowReferences`.
2. `Enter` on a line in the list jumps there, `:lclose` closes the list.

**Rename a function or variable everywhere**
1. Cursor on the name, then `<leader>rn`.
2. Type the new name and press `Enter`.

**Replace text across the project**
1. `:CtrlSF old_text`, or `<leader>sw` on a word.
2. In the results window: `:%s/old_text/new_text/g`.
3. `:w`, then `y`.

**Commit and push**
1. `<leader>gs`, then `-` on the files you want.
2. `cc`, write the message, `:wq`.
3. `:Git push`.

**Run the tests**
1. `C-\`, then `go test ./...`.
2. `C-\` hides the terminal. The next `C-\` brings it back with the output.

**Resolve a conflict after a merge or rebase**
1. Open the file and find the conflict with `]x`.
2. Pick a version: `co`, `ct` or `cb`.
3. Save the file and press `-` on it in `<leader>gs`.

## Troubleshooting

| Problem | What to do |
|---|---|
| Vim doesn't start after `brew upgrade` (`dyld: Symbol not found` error) | `brew upgrade vim`; if that doesn't help, `brew reinstall vim` |
| No errors, completion or `gd` in a Go file | check `ls ~/go/bin/gopls`; the file must be inside a module with `go.mod`; `:LspShowAllServers`, `:LspServer restart`; see server errors with `:LspServer debug errors` |
| Errors about unknown commands or color scheme on startup | plugins are not installed: run `:PlugInstall` and restart Vim |
| Colors look wrong | the terminal doesn't support true color: use another terminal or remove the `set termguicolors` line from `.vimrc` |
| `Ctrl` + Russian letter or `Option` + digit don't work | depends on the terminal; every such binding except `Option-3` has a Latin duplicate (`C-p`, `C-j`, `C-k`, `C-d`, `C-u`, `C-\`) |
| `:q` won't quit and complains about unsaved changes | `:wqa` saves everything and quits, `:qa!` quits without saving |
| An `ATTENTION` warning about a swap file when opening a file | the file is already open in another Vim, or a previous Vim crashed; `R` recovers, `E` opens it as is; swap files are in `~/.vim/swap` |
| Text search doesn't work (`<leader>fg`, `<leader>sw`) | `ripgrep` is not installed: `brew install ripgrep` |
| The minimap doesn't open | `code-minimap` is not installed: `brew install code-minimap` |

## Plugins

| Plugin | Purpose |
|---|---|
| [vim-plug](https://github.com/junegunn/vim-plug) | plugin manager |
| [gruvbox](https://github.com/morhetz/gruvbox) | color scheme |
| [yegappan/lsp](https://github.com/yegappan/lsp) | LSP client (gopls) |
| [vimcomplete](https://github.com/girishji/vimcomplete) | autocompletion |
| [autosuggest.vim](https://github.com/girishji/autosuggest.vim) | suggestions in the command line and search |
| [fzf](https://github.com/junegunn/fzf) + [fzf.vim](https://github.com/junegunn/fzf.vim) | finding files, text, buffers |
| [fern.vim](https://github.com/lambdalisue/fern.vim) + [fern-git-status](https://github.com/lambdalisue/fern-git-status.vim) + [fern-hijack](https://github.com/lambdalisue/fern-hijack.vim) | file tree |
| [vim-airline](https://github.com/vim-airline/vim-airline) | status line and buffer bar |
| [vim-gitgutter](https://github.com/airblade/vim-gitgutter) | git changes in the sign column, hunk preview and revert |
| [blamer.nvim](https://github.com/APZelos/blamer.nvim) | blame at the end of the line (works in Vim too) |
| [conflict-marker.vim](https://github.com/rhysd/conflict-marker.vim) | merge conflict resolution |
| [vim-fugitive](https://github.com/tpope/vim-fugitive) | git inside Vim |
| [vim-surround](https://github.com/tpope/vim-surround) + [vim-repeat](https://github.com/tpope/vim-repeat) | editing surroundings, repeating with `.` |
| [auto-pairs](https://github.com/LunarWatcher/auto-pairs) | auto-closing brackets and quotes |
| [vim-sleuth](https://github.com/tpope/vim-sleuth) | automatic indentation detection |
| [vim-easymotion](https://github.com/easymotion/vim-easymotion) | quick jumps on screen |
| [vim-illuminate](https://github.com/RRethy/vim-illuminate) | highlighting the word under the cursor |
| [vim-visual-multi](https://github.com/mg979/vim-visual-multi) | multiple cursors |
| [ctrlsf.vim](https://github.com/dyng/ctrlsf.vim) | project-wide search and replace |
| [vim-floaterm](https://github.com/voldikss/vim-floaterm) | built-in terminals |
| [vim-session](https://github.com/xolox/vim-session) + [vim-misc](https://github.com/xolox/vim-misc) | sessions |
| [minimap.vim](https://github.com/wfxr/minimap.vim) | minimap |
| `comment` (built into Vim 9.1) | commenting with `gc` |
