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
│   │   ├── autocmds.lua  general autocommands
│   │   ├── lazy.lua      lazy.nvim bootstrap and setup
│   │   └── lsp.lua       enables language servers, diagnostics
│   └── plugins/          one file per concern, loaded by lazy.nvim
├── lsp/                  optional per-server overrides
└── after/ftplugin/       per-filetype settings (tex, markdown)
```

Load order (`init.lua`): `options`, `keymaps`, `autocmds`, `lazy`, `lsp`.
The leader key is set in `options.lua`, which must run before lazy.nvim.

## Plugins

Every plugin needs a reason. If I can't write one, it gets removed.

| Plugin | Why |
|---|---|
| lazy.nvim | Plugin manager with lazy loading and a lockfile |
| cyberdream.nvim | Colorscheme (matches the kitty theme) |
| telescope.nvim | Fuzzy finder for files and text |
| telescope-fzf-native.nvim | Faster sorting for Telescope (needs `make`) |
| nvim-treesitter | Syntax highlighting and indentation |
| nvim-lspconfig | Ready-made language server definitions |
| vimtex | LaTeX compiling and viewing (zathura) |
| *(completion plugin)* | *Add once chosen* |

## Language servers

Servers are installed with pacman and enabled in `lua/config/lsp.lua`.
Definitions come from nvim-lspconfig. Files in `lsp/` only override settings.

| Server | Languages |
|---|---|
| lua_ls | Lua |
| texlab | LaTeX |

To add one: install it with pacman (or the AUR if it isn't in the repos),
then add its name to `vim.lsp.enable { ... }`.

## System packages

```bash
sudo pacman -S --needed neovim git stow base-devel ripgrep fd tree-sitter-cli \
  wl-clipboard lua-language-server texlab zathura zathura-pdf-mupdf
```

- `base-devel` provides `make` and `gcc` for fzf-native and Treesitter parsers.
- `ripgrep` and `fd` are used by Telescope.
- TeX Live is installed separately (see the Arch Wiki "TeX Live" page);
  `latexmk` is required by vimtex.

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

## Spellcheck

Spelling is enabled for `tex` and `markdown` in `after/ftplugin/`
(languages: English and Swedish). On first use nvim offers to download the
dictionaries. Useful keys: `z=` (suggestions), `zg` (add word), `]s` / `[s`
(next / previous error).

## Updating

- Plugins: `:Lazy update`, then commit the changed `lazy-lock.json`.
- Language servers: `sudo pacman -Syu`.

## Stow cheat sheet

Run from the repo root:

- `stow -nv nvim-custom` dry run
- `stow -D nvim-custom` remove the links
- `stow -R nvim-custom` relink

## Machine-specific notes

- vimtex output goes to `~/.texfiles`. Create it with `mkdir -p ~/.texfiles`
  if the config does not do it automatically.
