# Neovim Cheat Sheet

Leader key: **Space**

---

## Vim Modes

Vim is **modal** -- keys do different things depending on the mode.

| Mode | How to enter | What it does |
|---|---|---|
| **Normal** | `Esc` | Navigate, delete, copy, paste, run commands |
| **Insert** | `i`, `a`, `o`, etc. | Type text like a normal editor |
| **Visual** | `v`, `V`, `Ctrl+v` | Select text |
| **Command** | `:` | Run ex commands (save, quit, search-replace) |

**Golden rule:** Do your editing in Normal mode, only enter Insert to type new text.

---

## Entering Insert Mode

| Key | Action |
|---|---|
| `i` | Insert before cursor |
| `a` | Insert after cursor |
| `I` | Insert at start of line |
| `A` | Insert at end of line |
| `o` | New line below and insert |
| `O` | New line above and insert |
| `s` | Delete char and insert |
| `S` | Delete line and insert |
| `C` | Delete to end of line and insert |
| `Esc` | Back to Normal mode |

---

## Saving and Quitting

| Key | Action |
|---|---|
| `:w` | Save |
| `:q` | Quit |
| `:wq` or `ZZ` | Save and quit |
| `:q!` | Quit without saving |
| `:wa` | Save all open buffers |
| `:qa` | Quit all |
| `:qa!` | Force quit all without saving |

---

## Movement

### Basic
| Key | Action |
|---|---|
| `h/j/k/l` | Left / Down / Up / Right |
| `w` | Jump to next word start |
| `W` | Jump to next WORD start (whitespace-delimited) |
| `b` | Jump to previous word start |
| `B` | Jump to previous WORD start |
| `e` | Jump to end of word |
| `E` | Jump to end of WORD |

### Within a Line
| Key | Action |
|---|---|
| `0` | Start of line |
| `^` | First non-blank character |
| `$` | End of line |
| `f{char}` | Jump forward to {char} on this line |
| `F{char}` | Jump backward to {char} on this line |
| `t{char}` | Jump forward to just before {char} |
| `;` | Repeat last f/F/t/T |
| `,` | Repeat last f/F/t/T in reverse |

### Jumping Around the File
| Key | Action |
|---|---|
| `gg` | Top of file |
| `G` | Bottom of file |
| `{number}G` or `:{number}` | Go to line number |
| `{` / `}` | Previous / Next blank line (paragraph) |
| `Ctrl+d` | Half page down |
| `Ctrl+u` | Half page up |
| `Ctrl+f` | Full page down |
| `Ctrl+b` | Full page up |
| `%` | Jump to matching bracket `() {} []` |
| `Ctrl+o` | Jump back to previous location |
| `Ctrl+i` | Jump forward |

### Relative Line Jumps
With relative line numbers enabled, you can see the distance to any line.
Use `{number}j` or `{number}k` to jump that many lines down or up.
Example: `12j` jumps 12 lines down, `5k` jumps 5 lines up.

---

## Selecting Text (Visual Mode)

| Key | Action |
|---|---|
| `v` | Start character-wise selection |
| `V` | Select entire lines |
| `Ctrl+v` | Block (column) selection |
| `gv` | Re-select last visual selection |

**Once in Visual mode, use any movement key to extend the selection:**

| Example | What it selects |
|---|---|
| `v$` | From cursor to end of line |
| `vw` | From cursor to next word |
| `V5j` | Current line + 5 lines down |
| `vit` | Inside an HTML/XML tag |
| `vi"` | Inside double quotes |
| `vi{` | Inside curly braces |
| `vap` | Around paragraph (includes blank lines) |
| `ggVG` | Select entire file |

**Actions on selection:**
| Key | Action |
|---|---|
| `d` | Delete selection |
| `y` | Yank (copy) selection |
| `c` | Change (delete + insert) |
| `>` / `<` | Indent / Unindent |
| `u` / `U` | Lowercase / Uppercase |
| `~` | Toggle case |
| `:` | Run command on selection |

---

## Copy, Cut, and Paste

Vim calls copy "yank" (`y`) and cut "delete" (`d`).
Clipboard is shared with system (your config has `unnamedplus`).

### Yank (Copy)
| Key | Action |
|---|---|
| `yy` | Yank entire line |
| `y{motion}` | Yank from cursor to motion target |
| `yiw` | Yank inner word |
| `yi"` | Yank inside quotes |
| `y$` | Yank to end of line |
| `yap` | Yank around paragraph |
| Visual + `y` | Yank selection |

### Delete / Cut
| Key | Action |
|---|---|
| `dd` | Delete (cut) entire line |
| `D` | Delete to end of line |
| `d{motion}` | Delete from cursor to motion target |
| `diw` | Delete inner word |
| `di"` | Delete inside quotes |
| `di{` | Delete inside braces |
| `dat` | Delete around HTML tag |
| `x` | Delete character under cursor |
| `X` | Delete character before cursor |

**All deletes also copy to clipboard** -- so `dd` is really "cut line".

### Paste
| Key | Action |
|---|---|
| `p` | Paste after cursor / below line |
| `P` | Paste before cursor / above line |

### Common Workflows
| Keys | What it does |
|---|---|
| `yy` then `p` | Duplicate a line |
| `ddp` | Swap current line with next |
| `diw` then `P` | Replace a word with clipboard |
| `ggVGy` | Copy entire file |
| `ggVGd` | Delete entire file |
| `:%y+` | Copy entire file to system clipboard |

---

## The Power of Motions: operator + motion

Vim commands follow the pattern: **operator + motion** (or **operator + text object**).

**Operators:**
| Key | Action |
|---|---|
| `d` | Delete |
| `c` | Change (delete + enter insert) |
| `y` | Yank (copy) |
| `>` / `<` | Indent / Unindent |
| `=` | Auto-indent |
| `gU` / `gu` | Uppercase / Lowercase |

**Text objects (use after operator):**
| Key | Meaning |
|---|---|
| `iw` | Inner word |
| `aw` | A word (includes surrounding space) |
| `i"` / `i'` / `` i` `` | Inside quotes |
| `a"` / `a'` | Around quotes (includes the quotes) |
| `i(` or `ib` | Inside parentheses |
| `i{` or `iB` | Inside curly braces |
| `i[` | Inside square brackets |
| `it` | Inside HTML/XML tag |
| `ip` | Inner paragraph |
| `is` | Inner sentence |

**Examples:**
| Keys | What it does |
|---|---|
| `ciw` | Change inner word (delete word, start typing) |
| `ci"` | Change inside quotes |
| `da{` | Delete around braces (including the braces) |
| `yap` | Yank around paragraph |
| `>ip` | Indent inner paragraph |
| `gUiw` | Uppercase current word |
| `dit` | Delete inside HTML tag |
| `ci(` | Change inside parentheses |

---

## Editing Tricks

| Key | Action |
|---|---|
| `u` | Undo |
| `Ctrl+r` | Redo |
| `.` | Repeat last change |
| `>>` / `<<` | Indent / Unindent line |
| `==` | Auto-indent line |
| `J` | Join line below to current line |
| `~` | Toggle case of character |
| `r{char}` | Replace single character |
| `R` | Enter Replace mode (overwrite) |
| `xp` | Transpose two characters |

### Multi-line Editing (Visual Block)
1. `Ctrl+v` to enter block select
2. Select a column with `j`/`k`
3. `I` to insert at start of block, or `A` to append
4. Type your text, press `Esc` -- applies to all lines

### Search and Replace
| Command | Action |
|---|---|
| `/pattern` | Search forward |
| `?pattern` | Search backward |
| `n` / `N` | Next / Previous match |
| `*` / `#` | Search word under cursor forward / backward |
| `:%s/old/new/g` | Replace all in file |
| `:%s/old/new/gc` | Replace all with confirmation |
| `:s/old/new/g` | Replace all on current line |
| Visual + `:s/old/new/g` | Replace all in selection |

---

## Marks and Jumps

| Key | Action |
|---|---|
| `m{a-z}` | Set a local mark |
| `'{a-z}` | Jump to mark (line) |
| `` `{a-z} `` | Jump to mark (exact position) |
| `''` | Jump back to last jump position |
| `Ctrl+o` | Jump to older position |
| `Ctrl+i` | Jump to newer position |
| `:marks` | List all marks |

---

## Registers (Advanced Clipboard)

| Key | Action |
|---|---|
| `"ay` | Yank into register `a` |
| `"ap` | Paste from register `a` |
| `"+y` | Yank to system clipboard |
| `"+p` | Paste from system clipboard |
| `:reg` | View all registers |

---

## Macros (Record and Replay)

| Key | Action |
|---|---|
| `q{a-z}` | Start recording macro into register |
| `q` | Stop recording |
| `@{a-z}` | Play macro |
| `@@` | Replay last macro |
| `10@a` | Play macro `a` ten times |

Example: `qa` (start recording into a), do some edits, `q` (stop).
Then `@a` replays those edits. `10@a` repeats 10 times.

---

## Buffers, Windows, and Tabs

### Buffers (Open Files)
| Key | Action |
|---|---|
| `:e filename` | Open file |
| `:bn` / `:bp` | Next / Previous buffer |
| `:bd` | Close buffer |
| `:ls` | List open buffers |
| `:b {name}` | Switch to buffer by partial name |

### Windows (Splits)
| Key | Action |
|---|---|
| `:vs` or `Ctrl+w v` | Vertical split |
| `:sp` or `Ctrl+w s` | Horizontal split |
| `Ctrl+w q` | Close split |
| `Ctrl+w o` | Close all other splits |
| `Ctrl+w =` | Equalize split sizes |
| `Ctrl+w _` | Maximize height |
| `Ctrl+w \|` | Maximize width |

### Tabs
| Key | Action |
|---|---|
| `:tabnew` | New tab |
| `gt` / `gT` | Next / Previous tab |
| `:tabclose` | Close tab |

---

## Custom Keybindings

### Window Navigation
| Key | Action |
|---|---|
| `Ctrl+h` | Move to left split |
| `Ctrl+j` | Move to split below |
| `Ctrl+k` | Move to split above |
| `Ctrl+l` | Move to right split |
| `Space h` | Clear search highlight |

---

## Telescope (Fuzzy Finder)
| Key | Action |
|---|---|
| `Ctrl+p` | Find files |
| `Space fg` | Live grep (search in files) |
| `Space Space` | Recent files |

**Inside Telescope:**
| Key | Action |
|---|---|
| `Ctrl+j` / `Ctrl+k` | Move down / up in results |
| `Enter` | Open file |
| `Ctrl+x` | Open in horizontal split |
| `Ctrl+v` | Open in vertical split |
| `Esc` | Close |

---

## File Explorers

### Neo-tree (Sidebar)
| Key | Action |
|---|---|
| `Ctrl+n` | Toggle file tree sidebar |
| `Space bf` | Show open buffers (float) |

**Inside Neo-tree:**
| Key | Action |
|---|---|
| `Enter` | Open file / expand folder |
| `a` | Create new file/folder |
| `d` | Delete |
| `r` | Rename |
| `c` / `m` | Copy / Move |
| `q` | Close |

### Oil (Floating File Manager)
| Key | Action |
|---|---|
| `-` | Toggle Oil float |

**Inside Oil:** Edit filenames like a buffer, save to apply renames/deletes.

---

## LSP (Code Intelligence)
| Key | Action |
|---|---|
| `K` | Hover documentation |
| `Ctrl+k` (insert) | Show function signature / parameters |
| `Space gd` | Go to definition |
| `Space gr` | Find references |
| `Space ca` | Code actions |
| `Space gf` | Format file |

---

## Autocompletion (nvim-cmp)
| Key | Action |
|---|---|
| `Ctrl+Space` | Trigger completion menu |
| `Enter` | Accept selected completion |
| `Ctrl+e` | Dismiss completion |
| `Ctrl+b` | Scroll docs up |
| `Ctrl+f` | Scroll docs down |

Snippets expand automatically on accept. Tab through snippet placeholders.

---

## Git

### Gitsigns
| Key | Action |
|---|---|
| `Space gp` | Preview hunk diff |
| `Space gt` | Toggle inline blame |

### Fugitive
| Command | Action |
|---|---|
| `:G` | Open git status (full UI) |
| `:G blame` | Git blame |
| `:G log` | Git log |
| `:G diff` | Git diff |
| `:G push` | Git push |

**Inside `:G` status:**
| Key | Action |
|---|---|
| `s` | Stage file |
| `u` | Unstage file |
| `=` | Toggle diff |
| `cc` | Commit |
| `dv` | Diff in vertical split |

---

## Commenting (Comment.nvim)
| Key | Action |
|---|---|
| `gcc` | Toggle comment on current line |
| `gc{motion}` | Toggle comment (e.g. `gcap` = comment paragraph) |
| `gc` (visual) | Toggle comment on selection |
| `gbc` | Toggle block comment on current line |
| `gb` (visual) | Toggle block comment on selection |

---

## Which-Key

Press **Space** and wait ~300ms to see all available leader keybindings in a popup.

---

## Installed Language Support

| Language | LSP Server | Formatter | Linter |
|---|---|---|---|
| TypeScript/JS | ts_ls | prettier | eslint_d |
| Python | pyright | black, isort | - |
| Ruby | solargraph | rubocop | rubocop |
| Lua | lua_ls | stylua | - |
| HTML | html | prettier | - |

New language servers auto-install via Mason when you open a supported file.

---

## Plugin Management (Lazy.nvim)

| Command | Action |
|---|---|
| `:Lazy` | Open plugin manager UI |
| `:Lazy sync` | Install/update all plugins |
| `:Lazy clean` | Remove unused plugins |
| `:Lazy health` | Check plugin health |

---

## Treesitter

| Command | Action |
|---|---|
| `:TSUpdate` | Update all parsers |
| `:TSInstall {lang}` | Install parser for a language |

Auto-install is enabled -- parsers install when you open a new filetype.

---

## Mason (LSP/Formatter Installer)

| Command | Action |
|---|---|
| `:Mason` | Open Mason UI |

Browse and install LSP servers, formatters, and linters from the UI.

---

## Config Location

`~/AppData/Local/nvim/`

```
init.lua                    -- Entry point (loads lazy + options)
lua/vim-options.lua         -- General settings and keybindings
lua/plugins/               -- One file per plugin
    alpha.lua              -- Dashboard
    autopairs.lua          -- Auto-close brackets
    catppuccin.lua         -- Color scheme
    comment.lua            -- Toggle comments
    completions.lua        -- Autocompletion
    git-stuff.lua          -- Fugitive + Gitsigns
    lsp-config.lua         -- LSP + Mason
    lualine.lua            -- Status bar
    neo-tree.lua           -- File tree
    none-ls.lua            -- Formatters & linters
    oil.lua                -- File manager
    swagger-preview.lua    -- Swagger preview
    telescope.lua          -- Fuzzy finder
    treesitter.lua         -- Syntax highlighting
    which-key.lua          -- Keybinding hints
    render-markdown.lua    -- Markdown rendering
    cheatsheet.lua         -- This cheat sheet popup
```
