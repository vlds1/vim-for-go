# Vim config for Go

## Installation on macOS

Requires [Homebrew](https://brew.sh) and Go. Copy the whole block into the terminal:

```sh
setopt interactivecomments 2>/dev/null

# Command line tools (git, compiler), if missing
xcode-select -p >/dev/null 2>&1 || xcode-select --install

# Vim and the tools the config uses
brew install vim ripgrep code-minimap

# Go language server
go install golang.org/x/tools/gopls@latest

# Back up an existing ~/.vimrc
[ -f ~/.vimrc ] && mv ~/.vimrc ~/.vimrc.backup

# Download the config
git clone https://github.com/vlds1/vim-for-go.git ~/vim-for-go

# Use it as ~/.vimrc
ln -s ~/vim-for-go/.vimrc ~/.vimrc

# Directory for swap files
mkdir -p ~/.vim/swap

# Plugin manager vim-plug, pinned version
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/4c4e56b5f7384369927a075804b6a17de7644edd/plug.vim

# Install the plugins
vim -es -u ~/.vimrc -i NONE -c 'PlugInstall --sync' -c 'qa'
```

The first line lets zsh accept the comments when the block is pasted.

Requirements:
- Vim 9.1+; `which vim` must print `/opt/homebrew/bin/vim`, not `/usr/bin/vim`;
- gopls in `~/go/bin/gopls`; if your `GOPATH` is different, change `path: '$HOME/go/bin/gopls'` in `.vimrc`;
- a terminal with true color support (iTerm2, kitty, WezTerm, Ghostty, Alacritty).

Check: open a `.go` file in a module with `go.mod`; errors appear at the end of lines, `gd` jumps to the definition.

## Versions and updates

Plugins that don't depend on the Go version are pinned to commits in `.vimrc`, vim-plug to the commit in the `curl` command above. gopls, `yegappan/lsp` and `vimcomplete` are always the latest.

| What | How |
|---|---|
| gopls | `go install golang.org/x/tools/gopls@latest` |
| LSP client and completion | `:PlugUpdate` (pinned plugins stay on their commits) |
| A pinned plugin | change or remove its `'commit'` in `.vimrc`, then `:PlugUpdate` |
| The config | `cd ~/vim-for-go && git pull`, then `:PlugInstall` |

Don't run `:PlugUpgrade`: it moves vim-plug off the pinned version.

## Basics

- Leader is Space, local leader is `\`. `C-x` below means `Ctrl` + `x`.
- Normal mode commands work in the Russian layout. Most `<leader>` bindings have Russian duplicates (`<leader>у` = `<leader>e`), except `<leader>rn`, search and replace, sessions and the minimap.
- Arrow keys in normal mode and the mouse are disabled.
- `y` / `p` use the macOS clipboard.

## Key bindings

### Files and search

| Keys | Action |
|---|---|
| `<leader>e` | open / close the file tree |
| `<leader>]` / `<leader>[` | widen / narrow the file tree |
| `C-p` | find a file |
| `<leader>fg` | live text search in the project |
| `<leader>fb` | open buffers |
| `<leader>fh` | Vim help |

In the finder: `C-j` / `C-k` move, `Enter` opens, `C-v` / `C-x` / `C-t` open in a vertical split / horizontal split / tab, `Esc` closes.

### Buffers and windows

| Keys | Action |
|---|---|
| `<leader>l` / `<leader>h` | next / previous buffer |
| `<leader>1` … `<leader>9` | buffer by its number in the top bar |
| `<leader>x` | close the buffer |
| `<leader>H` / `J` / `K` / `L` | window left / below / above / right |
| `C-w p` | previous window |

Window keys use an uppercase letter. In the terminal press `C-n` first.

### Go (LSP)

| Keys / command | Action |
|---|---|
| `gd` | go to definition, `C-t` goes back |
| `K` | docs and type |
| `<leader>rn` | rename |
| `L` | diagnostic for the line |
| `:LspShowReferences` | references |
| `:LspGotoImpl` | interface implementations |
| `:LspCodeAction` | quick fixes |
| `:LspFormat` / `:LspOrganizeImports` | format / organize imports |
| `:LspDiag next` / `prev` / `show` | next / previous / all diagnostics |
| `:LspOutline` | file outline |
| `:LspServer restart` | restart gopls |

### Completion

The menu opens while typing, the first item is selected.

| Keys | Action |
|---|---|
| `Enter` | accept |
| `Tab` / `Shift-Tab` | next / previous item |
| `C-a` | open the menu |
| `C-e` | close the menu |

Brackets and quotes close automatically, `Enter` between `{}` expands the block. `:` and `/` also show suggestions.

### Editing

| Keys | Action |
|---|---|
| `gcc` / `gc` + motion | comment a line / range |
| `ysiw"` / `cs"'` / `ds"` | add / change / delete surrounding quotes |
| `S)` in visual mode | wrap the selection in `()` |
| `<leader><leader>w` / `b` / `j` / `k` / `s` | jump on screen (EasyMotion) |
| `C-d` / `C-u` | half page down / up, centered |
| `<leader><leader>h` | clear search highlight |

### Multiple cursors

| Keys | Action |
|---|---|
| `C-j` / `C-k` | add a cursor below / above |
| `<leader>d` | select the word, then `n` / `N` add next / previous |
| `<leader>D` | skip to the next occurrence |
| `<leader>a` | all occurrences of the word |
| `<leader>m` (visual) | a cursor on each selected line |
| `<leader>a` (visual) | all occurrences of the selection |
| `<leader>A` (visual) | matches of the last search inside the selection |

With cursors: regular commands apply to all, `Q` removes one, `Tab` toggles cursor / selection mode, `Esc` exits.

### Search and replace in the project

| Keys | Action |
|---|---|
| `<leader>sw` | search the word (or visual selection) in the project |
| `<leader>sp` | search the word in the current file |
| `<leader>S` | show / hide results |
| `:CtrlSF text` | search any text |

In results: `Enter` opens, `p` previews, `C-j` / `C-k` next / previous match, `q` closes. To replace, edit the results (e.g. `:%s/old/new/g`), then `:w` and confirm.

### Git

| Keys / command | Action |
|---|---|
| `<leader>ghp` | preview the hunk under the cursor |
| `<leader>ghu` | revert the hunk |
| `:GitGutterNextHunk` / `:GitGutterPrevHunk` | next / previous hunk |
| `:GitGutterStageHunk` | stage the hunk |
| `:BlamerToggle` | toggle inline blame |
| `<leader>gs` | git status |
| `:Git push` / `pull` / `blame` / `log`, `:Gvdiffsplit` | git commands |

In git status: `-` stage / unstage, `=` inline diff, `X` discard, `cc` commit, `ca` amend, `g?` help, `gq` close.

Merge conflicts: `]x` / `[x` next / previous, `co` ours, `ct` theirs, `cb` both, `cn` none.

### File tree

Opening a file keeps the tree open; `<leader>H` jumps back into it. The width is 48 columns, `<leader>]` / `<leader>[` change it until Vim restarts.

| Key | Action |
|---|---|
| `Enter` / `o` | open file / expand or collapse folder |
| `s` / `S` / `t` | open in vertical split / horizontal split / tab |
| `a` / `A` | new file (ending in `/` makes a folder) / new folder |
| `r` / `c` / `d` | rename or move / copy / delete |
| `y` / `x` / `p` | copy / cut / paste |
| `-` | mark for batch actions |
| `H` | toggle hidden files |
| `.` / `Backspace` | make the folder the root / go up |
| `R` | refresh |
| `q` | close |
| `?` | help |

Git badges (`git status -s` format: left is staged, right is unstaged):

| Badge | Meaning |
|---|---|
| `[??]` | untracked |
| `[!!]` | ignored |
| `[ M]` / `[M ]` / `[MM]` | modified: unstaged / staged / both |
| `[A ]` | added |
| `[ D]` / `[D ]` | deleted: unstaged / staged |
| `[R ]` | renamed |
| `[UU]` | conflict |
| `[ -]` / `[- ]` / `[--]` on a folder | contains unstaged / staged / both changes |

### Terminal

| Keys | Action |
|---|---|
| `C-\` | toggle terminal 1; inside a terminal, hide it |
| `2 C-\`, `3 C-\` … | terminal 2, 3 … |
| `C-n` | normal mode in the terminal, `i` back to typing |
| `C-w .` | send `Ctrl-w` to the shell |
| `:FloatermKill` | kill the terminal |

Quitting Vim closes background terminals.

### Sessions and minimap

| Keys | Action |
|---|---|
| `<leader>ss` / `sl` / `sd` | save / load / delete a session |
| `<leader>mo` / `mc` / `mm` | open / close / toggle the minimap |

## Troubleshooting

| Problem | Fix |
|---|---|
| Vim doesn't start after `brew upgrade` | `brew upgrade vim`, or `brew reinstall vim` |
| No diagnostics, completion or `gd` | check `~/go/bin/gopls`, `go.mod`, `:LspShowAllServers`, `:LspServer restart` |
| Unknown command or color scheme errors | `:PlugInstall`, restart Vim |
| Wrong colors | use a true color terminal or remove `set termguicolors` |
| `Ctrl` + Russian letter doesn't work | use the Latin key (`C-p`, `C-j`, `C-k`, `C-d`, `C-u`, `C-\`) |
| Text search doesn't work | `brew install ripgrep` |
| Minimap doesn't open | `brew install code-minimap` |

## Plugins

[vim-plug](https://github.com/junegunn/vim-plug),
[gruvbox](https://github.com/morhetz/gruvbox),
[yegappan/lsp](https://github.com/yegappan/lsp),
[vimcomplete](https://github.com/girishji/vimcomplete),
[autosuggest.vim](https://github.com/girishji/autosuggest.vim),
[fzf](https://github.com/junegunn/fzf) + [fzf.vim](https://github.com/junegunn/fzf.vim),
[fern.vim](https://github.com/lambdalisue/fern.vim) + [fern-git-status](https://github.com/lambdalisue/fern-git-status.vim) + [fern-hijack](https://github.com/lambdalisue/fern-hijack.vim),
[vim-airline](https://github.com/vim-airline/vim-airline),
[vim-gitgutter](https://github.com/airblade/vim-gitgutter),
[blamer.nvim](https://github.com/APZelos/blamer.nvim),
[conflict-marker.vim](https://github.com/rhysd/conflict-marker.vim),
[vim-fugitive](https://github.com/tpope/vim-fugitive),
[vim-surround](https://github.com/tpope/vim-surround),
[vim-repeat](https://github.com/tpope/vim-repeat),
[auto-pairs](https://github.com/LunarWatcher/auto-pairs),
[vim-sleuth](https://github.com/tpope/vim-sleuth),
[vim-easymotion](https://github.com/easymotion/vim-easymotion),
[vim-illuminate](https://github.com/RRethy/vim-illuminate),
[vim-visual-multi](https://github.com/mg979/vim-visual-multi),
[ctrlsf.vim](https://github.com/dyng/ctrlsf.vim),
[vim-floaterm](https://github.com/voldikss/vim-floaterm),
[vim-session](https://github.com/xolox/vim-session) + [vim-misc](https://github.com/xolox/vim-misc),
[minimap.vim](https://github.com/wfxr/minimap.vim).
