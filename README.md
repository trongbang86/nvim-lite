# nvim config

Single-file Neovim config (`init.lua`). No plugin manager — uses Neovim's native `vim.pack`.

## Install on a brand-new computer

The installers install Neovim and its command-line dependencies, then clone this
repository to `~/.config/nvim`. An existing non-empty config is never overwritten.

**Ubuntu or macOS**

```bash
curl -fsSL https://raw.githubusercontent.com/trongbang86/nvim-lite/master/init.sh | bash
```

macOS requires [Homebrew](https://brew.sh). Ubuntu will ask for `sudo` access.

**Windows PowerShell** (requires [winget](https://aka.ms/winget))

```powershell
irm https://raw.githubusercontent.com/trongbang86/nvim-lite/master/init.ps1 | iex
```

Windows also creates `%LOCALAPPDATA%\nvim` as a junction to the clone because
that is where native Windows Neovim looks for its configuration.

On first launch, Mason auto-installs LSP servers. Check progress with `:Mason`.

## Keymaps

`<leader>` = `Space`

### Navigation

| Key | Action |
|-----|--------|
| `s` + 2 chars | Flash jump to any visible location |
| `S` | Flash treesitter selection |
| `gd` | Go to definition (fzf-lua) |
| `gD` | Go to definition (native LSP) |
| `gr` | References |
| `gi` | Implementations |
| `K` | Hover documentation |
| `<C-o>` / `<C-i>` | Jump back / forward in jump list |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>d` | Show diagnostic float |

### Files & Search

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle file tree |
| `<leader>ef` | Reveal current file in tree |
| `<leader>ff` | Find files |
| `<leader>fF` | Find files (include gitignored) |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>fx` | Diagnostics (document) |
| `<leader>fX` | Diagnostics (workspace) |
| `<leader>ft` | Type definitions |
| `<leader>fs` | Document symbols |
| `<leader>fw` | Workspace symbols |
| `<leader>o` | Toggle outline (aerial) |
| `<leader>mp` | Markdown preview in browser (Mermaid, images, GFM) |
| `<leader>mr` | Toggle markdown conceal (raw / rendered) |
| `<leader>mt` | Generate / update markdown TOC at cursor |

### Windows & Buffers

| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Move between windows / tmux panes |
| `<leader>sv` | Split vertical |
| `<leader>sh` | Split horizontal |
| `<leader>nw` | Cycle to next window |
| `<C-w>` | Close window |
| `<leader>ol` | Close all other windows |
| `<C-Up/Down/Left/Right>` | Resize window |
| `<leader>bn` / `<leader>bp` | Next / previous buffer |

### LSP & Code Actions

| Key | Action |
|-----|--------|
| `<leader>q` | Open diagnostic list (loclist) |
| `<leader>dl` | Show line diagnostics float |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `<leader>oi` | Organise imports + format |
| `<leader>td` | Toggle diagnostics |

### Git

| Key | Action |
|-----|--------|
| `]h` / `[h` | Next / previous hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hp` | Preview diff overlay |
| `<leader>hb` | Git blame (mini.git) |
| `<leader>gb` | Git blame file (Fugitive) |
| `<leader>gd` | Git diff vs HEAD |
| `<leader>gl` | Git log graph |
| `<leader>gs` | Git status fullscreen |

### Editing

| Key | Action |
|-----|--------|
| `jk` | Exit insert mode |
| `<C-s>` | Save |
| `<C-c>` | Copy selection to system clipboard (visual) |
| `<C-x>` | Cut selection to system clipboard (visual) |
| `<leader>a` | Select all |
| `<leader>w` | Toggle line wrap |
| `<leader>ln` | Toggle relative numbers |
| `<leader>c` | Clear search highlights |
| `<leader>pa` | Copy full file path |
| `<leader>x` | Delete without yanking |
| `<leader>p` | Paste without yanking (visual) |
| `<A-j/k>` | Move line / selection up or down |

### Command Line

| Key | Action |
|-----|--------|
| `<C-n>` / `<C-p>` | Next / previous completion item |
| `<C-y>` | Confirm selection (insert without executing) |
| `<C-e>` | Dismiss completion menu |

### Terminal & Misc

| Key | Action |
|-----|--------|
| `<leader>t` | Toggle floating terminal |
| `<C-q>` | Close floating terminal |
| `<Esc>` | Terminal → normal mode |

### Obsidian

| Key | Action |
|-----|--------|
| `<leader>obn` | New note |
| `<leader>obf` | Find note |
| `<leader>obs` | Search notes |
| `<leader>obt` | Today's daily note |
| `<leader>obw` | Switch workspace |
