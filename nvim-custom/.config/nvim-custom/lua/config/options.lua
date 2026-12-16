-- Leader keys must be set before lazy.nvim loads
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Line numbers and cursor
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8            -- keep 8 lines visible above and below the cursor
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"       -- always show it, so text doesn't shift when diagnostics appear

-- Wrapping
vim.opt.wrap = false
vim.opt.linebreak = true         -- if you turn wrap on, break at words, not mid-word
vim.opt.breakindent = true       -- wrapped lines keep their indentation

-- Indentation (spaces, 4 wide; ftplugin can override per filetype)
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.shiftround = true        -- round indents to a multiple of shiftwidth

-- Searching: case-insensitive unless the pattern has a capital
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = "split"     -- live preview of :s substitutions

-- Windows
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.splitkeep = "screen"     -- don't jump the text around when splitting
vim.opt.laststatus = 3           -- one global statusline

-- Appearance
vim.opt.termguicolors = true     -- needed for kanagawa and edge
vim.opt.showmode = false         -- the mode is shown in the statusline later
vim.opt.pumheight = 12           -- max height of completion menus
vim.opt.list = false              -- show invisible characters
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.fillchars = { eob = " " }  -- hide the ~ on empty lines past the end

-- Folding with Treesitter, everything open by default
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevelstart = 99

-- Behavior
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.confirm = true           -- ask to save instead of failing on :q
vim.opt.undofile = true          -- persistent undo across sessions
vim.opt.swapfile = false
vim.opt.updatetime = 250         -- faster CursorHold and diagnostics
vim.opt.timeoutlen = 400         -- how long to wait for a key sequence
vim.opt.virtualedit = "block"    -- move freely in visual block mode

-- Spell languages (spell itself is turned on per filetype in ftplugin)
vim.opt.spelllang = { "en", "sv" }

-- Built-in file explorer (:Ex)
vim.g.netrw_banner = 0           -- hide the help banner at the top
vim.g.netrw_liststyle = 3        -- tree view
