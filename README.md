# nvim-custom

My from-scratch Neovim config, built so that I understand every line and
only install what I actually need. Managed with [GNU Stow](https://www.gnu.org/software/stow/)
and kept in a separate repo from my main dotfiles.

Run it with `NVIM_APPNAME=nvim-custom nvim` (alias: `nvc`). This keeps it
fully separate from any other Neovim config on the same machine
(`~/.config/nvim-custom`, `~/.local/share/nvim-custom`, and so on).

## Requirements

- Arch Linux or CachyOS (any pacman-based distro should work)
- Neovim 0.11 or newer (built-in `vim.lsp.config` / `vim.lsp.enable`)
- A Nerd Font set in the terminal (icons in the statusline)
- A terminal with truecolor support (needed by the colorschemes and the
  cursor smear), for example kitty
- Wayland clipboard support (`wl-clipboard`)

Check the version with `nvim --version`.

## Layout

```
nvim-custom/.config/nvim-custom/
├── init.lua              only require calls, in load order
├── lazy-lock.json        pinned plugin versions (committed on purpose)
├── lua/
│   ├── config/
│   │   ├── options.lua   leader keys and vim.opt settings
│   │   ├── keymaps.lua   general keymaps
│   │   ├── autocmds.lua  yank highlight and format on save
│   │   ├── lazy.lua      lazy.nvim bootstrap and setup
│   │   └── lsp.lua       enables language servers
│   └── plugins/          one file per concern, loaded by lazy.nvim
├── lsp/                  optional per-server overrides (empty for now)
└── after/ftplugin/       per-filetype settings (placeholders for now)
```

Load order (`init.lua`): `options`, `keymaps`, `autocmds`, `lazy`, `lsp`.
The leader key is set in `options.lua`, which must run before lazy.nvim.

## Features

- Indentation: 4 spaces everywhere.
- Yank highlight: copied text flashes briefly.
- Format on save: any buffer with an LSP server that can format is
  formatted when saved. Use `:noautocmd w` to save once without formatting,
  or `<leader>lf` to format by hand.
- Cursor smear animation when the cursor jumps.
- Statusline with mode, git branch and changes, file name, LSP server,
  diagnostics, encoding, file type and position.
- Colorschemes: kanagawa and edge. The default scheme, kanagawa variant and
  edge style are three variables at the top of `lua/plugins/colorscheme.lua`.

## Plugins

Every plugin needs a reason. If I can't write one, it gets removed.

| Plugin | Why |
|---|---|
| lazy.nvim | Plugin manager with lazy loading and a lockfile |
| kanagawa.nvim | Colorscheme (wave, dragon, lotus variants) |
| edge | Colorscheme (default, aura, neon styles) |
| telescope.nvim | Fuzzy finder for files and text |
| telescope-fzf-native.nvim | Faster sorting for Telescope (needs `make`) |
| nvim-treesitter | Syntax highlighting and indentation |
| nvim-lspconfig | Ready-made language server definitions |
| blink.cmp | Completion (LSP, path, snippets, buffer) |
| friendly-snippets | Snippet collection for blink.cmp |
| nvim-autopairs | Closes brackets and quotes |
| indent-blankline.nvim | Indent guides and current scope |
| smear-cursor.nvim | Animated cursor smear |
| lualine.nvim | Statusline |
| nvim-web-devicons | File icons for the statusline |
| gitsigns.nvim | Git change marks in the sign column and counts for the statusline |

## Language servers

Servers are installed with pacman and enabled in `lua/config/lsp.lua`.
Definitions come from nvim-lspconfig. Files in `lsp/` only override settings.

| Server | Languages | Formats on save |
|---|---|---|
| lua_ls | Lua | yes |
| pyright | Python (types and completion) | no |
| ruff | Python (linting and formatting) | yes |
| clangd | C | yes (via clang-format) |

To add one: install it with pacman (or the AUR if it isn't in the repos),
then add its name to `vim.lsp.enable { ... }`.

C formatting follows `clang-format`, not the Neovim indent settings. Put a
`~/.clang-format` in the home folder to set the style for every project
without its own:

```yaml
BasedOnStyle: LLVM
IndentWidth: 4
```

For multi-file C projects clangd needs a `compile_commands.json`
(`bear -- make`, or `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON` with CMake).

## System packages

```bash
sudo pacman -S --needed neovim git stow base-devel ripgrep fd tree-sitter-cli \
  wl-clipboard lua-language-server pyright ruff clang ttf-jetbrains-mono-nerd
```

- `base-devel` provides `make` and `gcc` for fzf-native and Treesitter parsers.
- `ripgrep` and `fd` are used by Telescope.
- `clang` provides both `clangd` and `clang-format`.
- Any Nerd Font works. Set it in the terminal config.

## Install

```bash
git clone <repo-url> ~/nvim-custom-dotfiles
mkdir -p ~/.config
cd ~/nvim-custom-dotfiles
stow -nv nvim-custom    # dry run, shows what would be linked
stow nvim-custom
```

Add this alias to `~/.zshrc`:

```bash
alias nvc='NVIM_APPNAME=nvim-custom nvim'
```

Then start it with `nvc`. Plugins install automatically on first launch.
If `~/.config/nvim-custom` already exists as a real folder, move it away
first, otherwise stow reports `existing target is not owned by stow`.

## Keymaps

Leader is `Space`, local leader is `,`. Run `:Telescope keymaps` (or
`<leader>fk`) to see everything. The main ones:

| Keys | Action |
|---|---|
| `jk` | Escape in insert mode |
| `<leader>w` / `q` / `Q` | Save / quit / force quit |
| `<leader>c` / `C` | Close buffer / force close |
| `\` and `\|` | Horizontal and vertical split |
| `Ctrl+h/j/k/l` | Move between windows |
| `<leader>e` | File explorer (`:Ex`) |
| `<leader>/` | Toggle comment |
| `<leader>ff` / `fw` / `fb` | Find files / live grep / buffers |
| `<leader>fo` / `ft` / `fa` | Recent files / colorschemes / config files |
| `gd` | Go to definition |
| `<leader>la` / `lr` / `lf` / `ld` | Code action / rename / format / line diagnostics |

## Check that everything works

Inside `nvc`:

```
:Lazy                      plugin manager, shows what is installed
:checkhealth vim.lsp       enabled and attached language servers
:checkhealth nvim-treesitter
:Lazy load telescope.nvim  then :checkhealth telescope
```

Telescope is lazy-loaded, so its health check only works after it has been
loaded or used.

## Updating

- Plugins: `:Lazy update`, then commit the changed `lazy-lock.json`.
- Language servers: `sudo pacman -Syu`.

## Stow cheat sheet

Run from the repo root:

- `stow -nv nvim-custom` dry run
- `stow -D nvim-custom` remove the links
- `stow -R nvim-custom` relink

## Not set up yet

- LaTeX (vimtex and texlab). `lua/plugins/latex.lua` and
  `after/ftplugin/tex.lua` are empty placeholders.
- Spellcheck for tex and markdown (`after/ftplugin/`). `spelllang` is
  already set to English and Swedish in `options.lua`.
