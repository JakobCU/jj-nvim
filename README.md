# jj-nvim

Personal Neovim configuration built on [Lazy.nvim](https://github.com/folke/lazy.nvim) with [Catppuccin](https://github.com/catppuccin/nvim) theme (light mode).

## Install

### Prerequisites

- [Neovim](https://neovim.io/) >= 0.9
- [Git](https://git-scm.com/)
- A [Nerd Font](https://www.nerdfonts.com/) (for icons)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (for Telescope live grep)

### Windows

```powershell
git clone https://github.com/JakobCU/jj-nvim "$env:LOCALAPPDATA\nvim"
```

### Linux / macOS

```bash
git clone https://github.com/JakobCU/jj-nvim ~/.config/nvim
```

### Then

Open Neovim — Lazy.nvim will auto-install all plugins on first launch. LSP servers auto-install via Mason when you open a supported file.

## Setup

**Leader key:** `Space`

### General Options

| Option | Value |
|---|---|
| Tab width | 2 spaces |
| Line numbers | Relative |
| Clipboard | System (`unnamedplus`) |
| Background | Light |
| Undo | Persistent (`undofile`) |
| Swap files | Disabled |
| Scroll offset | 8 lines |

### Plugins

| Plugin | Purpose |
|---|---|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [catppuccin](https://github.com/catppuccin/nvim) | Color scheme |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP configuration |
| [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP/formatter installer |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Autocompletion |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippets |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | File tree sidebar |
| [oil.nvim](https://github.com/stevearc/oil.nvim) | File manager |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Status line |
| [alpha-nvim](https://github.com/goolord/alpha-nvim) | Dashboard |
| [fugitive](https://github.com/tpope/vim-fugitive) | Git commands |
| [gitsigns.nvim](https://github.com/lewis6584/gitsigns.nvim) | Git signs in gutter |
| [Comment.nvim](https://github.com/numToStr/Comment.nvim) | Toggle comments |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto-close brackets |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [none-ls.nvim](https://github.com/nvimtools/none-ls.nvim) | Formatters & linters |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) | Markdown rendering |
| [swagger-preview](https://github.com/vinnymeller/swagger-preview.nvim) | Swagger preview |
| [cheatsheet.nvim](https://github.com/doctorfree/cheatsheet.nvim) | Cheatsheet popup |

### Language Support

| Language | LSP Server | Formatter | Linter |
|---|---|---|---|
| TypeScript/JS | ts_ls | prettier | eslint_d |
| Python | pyright | black, isort | - |
| Ruby | solargraph | rubocop | rubocop |
| Lua | lua_ls | stylua | - |
| HTML | html | prettier | - |

## Cheatsheet

### Saving and Quitting

| Key | Action |
|---|---|
| `:w` | Save |
| `:q` | Quit |
| `:wq` / `ZZ` | Save and quit |
| `:q!` | Quit without saving |

### Movement

| Key | Action |
|---|---|
| `h/j/k/l` | Left / Down / Up / Right |
| `w` / `b` | Next / Previous word |
| `gg` / `G` | Top / Bottom of file |
| `Ctrl+d` / `Ctrl+u` | Half page down / up |
| `0` / `$` | Start / End of line |
| `%` | Jump to matching bracket |

### Editing

| Key | Action |
|---|---|
| `u` / `Ctrl+r` | Undo / Redo |
| `.` | Repeat last change |
| `ciw` | Change inner word |
| `ci"` | Change inside quotes |
| `di{` | Delete inside braces |
| `yy` / `dd` / `p` | Copy line / Cut line / Paste |
| `gcc` | Toggle comment |
| `gc` (visual) | Toggle comment on selection |

### Window Navigation

| Key | Action |
|---|---|
| `Ctrl+h/j/k/l` | Move between splits |
| `Space h` | Clear search highlight |

### Telescope (Fuzzy Finder)

| Key | Action |
|---|---|
| `Ctrl+p` | Find files |
| `Space fg` | Live grep |
| `Space Space` | Recent files |

### File Explorers

| Key | Action |
|---|---|
| `Ctrl+n` | Toggle Neo-tree sidebar |
| `Space bf` | Show buffers (float) |
| `-` | Toggle Oil float |

### LSP (Code Intelligence)

| Key | Action |
|---|---|
| `K` | Hover documentation |
| `Ctrl+k` (insert) | Show function signature / parameters |
| `Space gd` | Go to definition |
| `Space gr` | Find references |
| `Space ca` | Code actions |
| `Space gf` | Format file |

### Autocompletion

| Key | Action |
|---|---|
| `Ctrl+Space` | Trigger completion menu |
| `Enter` | Accept completion |
| `Ctrl+e` | Dismiss completion |
| `Ctrl+b` / `Ctrl+f` | Scroll docs up / down |

### Git

| Key | Action |
|---|---|
| `Space gp` | Preview hunk diff |
| `Space gt` | Toggle inline blame |
| `:G` | Open git status |
| `:G blame` | Git blame |
| `:G push` | Git push |

### Which-Key

Press `Space` and wait ~300ms to see all available leader keybindings.
