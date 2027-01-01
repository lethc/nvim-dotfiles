# My neovim dotfiles

My personal Neovim configuration in Lua: about 95 plugins managed by [lazy.nvim](https://github.com/folke/lazy.nvim), native LSP, completion with [blink.cmp](https://github.com/saghen/blink.cmp), search with Telescope, debugging with nvim-dap and Git views with Diffview.

![Lua file with folds, breadcrumbs and the status line](assets/editor.png)

| Completion | Live grep |
|---|---|
| ![blink.cmp menu listing Neovim API functions](assets/completion.png) | ![Telescope live grep with preview](assets/search.png) |

![Diffview comparing two versions of a file side by side](assets/diff.png)

## Requirements

- **Neovim 0.13 or newer.** The multiple cursors use a feature built into that version.
- `git`, `curl`, `unzip` and a C compiler
- [`tree-sitter`](https://github.com/tree-sitter/tree-sitter) CLI, to build the syntax parsers
- [`ripgrep`](https://github.com/BurntSushi/ripgrep), for the text search
- Node.js with `npm` and `yarn`, for several language servers and the Markdown and HTML previews
- Python 3, for the Python tools
- A [Nerd Font](https://www.nerdfonts.com/) in the terminal, for the icons
- `wl-clipboard` on Wayland or `xclip` on X11, to share the system clipboard

Optional, each one for its own shortcut: [`lazygit`](https://github.com/jesseduffield/lazygit), [`gitui`](https://github.com/gitui-org/gitui), [`yazi`](https://github.com/sxyazi/yazi) and `ncdu`. Java and Rust also need `jdtls` and `rust-analyzer`, which Mason does not install here.

## Installation

Back up your current configuration first, if you have one:

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

```bash
git clone https://github.com/lethc/nvim-dotfiles.git ~/.config/nvim
nvim
```

The first start takes a while: lazy.nvim downloads the plugins, and [Mason](https://github.com/mason-org/mason.nvim) installs more than 20 language servers, formatters and debuggers. Follow them with `:Lazy` and `:Mason`, and restart Neovim when they finish.

## Key bindings

The leader key is <kbd>Space</kbd>. Press it and wait: which-key lists everything that can follow. These are the ones I use the most.

### Find and move

| Keys | Action |
|---|---|
| `<leader>sf` | Find files |
| `<leader>sF` | Find text in the project |
| `<leader>sr` | Recent files |
| `<leader>b` | Open buffers |
| `H` / `L` | Previous / next buffer |
| `Tab` | Switch to the last buffer |
| `Q` | Close the buffer |
| `s` / `S` | Jump forward / backward with Flash |
| `<leader><leader>e` | File manager (Yazi) at the current file |

### Code

| Keys | Action |
|---|---|
| `K` | Documentation of the symbol |
| `gD` | Go to the definition |
| `grr` | References |
| `<leader>lpd` | Peek the definition in a floating window |
| `<leader>la` | Code actions |
| `<leader>lr` | Rename |
| `<leader>lf` | Format |
| `<leader>lj` / `<leader>lk` | Next / previous diagnostic |
| `<leader>rc` | Run the file |
| `<leader>ddb` / `<leader>ddc` | Breakpoint / start or continue debugging |

### Edit

| Keys | Action |
|---|---|
| `jj` | Leave insert mode |
| `Ctrl+n` | Add a cursor and jump to the next match |
| `<leader>a` | Put a cursor on every match |
| `<leader>j` / `<leader>k` | Add a cursor below / above |
| `<leader><leader>cw` | Replace the word under the cursor in the file |
| `zR` / `zM` | Open / close all folds |

### Git

| Keys | Action |
|---|---|
| `<leader>gg` | Lazygit |
| `<leader>fv` / `<leader>fc` | Open / close Diffview |
| `<leader>fj` | History of the current file |
| `<leader>gj` / `<leader>gk` | Next / previous change |
| `<leader>gs` / `<leader>gr` | Stage / reset the change |
| `<leader>gl` | Blame the line |

### Other

| Keys | Action |
|---|---|
| `<leader>T` | Terminal |
| `:Themery` | Choose a theme |
| `<leader>th` | Follow the colors of the desktop again (see [Canon.nvim](https://github.com/lethc/Canon.nvim)) |
| `<leader>pm` | Preview Markdown in the browser |
| `<leader>q` / `<leader>Q` | Quit / quit all **without saving** |

## Before you use it

Some parts point to my own files. Change them or remove them:

- `lua/plugins/tools/obsidian.lua` expects an Obsidian vault in `~/Home`.
- `<leader>ak`, `<leader><leader>a`, `<leader><leader>s` and `<leader><leader>m` call scripts of mine for Anki and macros that are not in this repository.

## Structure

| Path | Contents |
|---|---|
| `init.lua` | Starts lazy.nvim and loads the plugin folders |
| `lua/core/` | Options and autocommands |
| `lua/config/` | Key bindings, icons and highlights |
| `lua/plugins/` | Plugins by topic: `ui`, `editor`, `lsp`, `tools`, `git` and `debug` |
| `lazy-lock.json` | Exact version of each plugin |
| `tests/` | Test of the indent guides |
