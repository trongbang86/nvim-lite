vim.opt.termguicolors = true

vim.cmd.colorscheme("habamax")

local function set_transparent() -- set UI component to transparent
	local groups = {
		"Normal",
		"NormalNC",
		"EndOfBuffer",
		"NormalFloat",
		"FloatBorder",
		"SignColumn",
		"StatusLine",
		"StatusLineNC",
		"TabLine",
		"TabLineFill",
		"TabLineSel",
		"ColorColumn",
	}
	for _, g in ipairs(groups) do
		vim.api.nvim_set_hl(0, g, { bg = "none" })
	end
	vim.api.nvim_set_hl(0, "TabLineFill", { bg = "none", fg = "#767676" })
end

set_transparent()

vim.api.nvim_set_hl(0, "Search",    { bg = "#5f4f00", fg = "NONE", bold = true })
vim.api.nvim_set_hl(0, "IncSearch", { bg = "#d78700", fg = "#000000", bold = true })

-- ============================================================================
-- OPTIONS
-- ============================================================================
vim.opt.number = true -- line number
vim.opt.relativenumber = false -- absolute line numbers by default
vim.opt.cursorline = true -- highlight current line
vim.opt.wrap = false -- do not wrap lines by default
vim.opt.scrolloff = 0 -- no forced scroll margin (mouse clicks stay in place)
vim.opt.sidescrolloff = 10 -- keep 10 lines to left/right of cursor

vim.opt.tabstop = 2 -- tabwidth
vim.opt.shiftwidth = 2 -- indent width
vim.opt.softtabstop = 2 -- soft tab stop not tabs on tab/backspace
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.smartindent = true -- smart auto-indent
vim.opt.autoindent = true -- copy indent from current line

vim.opt.ignorecase = true -- case insensitive search
vim.opt.smartcase = true -- case sensitive if uppercase in string
vim.opt.hlsearch = true -- highlight search matches
vim.opt.incsearch = true -- show matches as you type

vim.opt.signcolumn = "yes" -- always show a sign column
vim.opt.colorcolumn = "100" -- show a column at 100 position chars
vim.opt.showmatch = true -- highlights matching brackets
vim.opt.cmdheight = 1 -- single line command line
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion options
vim.opt.showmode = false -- do not show the mode, instead have it in statusline
vim.opt.laststatus = 2 -- per-window statusline (pairs with lualine's globalstatus = false)
vim.opt.pumheight = 10 -- popup menu height
vim.opt.pumblend = 10 -- popup menu transparency
vim.opt.winblend = 0 -- floating window transparency
vim.opt.conceallevel = 2 -- obsidian requirement
vim.opt.concealcursor = "" -- do not hide cursorline in markup
vim.opt.synmaxcol = 300 -- syntax highlighting limit
vim.opt.fillchars = { eob = " " } -- hide "~" on empty lines

local undodir = vim.fn.expand("~/.vim/undodir")
if
	vim.fn.isdirectory(undodir) == 0 -- create undodir if nonexistent
then
	vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false -- do not create a backup file
vim.opt.writebackup = false -- do not write to a backup file
vim.opt.swapfile = false -- do not create a swapfile
vim.opt.undofile = true -- do create an undo file
vim.opt.undodir = undodir -- set the undo directory
vim.opt.updatetime = 300 -- faster completion
vim.opt.timeoutlen = 500 -- timeout duration
vim.opt.ttimeoutlen = 50 -- key code timeout
vim.opt.autoread = true -- auto-reload changes if outside of neovim
vim.opt.autowrite = false -- do not auto-save

vim.opt.hidden = true -- allow hidden buffers
vim.opt.errorbells = false -- no error sounds
vim.opt.backspace = "indent,eol,start" -- better backspace behaviour
vim.opt.autochdir = false -- do not autochange directories
vim.opt.iskeyword:append("-") -- include - in words
vim.opt.path:append("**") -- include subdirs in search
vim.opt.selection = "inclusive" -- include last char in selection
vim.opt.mouse = "a" -- enable mouse support
-- clipboard is NOT set to unnamedplus — y/d stay in Neovim registers
-- use <C-c> / <C-x> in visual mode to explicitly copy/cut to system clipboard
vim.opt.modifiable = true -- allow buffer modifications

vim.opt.guicursor =
	"n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,a:Cursor/lCursor,sm:block" -- cursor shapes, no blinking (reduces tmux flicker)

-- Folding: requires treesitter available at runtime; safe fallback if not
vim.opt.foldmethod = "expr" -- use expression for folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- use treesitter for folding
vim.opt.foldlevel = 99 -- start with all folds open

vim.opt.splitbelow = true -- horizontal splits go below
vim.opt.splitright = true -- vertical splits go right

vim.opt.wildmenu = true -- tab completion
vim.opt.wildmode = "full" -- Tab immediately cycles through full completions one by one
vim.opt.diffopt:append("linematch:60") -- improve diff display
vim.opt.redrawtime = 10000 -- increase neovim redraw tolerance
vim.opt.maxmempattern = 20000 -- increase max memory

-- Add Mason-managed binaries to PATH so LSPs are found automatically
vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.stdpath("data") .. "/mason/bin"

-- ============================================================================
-- KEYMAPS
-- ============================================================================
vim.g.mapleader = " " -- space for leader
vim.g.maplocalleader = " " -- space for localleader

-- better movement in wrapped text
vim.keymap.set("n", "j", function()
	return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap-aware)" })
vim.keymap.set("n", "k", function()
	return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap-aware)" })

vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("v", "jk", "<Esc>", { desc = "Exit visual mode" })
vim.keymap.set("n", "om", "o<Esc>O", { desc = "New line below, cursor in middle" })

vim.keymap.set("n", "<leader>c", ":nohlsearch<CR>", { desc = "Clear search highlights" })
vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<cmd>w<CR>", { desc = "Save" })
vim.keymap.set("v", "<C-c>", '"+y', { desc = "Copy selection to system clipboard" })
vim.keymap.set("v", "<C-x>", '"+d', { desc = "Cut selection to system clipboard" })
vim.keymap.set("n", "<leader>a", "ggVG", { desc = "Select all" })
vim.keymap.set("n", "<leader>w", function() vim.opt.wrap = not vim.opt.wrap:get() end, { desc = "Toggle wrap" })
vim.keymap.set("n", "<leader>ln", function() vim.cmd("windo set " .. (vim.wo.relativenumber and "no" or "") .. "relativenumber") end, { desc = "Toggle relative numbers" })

vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

vim.keymap.set("x", "<leader>p", '"_dP', { desc = "Paste without yanking" })
vim.keymap.set({ "n", "v" }, "<leader>x", '"_d', { desc = "Delete without yanking" })

vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })

vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "Move to left window/pane" })
vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "Move to bottom window/pane" })
vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "Move to top window/pane" })
vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "Move to right window/pane" })

vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>nw", "<C-w>w", { desc = "Cycle to next window" })
-- session helpers — defined here so both smart_quit and mini.sessions autocmds can use them
local _scratch_dir = vim.fn.expand("~/.local/share/nvim/scratch")
if vim.fn.isdirectory(_scratch_dir) == 0 then
	vim.fn.mkdir(_scratch_dir, "p")
end

local function _cwd_session_name()
	return vim.fn.getcwd():gsub("[/\\: ]", "%%")
end

local _scratch_flushed = false -- guard against double-flush (smart_quit + VimLeave)

local function _flush_scratch_files()
	if _scratch_flushed then return end
	_scratch_flushed = true

	local prefix = _cwd_session_name()

	-- collect scratch files currently open as named buffers (don't delete those)
	local active = {}
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		local name = vim.api.nvim_buf_get_name(buf)
		if name ~= "" then active[name] = true end
	end

	-- delete stale scratch files for this cwd that are no longer open
	for _, f in ipairs(vim.fn.glob(_scratch_dir .. "/" .. prefix .. "_scratch_*.txt", false, true)) do
		if not active[f] then vim.fn.delete(f) end
	end

	-- write unnamed modified buffers to new scratch files
	local n = 0
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf)
			and vim.bo[buf].modified
			and vim.bo[buf].buflisted
			and vim.bo[buf].buftype == ""
			and vim.api.nvim_buf_get_name(buf) == ""
		then
			n = n + 1
			local f = _scratch_dir .. "/" .. prefix .. "_scratch_" .. n .. ".txt"
			vim.fn.writefile(vim.api.nvim_buf_get_lines(buf, 0, -1, false), f)
			vim.api.nvim_buf_set_name(buf, f)
			vim.api.nvim_buf_call(buf, function() vim.cmd("silent! write!") end)
		end
	end
end

local function smart_quit()
	-- count real (non-floating) windows across all tab pages
	local real_wins = vim.tbl_filter(function(w)
		return vim.api.nvim_win_get_config(w).relative == ""
	end, vim.api.nvim_list_wins())

	if #real_wins > 1 then
		-- not the last window: just close it, no unsaved-buffer scan
		vim.cmd("q")
		return
	end

	-- last window: collect all modified normal buffers
	local modified = {}
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf)
			and vim.bo[buf].modified
			and vim.bo[buf].buflisted
			and vim.bo[buf].buftype == ""
		then
			local name = vim.api.nvim_buf_get_name(buf)
			table.insert(modified, name ~= "" and vim.fn.fnamemodify(name, ":~:.") or "[No Name]")
		end
	end

	if #modified == 0 then
		vim.cmd("q")
		return
	end

	local msg = #modified == 1
		and ("Unsaved: " .. modified[1])
		or (#modified .. " unsaved buffers:\n  • " .. table.concat(modified, "\n  • "))

	local choice = vim.fn.confirm(
		msg .. "\n\nWhat do you want to do?",
		"&Save all and close\n&Discard all and close\n&Keep editing",
		3,
		"Warning"
	)
	if choice == 1 then
		-- write named buffers
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if vim.api.nvim_buf_is_loaded(buf)
				and vim.bo[buf].modified
				and vim.bo[buf].buflisted
				and vim.bo[buf].buftype == ""
				and vim.api.nvim_buf_get_name(buf) ~= ""
			then
				pcall(vim.api.nvim_buf_call, buf, function() vim.cmd("write") end)
			end
		end
		_flush_scratch_files() -- flush unnamed buffers to scratch BEFORE quitting
		vim.cmd("qa!")
	elseif choice == 2 then
		_scratch_flushed = true -- discard: prevent VimLeave from saving scratch files
		vim.cmd("qa!")
	end
	-- choice == 3 or dismissed: keep editing
end
vim.keymap.set("n", "<leader>W", function()
	local existing = vim.fn.glob(_scratch_dir .. "/" .. _cwd_session_name() .. "_scratch_*.txt", false, true)
	local f = _scratch_dir .. "/" .. _cwd_session_name() .. "_scratch_" .. (#existing + 1) .. ".txt"
	vim.api.nvim_buf_set_name(0, f)
	vim.cmd("write")
	vim.notify("Saved scratch: " .. vim.fn.fnamemodify(f, ":t"), vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Save unnamed buffer as scratch" })

vim.keymap.set("n", "<C-w>", smart_quit, { desc = "Close window / quit with unsaved check" })
vim.keymap.set("n", "<leader>ol", "<cmd>only<CR>", { desc = "Close all other windows" })
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

vim.keymap.set("n", "<leader>pa", function() -- show file path
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("file:", path)
end, { desc = "Copy full file path" })

vim.keymap.set("n", "<leader>td", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

vim.keymap.set("n", "<leader>*", "*", { noremap = true, silent = true, desc = "Search word under cursor" })
vim.keymap.set("n", "<leader>P", function()
	vim.opt.paste = not vim.opt.paste:get()
	vim.notify("paste " .. (vim.opt.paste:get() and "ON" or "OFF"), vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Toggle paste mode" })


-- close all non-terminal floating windows + clear search highlights
vim.keymap.set("n", "<Esc>", function()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local cfg = vim.api.nvim_win_get_config(win)
		if cfg.relative ~= "" and vim.bo[vim.api.nvim_win_get_buf(win)].buftype ~= "terminal" then
			pcall(vim.api.nvim_win_close, win, false)
		end
	end
	vim.cmd("nohlsearch")
end, { noremap = true, silent = true, desc = "Close floats / clear search" })

-- ============================================================================
-- AUTOCMDS
-- ============================================================================

local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Format on save via EFM (Lua, Python, Go, JS/TS, etc.)
vim.api.nvim_create_autocmd("BufWritePre", {
	group = augroup,
	pattern = {
		"*.lua",
		"*.py",
		"*.go",
		"*.js",
		"*.jsx",
		"*.ts",
		"*.tsx",
		"*.json",
		"*.css",
		"*.scss",
		"*.html",
		"*.sh",
		"*.bash",
		"*.zsh",
		"*.c",
		"*.cpp",
		"*.h",
		"*.hpp",
	},
	callback = function(args)
		-- avoid formatting non-file buffers (helps prevent weird write prompts)
		if vim.bo[args.buf].buftype ~= "" then
			return
		end
		if not vim.bo[args.buf].modifiable then
			return
		end
		if vim.api.nvim_buf_get_name(args.buf) == "" then
			return
		end

		local has_efm = false
		for _, c in ipairs(vim.lsp.get_clients({ bufnr = args.buf })) do
			if c.name == "efm" then
				has_efm = true
				break
			end
		end
		if not has_efm then
			return
		end

		pcall(vim.lsp.buf.format, {
			bufnr = args.buf,
			timeout_ms = 2000,
			filter = function(c)
				return c.name == "efm"
			end,
		})
	end,
})

-- highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup,
	callback = function()
		vim.hl.on_yank()
	end,
})

-- return to last cursor position
vim.api.nvim_create_autocmd("BufReadPost", {
	group = augroup,
	desc = "Restore last cursor position",
	callback = function()
		if vim.o.diff then -- except in diff mode
			return
		end

		local last_pos = vim.api.nvim_buf_get_mark(0, '"') -- {line, col}
		local last_line = vim.api.nvim_buf_line_count(0)

		local row = last_pos[1]
		if row < 1 or row > last_line then
			return
		end

		pcall(vim.api.nvim_win_set_cursor, 0, last_pos)
	end,
})

-- Actively check for external file changes on focus and idle
vim.api.nvim_create_autocmd({ "FocusGained", "CursorHold", "CursorHoldI" }, {
	group = augroup,
	callback = function()
		if vim.bo.buftype == "" then
			vim.cmd("checktime")
		end
	end,
})

-- Block popup when a file is changed by an external process
vim.api.nvim_create_autocmd("FileChangedShell", {
	group = augroup,
	callback = function(args)
		local fname = vim.fn.fnamemodify(args.match, ":~:.")
		local choice = vim.fn.confirm(
			"File changed on disk:\n" .. fname .. "\n\nWhat do you want to do?",
			"&Reload from disk\n&Keep my version",
			1,
			"Warning"
		)
		if choice == 1 then
			vim.v.fcs_choice = "reload"
		else
			vim.v.fcs_choice = "edit"
		end
	end,
})

-- unsaved-buffer prompt is handled by smart_quit (<C-w>) above

-- wrap, linebreak and spellcheck on markdown and text files
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.spell = true
	end,
})

-- Java: 4-space indent (standard)
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = { "java", "kotlin" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.softtabstop = 4
	end,
})

-- <Esc> and q close any focused floating window (e.g. navigated LSP hover)
vim.api.nvim_create_autocmd("WinEnter", {
	group = augroup,
	callback = function()
		local cfg = vim.api.nvim_win_get_config(0)
		if cfg.relative ~= "" and vim.bo.buftype ~= "terminal" then
			vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = true, silent = true, desc = "Close float" })
			vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", { buffer = true, silent = true, desc = "Close float" })
		end
	end,
})

-- ============================================================================
-- PLUGINS (vim.pack)
-- ============================================================================
vim.pack.add({
	"https://www.github.com/echasnovski/mini.nvim",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://www.github.com/ibhagwan/fzf-lua",
	"https://www.github.com/nvim-tree/nvim-tree.lua",
	{
		src = "https://github.com/nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
	},
	"https://github.com/JoosepAlviste/nvim-ts-context-commentstring",
	-- Language Server Protocols
	"https://www.github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/creativenull/efmls-configs-nvim",
	{
		-- NOTE: blink.cmp v2 is now the actively developed branch (breaking
		-- changes vs v1). Staying pinned to v1 here deliberately for stability.
		-- Revisit this pin when ready to migrate — v2 requires installing
		-- blink.lib as a native dependency outside vim.pack.
		src = "https://github.com/saghen/blink.cmp",
		version = vim.version.range("1.*"),
	},
	"https://github.com/obsidian-nvim/obsidian.nvim",
	"https://github.com/mrcjkb/rustaceanvim",
	"https://github.com/christoomey/vim-tmux-navigator",
	"https://github.com/folke/flash.nvim",
	-- Java LSP (nvim-jdtls handles workspace/launcher complexity)
	"https://github.com/mfussenegger/nvim-jdtls",
	-- Debugging (DAP)
	"https://github.com/mfussenegger/nvim-dap",
	"https://github.com/mfussenegger/nvim-dap-python",
	"https://github.com/nvim-neotest/nvim-nio", -- required dependency of nvim-dap-ui
	"https://github.com/rcarriga/nvim-dap-ui",
	"https://github.com/theHamsta/nvim-dap-virtual-text",
	-- Outline / symbol tree
	"https://github.com/stevearc/aerial.nvim",
	-- Git workflow (diff, blame, log graph)
	"https://github.com/tpope/vim-fugitive",
	-- Markdown browser preview (Mermaid, images, GFM)
	{
		src = "https://github.com/iamcco/markdown-preview.nvim",
		build = "cd app && npm install",
	},
	-- Markdown TOC generation/update
	"https://github.com/mzlogin/vim-markdown-toc",
	-- Rainbow CSV column highlighting
	"https://github.com/cameron-wags/rainbow_csv.nvim",
})

-- ============================================================================
-- PLUGIN CONFIGS
-- ============================================================================

local setup_treesitter = function()
	local treesitter = require("nvim-treesitter")
	treesitter.setup({})
	local ensure_installed = {
		"vim",
		"vimdoc",
		"rust",
		"c",
		"cpp",
		"c_sharp",
		"go",
		"html",
		"css",
		"javascript",
		"json",
		"lua",
		"markdown",
		"python",
		"typescript",
		"tsx",
		"vue",
		"svelte",
		"bash",
		"java",
		"kotlin",
	}

	local config = require("nvim-treesitter.config")

	local already_installed = config.get_installed()
	local parsers_to_install = {}

	for _, parser in ipairs(ensure_installed) do
		if not vim.tbl_contains(already_installed, parser) then
			table.insert(parsers_to_install, parser)
		end
	end

	if #parsers_to_install > 0 then
		treesitter.install(parsers_to_install)
	end

	local group = vim.api.nvim_create_augroup("TreeSitterConfig", { clear = true })
	vim.api.nvim_create_autocmd("FileType", {
		group = group,
		callback = function(args)
			if vim.list_contains(config.get_installed(), vim.treesitter.language.get_lang(args.match)) then
				vim.treesitter.start(args.buf)
			end
		end,
	})
end

setup_treesitter()

-- treesitter-aware comment strings (correct comment syntax inside embedded
-- regions, e.g. JS inside JSX/Vue/Svelte) — mini.comment picks this up below
require("ts_context_commentstring").setup({
	enable_autocmd = false,
})

local function get_notes_path()
  local os_release = vim.fn.system("cat /etc/os-release 2>/dev/null")
  if os_release:match("Artix") then
    return vim.fn.expand("~/Documents/Notes")
  elseif os_release:match("Ubuntu") then
    return "/mnt/c/Users/Rad/Documents/Notes"
  else
    -- macOS fallback
    return vim.fn.expand("~/Dev/docs/obsidian")
  end
end

local function setup_obsidian()
  local notes_path = get_notes_path()
  if not notes_path or vim.fn.isdirectory(notes_path) == 0 then
    return -- skip if notes folder doesn't exist
  end
  require("obsidian").setup({
    legacy_commands = false,
    workspaces = { { name = "Notes", path = notes_path } },
    picker = { name = "fzf-lua" },
  })

  vim.keymap.set("n", "<leader>obn", "<cmd>Obsidian new<CR>", { desc = "New note" })
  vim.keymap.set("n", "<leader>obf", "<cmd>Obsidian quick_switch<cr>", { desc = "Find note" })
  vim.keymap.set("n", "<leader>obs", "<cmd>Obsidian search<cr>", { desc = "Search notes" })
  vim.keymap.set("n", "<leader>obt", "<cmd>Obsidian today<cr>", { desc = "Today's daily note" })
  vim.keymap.set("n", "<leader>obw", "<cmd>Obsidian workspace<cr>", { desc = "Switch workspace" })
end

setup_obsidian()

-- nvim-tree clears this legacy netrw group during setup. Neovim 0.12 reports
-- an error if the group has never existed, so create an empty one first.
vim.api.nvim_create_augroup("FileExplorer", { clear = false })

local function nvim_tree_on_attach(bufnr)
	local api = require("nvim-tree.api")
	api.config.mappings.default_on_attach(bufnr)
	-- <leader>ff inside nvim-tree: fzf from folder under cursor
	vim.keymap.set("n", "<leader>ff", function()
		local node = api.tree.get_node_under_cursor()
		if not node then return end
		local dir = node.type == "directory" and node.absolute_path
			or vim.fn.fnamemodify(node.absolute_path, ":h")
		require("fzf-lua").files({ cwd = dir })
	end, { buffer = bufnr, noremap = true, silent = true, desc = "FZF files in folder under cursor" })
	vim.keymap.set("n", "<leader>fg", function()
		local node = api.tree.get_node_under_cursor()
		if not node then return end
		local dir = node.type == "directory" and node.absolute_path
			or vim.fn.fnamemodify(node.absolute_path, ":h")
		require("fzf-lua").live_grep({ cwd = dir })
	end, { buffer = bufnr, noremap = true, silent = true, desc = "FZF grep in folder under cursor" })
	-- <leader>o inside nvim-tree: open node with system default app (browser for .html)
	vim.keymap.set("n", "<leader>o", api.node.run.system,
		{ buffer = bufnr, noremap = true, silent = true, desc = "Open in system app/browser" })
	-- <leader>pa inside nvim-tree: copy node full path
	vim.keymap.set("n", "<leader>pa", function()
		local node = api.tree.get_node_under_cursor()
		if not node then return end
		vim.fn.setreg("+", node.absolute_path)
		print("Copied:", node.absolute_path)
	end, { buffer = bufnr, noremap = true, silent = true, desc = "Copy node full path" })
end

require("nvim-tree").setup({
	on_attach = nvim_tree_on_attach,
	sort = {
		sorter = "name",
	},
	hijack_directories = {
		enable = false,
	},
	view = {
		width = 35,
	},
	filters = {
		dotfiles = false,
	},
	git = {
		ignore = false,
	},
	renderer = {
		group_empty = true,
	},
	actions = {
		open_file = {
			quit_on_open = true,
		},
	},
})
vim.keymap.set("n", "<leader>e", function()
	require("nvim-tree.api").tree.toggle()
end, { desc = "Toggle NvimTree" })
vim.keymap.set("n", "<leader>E", "<cmd>NvimTreeFindFile<CR>", { desc = "Reveal file in tree" })

vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeSignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeWinSeparator", { fg = "#2a2a2a", bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "none" })

require("aerial").setup({
	layout = { max_width = 40, min_width = 30 },
	close_on_select = true,
	show_guides = true,
	filter_kind = { "Class", "Constructor", "Enum", "Function", "Interface", "Method", "Module", "Struct" },
})
vim.keymap.set("n", "<leader>O", "<cmd>AerialToggle<CR>", { desc = "Toggle outline" })
vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Markdown preview in browser" })
vim.keymap.set("n", "<leader>mt", "<cmd>GenTocGFM<CR>", { desc = "Markdown TOC add/update at cursor" })

require("rainbow_csv").setup()
vim.keymap.set("n", "<leader>mr", function()
	vim.opt.conceallevel = vim.o.conceallevel == 0 and 2 or 0
	vim.notify("conceallevel = " .. vim.o.conceallevel, vim.log.levels.INFO)
end, { desc = "Toggle markdown conceal (raw/rendered)" })

vim.keymap.set("n", "<leader>mn", function()
	local cfg = require("mini.notify").config
	cfg.lsp_progress.enable = not cfg.lsp_progress.enable
	vim.notify("LSP progress notifications " .. (cfg.lsp_progress.enable and "ON" or "OFF"), vim.log.levels.INFO)
end, { desc = "Toggle LSP progress notifications" })

require("fzf-lua").setup({
	winopts = {
		width  = 0.9,   -- 90% of screen width
		height = 0.8,   -- 80% of screen height
		preview = {
			layout     = "vertical",  -- preview below results (more horizontal space for filenames)
			vertical   = "down:40%",
		},
	},
	keymap = {
		fzf = {
			["ctrl-j"] = "down",
			["ctrl-k"] = "up",
		},
	},
	files = {
		fd_opts = "--color=never --type f --hidden --follow --exclude .git"
			.. " --exclude .venv --exclude venv --exclude node_modules --exclude __pycache__"
			.. " --exclude '.env' --exclude '.env.*'",
	},
})

require("flash").setup({})
vim.keymap.set({ "n", "x", "o" }, "s", function() require("flash").jump() end, { desc = "Flash seek" })
vim.keymap.set("n", "ss", "S", { desc = "Clear line and insert", noremap = true })
vim.keymap.set({ "n", "x", "o" }, "S", function() require("flash").treesitter() end, { desc = "Flash treesitter" })

vim.keymap.set("n", "<leader>ff", function()
	require("fzf-lua").files()
end, { desc = "FZF Files" })
vim.keymap.set("n", "<leader>fF", function()
	require("fzf-lua").files({ fd_opts = "--color=never --type f --hidden --follow --no-ignore-vcs --exclude .git"
		.. " --exclude .venv --exclude venv --exclude node_modules --exclude __pycache__"
		.. " --exclude '.env' --exclude '.env.*'" })
end, { desc = "FZF Files (include gitignored)" })
vim.keymap.set("n", "<leader>fg", function()
	require("fzf-lua").live_grep()
end, { desc = "FZF Live Grep" })
vim.keymap.set("n", "<leader>fb", function()
	require("fzf-lua").buffers()
end, { desc = "FZF Buffers" })
vim.keymap.set("n", "<leader>fh", function()
	require("fzf-lua").help_tags()
end, { desc = "FZF Help Tags" })
vim.keymap.set("n", "<leader>fx", function()
	require("fzf-lua").diagnostics_document()
end, { desc = "FZF Diagnostics Document" })
vim.keymap.set("n", "<leader>fX", function()
	require("fzf-lua").diagnostics_workspace()
end, { desc = "FZF Diagnostics Workspace" })
vim.keymap.set("n", "<leader>fS", function()
	local scratch = vim.fn.expand("~/.local/share/nvim/scratch")
	require("fzf-lua").fzf_exec(function(cb)
		for _, f in ipairs(vim.fn.glob(scratch .. "/*", false, true)) do
			cb(f)
		end
		cb()
	end, {
		prompt = "Scratch> ",
		previewer = "builtin",
		actions = {
			["default"] = function(selected)
				if selected[1] then vim.cmd("edit " .. vim.fn.fnameescape(selected[1])) end
			end,
			["ctrl-d"] = function(selected)
				for _, f in ipairs(selected) do
					vim.fn.delete(f)
					vim.notify("Deleted: " .. vim.fn.fnamemodify(f, ":t"), vim.log.levels.INFO)
				end
			end,
		},
	})
end, { desc = "FZF Scratch files" })

require("mini.ai").setup({})
require("mini.comment").setup({
	options = {
		custom_commentstring = function()
			return require("ts_context_commentstring.internal").calculate_commentstring() or vim.bo.commentstring
		end,
	},
})
require("mini.move").setup({})
require("mini.surround").setup({})
require("mini.cursorword").setup({})
require("mini.indentscope").setup({})
-- Only auto-close when next char is not a word char (space, EOL, closing bracket, etc.)
require("mini.pairs").setup({
  mappings = {
    ["("] = { action = "open",      pair = "()", neigh_pattern = ".[^%w]" },
    ["["] = { action = "open",      pair = "[]", neigh_pattern = ".[^%w]" },
    ["{"] = { action = "open",      pair = "{}", neigh_pattern = ".[^%w]" },
    [")"] = { action = "close",     pair = "()", neigh_pattern = "[^\\]." },
    ["]"] = { action = "close",     pair = "[]", neigh_pattern = "[^\\]." },
    ["}"] = { action = "close",     pair = "{}", neigh_pattern = "[^\\]." },
    ['"'] = { action = "closeopen", pair = '""', neigh_pattern = "[^\\][^%w]" },
    ["'"] = { action = "closeopen", pair = "''", neigh_pattern = "[^%a\\][^%w]" },
    ["`"] = { action = "closeopen", pair = "``", neigh_pattern = "[^\\`][^%w]" },
  },
})
require("mini.trailspace").setup({})
require("mini.bufremove").setup({})
require("mini.notify").setup({ lsp_progress = { enable = false } })
require("mini.icons").setup({})

require("lualine").setup({
	options = {
		theme = "auto",
		icons_enabled = true,
		component_separators = { left = "", right = "" },
		section_separators = { left = "", right = "" },
		globalstatus = false, -- keep per-window active/inactive styling
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = {
			{
				"branch",
				icon = "\u{e725}", -- nf-dev-git_branch
				fmt = function(s)
					-- show only the last path segment of long branch names
					return s:match("([^/]+)$") or s
				end,
				cond = function() return vim.fn.winwidth(0) > 80 end,
			},
		},
		lualine_c = { { "filename", path = 0 } },
		lualine_x = {
			{
				function()
					local size = vim.fn.getfsize(vim.fn.expand("%"))
					if size < 0 then
						return ""
					elseif size < 1024 then
						return size .. "B"
					elseif size < 1024 * 1024 then
						return string.format("%.1fK", size / 1024)
					else
						return string.format("%.1fM", size / 1024 / 1024)
					end
				end,
				cond = function() return vim.fn.winwidth(0) > 100 end,
			},
			{
				"filetype",
				icon_only = false,
				cond = function() return vim.fn.winwidth(0) > 70 end,
			},
		},
		lualine_y = { "location" }, -- %l:%c equivalent
		lualine_z = { "progress" }, -- %P equivalent
	},
	inactive_sections = {
		lualine_c = { { "filename", path = 0 } },
		lualine_x = { "filetype" },
	},
})

-- shows available keymaps as you type a prefix (e.g. <leader>) — useful
-- given how many custom <leader> mappings this config defines
require("mini.clue").setup({
	triggers = {
		{ mode = "n", keys = "<Leader>" },
		{ mode = "x", keys = "<Leader>" },
		{ mode = "n", keys = "g" },
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
	},
	clues = {
		require("mini.clue").gen_clues.builtin_completion(),
	},
})

require("mini.sessions").setup({})

-- on open: load any scratch files for this cwd into the buffer list (no windows opened)
vim.api.nvim_create_autocmd("VimEnter", {
	group = augroup,
	nested = true,
	callback = vim.schedule_wrap(function()
		_scratch_flushed = false -- reset for this session
		local prefix = _cwd_session_name()
		local files = vim.fn.glob(_scratch_dir .. "/" .. prefix .. "_scratch_*.txt", false, true)
		for _, f in ipairs(files) do
			if vim.fn.filereadable(f) == 1 then
				local bufnr = vim.fn.bufadd(f)
				vim.bo[bufnr].buflisted = true
				vim.fn.bufload(bufnr)
			end
		end
	end),
})

-- on exit: flush unnamed modified buffers to scratch files
vim.api.nvim_create_autocmd("VimLeave", {
	group = augroup,
	callback = _flush_scratch_files,
})

require("mini.diff").setup({
	view = {
		style = "sign",
		signs = { add = "▎", change = "▎", delete = "▎" },
	},
})

require("mini.git").setup({})

local MiniDiff = require("mini.diff")
vim.keymap.set("n", "]h", function()
	if vim.wo.diff then vim.cmd("normal! ]c") else MiniDiff.goto_hunk("next") end
end, { desc = "Next git hunk" })
vim.keymap.set("n", "[h", function()
	if vim.wo.diff then vim.cmd("normal! [c") else MiniDiff.goto_hunk("prev") end
end, { desc = "Prev git hunk" })
vim.keymap.set("n", "<leader>hs", MiniDiff.operator, { desc = "Stage hunk" })
vim.keymap.set("n", "<leader>hp", function()
	MiniDiff.toggle_overlay()
end, { desc = "Preview diff overlay" })
vim.keymap.set("n", "<leader>hb", function()
	require("mini.git").show_at_cursor()
end, { desc = "Git blame/show" })

-- Fugitive git keymaps
vim.keymap.set("n", "<leader>gb", "<cmd>Git blame<CR>", { desc = "Git blame file" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiff<CR>", { desc = "Git vertical diff vs HEAD" })
vim.keymap.set("n", "<leader>gl", "<cmd>Git log --oneline --graph --all<CR>", { desc = "Git log graph" })
vim.keymap.set("n", "<leader>gs", "<cmd>Git | only<CR>", { desc = "Git status fullscreen" })

require("mason").setup({})

-- Auto-install Mason LSP packages on first launch
local mason_ensure = {
	"lua-language-server",       -- lua_ls
	"pyright",                   -- python
	"bash-language-server",      -- bashls
	"typescript-language-server", -- ts_ls
	"gopls",                     -- go
	"clangd",                    -- c/cpp
	"efm-langserver",            -- efm (linting/formatting)
	"jdtls",                     -- Java
	"kotlin-language-server",    -- Kotlin
	"omnisharp",                 -- C# / .NET
	"tailwindcss-language-server", -- Tailwind CSS
	"marksman",                  -- markdown
	"debugpy",                   -- shared DAP adapter, used across all course venvs
	"js-debug-adapter",          -- DAP adapter for Node / TypeScript / Next.js
}

vim.defer_fn(function()
	local ok, registry = pcall(require, "mason-registry")
	if not ok then
		return
	end
	registry.refresh(function()
		for _, name in ipairs(mason_ensure) do
			local pkg_ok, pkg = pcall(registry.get_package, name)
			if pkg_ok and not pkg:is_installed() then
				vim.notify("Mason: installing " .. name, vim.log.levels.INFO)
				pkg:install()
			end
		end
	end)
end, 500)

-- ============================================================================
-- LSP, Linting, Formatting & Completion
-- ============================================================================
local diagnostic_signs = {
	Error = "\u{f057} ",
	Warn = "\u{f071} ",
	Hint = "\u{ea61}",
	Info = "\u{f05a}",
}

vim.diagnostic.config({
	virtual_text = { prefix = "●", spacing = 4 },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
			[vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
			[vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
			[vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
		},
	},
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
		header = "",
		prefix = "",
		focusable = false,
		style = "minimal",
	},
})

do
	local orig = vim.lsp.util.open_floating_preview
	function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
		opts = opts or {}
		opts.border = opts.border or "rounded"
		return orig(contents, syntax, opts, ...)
	end
end

local function lsp_on_attach(ev)
	local client = vim.lsp.get_client_by_id(ev.data.client_id)
	if not client then
		return
	end

	local bufnr = ev.buf
	local opts = { noremap = true, silent = true, buffer = bufnr }

	-- drop nvim 0.11 default gr* maps so bare `gr` fires without waiting for timeoutlen
	for _, lhs in ipairs({ "gra", "gri", "grn", "grr", "grt", "grx" }) do
		pcall(vim.keymap.del, "n", lhs)
	end
	pcall(vim.keymap.del, "x", "gra")

	-- LSP navigation (bare g* — no leader, used constantly)
	vim.keymap.set("n", "gd", function()
		require("fzf-lua").lsp_definitions({ jump_to_single_result = true })
	end, opts)
	vim.keymap.set("n", "gD", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "gr", function()
		require("fzf-lua").lsp_references()
	end, opts)
	vim.keymap.set("n", "gi", function()
		require("fzf-lua").lsp_implementations()
	end, opts)

	vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

	vim.keymap.set("n", "<leader>d", function()
		vim.diagnostic.open_float({ scope = "cursor" })
	end, opts)
	vim.keymap.set("n", "]d", function()
		vim.diagnostic.jump({ count = 1 })
	end, opts)
	vim.keymap.set("n", "[d", function()
		vim.diagnostic.jump({ count = -1 })
	end, opts)

	vim.keymap.set("n", "K", function()
		vim.lsp.buf.hover({ max_width = 80, max_height = 20 })
	end, opts)

	vim.keymap.set("n", "<leader>ft", function()
		require("fzf-lua").lsp_typedefs()
	end, opts)
	vim.keymap.set("n", "<leader>fs", function()
		require("fzf-lua").lsp_document_symbols()
	end, opts)
	vim.keymap.set("n", "<leader>fw", function()
		require("fzf-lua").lsp_workspace_symbols()
	end, opts)

	if client:supports_method("textDocument/codeAction", bufnr) then
		vim.keymap.set("n", "<leader>oi", function()
			vim.lsp.buf.code_action({
				context = { only = { "source.organizeImports" }, diagnostics = {} },
				apply = true,
				bufnr = bufnr,
			})
			vim.defer_fn(function()
				vim.lsp.buf.format({ bufnr = bufnr })
			end, 50)
		end, opts)
	end
end

vim.api.nvim_create_autocmd("LspAttach", { group = augroup, callback = lsp_on_attach })

vim.keymap.set("n", "<leader>q", function()
	vim.diagnostic.setloclist({ open = true })
end, { desc = "Open diagnostic list" })
vim.keymap.set("n", "<leader>dl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

require("blink.cmp").setup({
	keymap = {
		preset = "none",
		["<C-Space>"] = { "show", "hide" },
		["<Esc>"] = { "hide", "fallback" },
		["<CR>"] = { "accept", "fallback" },
		["<C-j>"] = { "select_next", "fallback" },
		["<C-k>"] = { "select_prev", "fallback" },
		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
	},
	appearance = { nerd_font_variant = "mono" },
	completion = {
		menu = {
			auto_show = function()
				return vim.bo.filetype ~= "markdown"
			end,
		},
	},
	-- signature help while typing function calls (was previously unset)
	signature = { enabled = true },
	sources = { default = { "lsp", "path", "buffer", "snippets" } },
	-- snippets now use blink's native engine — LuaSnip dependency removed
	fuzzy = {
		implementation = "prefer_rust",
		prebuilt_binaries = { download = true },
	},
})

vim.lsp.config["*"] = {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
}

-- Standard LSP configs
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			telemetry = { enable = false },
		},
	},
})
vim.lsp.config("pyright", {})
vim.lsp.config("bashls", {})
vim.lsp.config("ts_ls", {})
vim.lsp.config("gopls", {})
vim.lsp.config("clangd", {})
vim.lsp.config("omnisharp", {
	cmd = {
		vim.fn.stdpath("data") .. "/mason/bin/omnisharp",
		"--languageserver",
		"--hostPID",
		tostring(vim.fn.getpid()),
	},
	settings = {
		omnisharp = {
			enableRoslynAnalyzers = true,
			enableEditorConfigSupport = true,
			organizeImportsOnFormat = true,
		},
	},
})
vim.lsp.config("tailwindcss", {})

-- Kotlin LSP
vim.lsp.config("kotlin_language_server", {
	settings = {
		kotlin = {
			compiler = { jvm = { target = "17" } },
		},
	},
})

-- Rust (managed by rustaceanvim, not vim.lsp.enable)
vim.g.rustaceanvim = {
	server = {
		capabilities = require("blink.cmp").get_lsp_capabilities(),
	},
}

-- EFM linters/formatters
do
	local luacheck = require("efmls-configs.linters.luacheck")
	local stylua = require("efmls-configs.formatters.stylua")

	local ruff_lint = require("efmls-configs.linters.ruff")
	local ruff_format = require("efmls-configs.formatters.ruff")

	local prettier_d = require("efmls-configs.formatters.prettier_d")
	local eslint_d = require("efmls-configs.linters.eslint_d")

	local fixjson = require("efmls-configs.formatters.fixjson")

	local shellcheck = require("efmls-configs.linters.shellcheck")
	local shfmt = require("efmls-configs.formatters.shfmt")

	local cpplint = require("efmls-configs.linters.cpplint")
	local clangfmt = require("efmls-configs.formatters.clang_format")

	local go_revive = require("efmls-configs.linters.go_revive")
	local gofumpt = require("efmls-configs.formatters.gofumpt")

	vim.lsp.config("efm", {
		filetypes = {
			"c",
			"cpp",
			"css",
			"go",
			"html",
			"javascript",
			"javascriptreact",
			"json",
			"jsonc",
			"lua",
			"markdown",
			"python",
			"sh",
			"typescript",
			"typescriptreact",
			"vue",
			"svelte",
		},
		init_options = { documentFormatting = true },
		settings = {
			languages = {
				c = { clangfmt, cpplint },
				go = { gofumpt, go_revive },
				cpp = { clangfmt, cpplint },
				css = { prettier_d },
				html = { prettier_d },
				javascript = { eslint_d, prettier_d },
				javascriptreact = { eslint_d, prettier_d },
				json = { eslint_d, fixjson },
				jsonc = { eslint_d, fixjson },
				lua = { luacheck, stylua },
				markdown = { prettier_d },
				python = { ruff_lint, ruff_format },
				sh = { shellcheck, shfmt },
				typescript = { eslint_d, prettier_d },
				typescriptreact = { eslint_d, prettier_d },
				vue = { eslint_d, prettier_d },
				svelte = { eslint_d, prettier_d },
			},
		},
	})
end

vim.lsp.enable({
	"lua_ls",
	"pyright",
	"bashls",
	"ts_ls",
	"gopls",
	"clangd",
	"efm",
	"tailwindcss",
	"kotlin_language_server",
	"omnisharp",
	"marksman",
})

-- ============================================================================
-- JAVA LSP (nvim-jdtls — handles workspace dirs and launcher path)
-- ============================================================================
local function setup_jdtls()
	local jdtls_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
	local launcher = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")

	if launcher == "" then
		vim.notify("jdtls not installed yet. Mason is installing it in the background.", vim.log.levels.WARN)
		return
	end

	-- Detect macOS architecture for correct config dir
	local config_dir
	if vim.fn.has("mac") == 1 then
		local arch = vim.fn.system("uname -m"):gsub("\n", "")
		config_dir = jdtls_path .. (arch == "arm64" and "/config_mac_arm" or "/config_mac")
	else
		local arch = vim.fn.system("uname -m"):gsub("\n", "")
		config_dir = jdtls_path .. (arch:match("aarch64") and "/config_linux_arm" or "/config_linux")
	end

	local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
	local workspace_dir = vim.fn.expand("~/.local/share/nvim/jdtls-workspace/") .. project_name

	require("jdtls").start_or_attach({
		cmd = {
			"java",
			"-Declipse.application=org.eclipse.jdt.ls.core.id1",
			"-Dosgi.bundles.defaultStartLevel=4",
			"-Declipse.product=org.eclipse.jdt.ls.core.product",
			"-Dlog.protocol=true",
			"-Dlog.level=ALL",
			"-Xmx2g",
			"--add-modules=ALL-SYSTEM",
			"--add-opens", "java.base/java.util=ALL-UNNAMED",
			"--add-opens", "java.base/java.lang=ALL-UNNAMED",
			"-jar", launcher,
			"-configuration", config_dir,
			"-data", workspace_dir,
		},
		root_dir = require("jdtls.setup").find_root({
			".git",
			"mvnw",
			"gradlew",
			"pom.xml",
			"build.gradle",
			"build.gradle.kts",
			"settings.gradle",
			"settings.gradle.kts",
		}),
		capabilities = require("blink.cmp").get_lsp_capabilities(),
		settings = {
			java = {
				format = { enabled = true },
				signatureHelp = { enabled = true },
				contentProvider = { preferred = "fernflower" },
				completion = {
					favoriteStaticMembers = {
						"org.junit.Assert.*",
						"org.junit.jupiter.api.Assertions.*",
						"org.mockito.Mockito.*",
					},
				},
				sources = {
					organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 },
				},
			},
		},
	})
end

vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = "java",
	callback = setup_jdtls,
})

-- ============================================================================
-- DAP (Debugging)
-- ============================================================================

-- Walk up from a file's directory looking for a project venv's python.
-- Falls back to whatever python3 is on PATH if no .venv is found. This is
-- what lets debugging "just work" in whichever course folder you're in,
-- without hardcoding a single interpreter.
local function find_venv_python(start_path)
	local dir = vim.fn.fnamemodify(start_path, ":h")
	while dir and dir ~= "" do
		for _, bin in ipairs({ "/.venv/bin/python3", "/.venv/bin/python" }) do
			local candidate = dir .. bin
			if vim.fn.executable(candidate) == 1 then
				return candidate
			end
		end
		local parent = vim.fn.fnamemodify(dir, ":h")
		if parent == dir then
			break
		end
		dir = parent
	end
	return vim.fn.exepath("python3") or "python3"
end

local mason_debugpy_python = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"

require("dap-python").setup(mason_debugpy_python)

-- Explicit override rather than relying on dap-python's built-in pythonPath
-- auto-detection: always resolve the execution interpreter from the file
-- being debugged, so the right course's .venv (and its installed packages)
-- is used even though the adapter itself runs on the shared Mason python.
require("dap").configurations.python = {
	{
		type = "python",
		request = "launch",
		name = "Launch file",
		program = "${file}",
		pythonPath = function()
			return find_venv_python(vim.fn.expand("%:p"))
		end,
		console = "internalConsole",
	},
	-- Attach flow: `python -m debugpy --listen <port> --wait-for-client app.py` in a terminal
	{
		type = "python",
		request = "attach",
		name = "Attach: port (prompt, default 5678)",
		connect = function()
			local p = vim.fn.input("debugpy port: ", "5678")
			return { host = "127.0.0.1", port = tonumber(p) or 5678 }
		end,
		justMyCode = true,
	},
}

-- Node / TypeScript / Next.js (js-debug-adapter from Mason).
-- Attach flow: start the app with `npm run dev -- --inspect=9229`, then pick
-- "Attach: port". "Attach: pick node process" is the fallback if the port is unknown.
require("dap").adapters["pwa-node"] = {
	type = "server",
	host = "localhost",
	port = "${port}",
	executable = {
		command = vim.fn.stdpath("data") .. "/mason/bin/js-debug-adapter",
		args = { "${port}" },
	},
}

local js_skip = { "<node_internals>/**", "**/node_modules/**" }
local js_configs = {
	{
		type = "pwa-node",
		request = "attach",
		name = "Attach: port (prompt, default 9229)",
		port = function()
			local p = vim.fn.input("Inspector port: ", "9229")
			return tonumber(p) or 9229
		end,
		cwd = "${workspaceFolder}",
		restart = true,
		sourceMaps = true,
		skipFiles = js_skip,
	},
	{
		type = "pwa-node",
		request = "attach",
		name = "Attach: pick node process",
		processId = function()
			return require("dap.utils").pick_process({ filter = "node" })
		end,
		cwd = "${workspaceFolder}",
		sourceMaps = true,
		skipFiles = js_skip,
	},
	{
		type = "pwa-node",
		request = "launch",
		name = "Launch current file (tsx)",
		program = "${file}",
		runtimeExecutable = "npx",
		runtimeArgs = { "tsx" },
		cwd = "${workspaceFolder}",
		console = "integratedTerminal",
		sourceMaps = true,
		skipFiles = js_skip,
	},
}
for _, ft in ipairs({ "typescript", "typescriptreact", "javascript", "javascriptreact" }) do
	require("dap").configurations[ft] = js_configs
end

vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticSignError" })
vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticSignWarn" })
vim.fn.sign_define("DapStopped", { text = "→", texthl = "DiagnosticSignInfo", linehl = "CursorLine" })

require("dapui").setup({})
require("nvim-dap-virtual-text").setup({})

local dap, dapui = require("dap"), require("dapui")
dap.listeners.after.event_initialized["dapui_config"] = function()
	dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
	dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
	dapui.close()
end

-- VSCode-style F-keys for the stepping hot-loop
vim.keymap.set("n", "<F5>", dap.continue, { desc = "DAP continue/start" })
vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, { desc = "DAP toggle breakpoint" })
vim.keymap.set("n", "<F10>", dap.step_over, { desc = "DAP step over" })
vim.keymap.set("n", "<F11>", dap.step_into, { desc = "DAP step into" })
vim.keymap.set("n", "<S-F11>", dap.step_out, { desc = "DAP step out" })

-- <leader>D mnemonics for setup/one-off actions
vim.keymap.set("n", "<leader>Db", dap.toggle_breakpoint, { desc = "DAP toggle breakpoint" })
vim.keymap.set("n", "<leader>DB", function()
	dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "DAP conditional breakpoint" })
vim.keymap.set("n", "<leader>Dc", dap.continue, { desc = "DAP continue to next breakpoint" })
vim.keymap.set("n", "<leader>Di", dap.step_into, { desc = "DAP step into" })
vim.keymap.set("n", "<leader>Dn", dap.step_over, { desc = "DAP step over" })
vim.keymap.set("n", "<leader>Du", dapui.toggle, { desc = "DAP toggle UI" })
vim.keymap.set("n", "<leader>Do", function() dapui.open({ reset = true }) end, { desc = "DAP reopen/reset UI layout" })
vim.keymap.set("n", "<leader>Dr", dap.repl.toggle, { desc = "DAP toggle REPL" })
vim.keymap.set("n", "<leader>Dl", dap.run_last, { desc = "DAP run last" })
vim.keymap.set("n", "<leader>Dt", dap.terminate, { desc = "DAP terminate session" })

-- ============================================================================
-- FLOATING TERMINAL
-- ============================================================================
vim.api.nvim_create_autocmd("TermClose", {
	group = augroup,
	callback = function()
		if vim.v.event.status == 0 then
			vim.api.nvim_buf_delete(0, {})
		end
	end,
})

vim.api.nvim_create_autocmd("TermOpen", {
	group = augroup,
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
	end,
})

local terminal_state = { buf = nil, win = nil, is_open = false }

local function FloatingTerminal()
	if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
		vim.api.nvim_win_close(terminal_state.win, false)
		terminal_state.is_open = false
		return
	end

	if not terminal_state.buf or not vim.api.nvim_buf_is_valid(terminal_state.buf) then
		terminal_state.buf = vim.api.nvim_create_buf(false, true)
		vim.bo[terminal_state.buf].bufhidden = "hide"
	end

	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local row = math.floor((vim.o.lines - height) / 2)
	local col = math.floor((vim.o.columns - width) / 2)

	terminal_state.win = vim.api.nvim_open_win(terminal_state.buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = row,
		col = col,
		style = "minimal",
		border = "rounded",
	})

	vim.wo[terminal_state.win].winblend = 0
	vim.wo[terminal_state.win].winhighlight = "Normal:FloatingTermNormal,FloatBorder:FloatingTermBorder"
	vim.api.nvim_set_hl(0, "FloatingTermNormal", { bg = "none" })
	vim.api.nvim_set_hl(0, "FloatingTermBorder", { bg = "none" })

	local has_terminal = vim.bo[terminal_state.buf].buftype == "terminal"
	if not has_terminal then
		vim.fn.termopen(os.getenv("SHELL"))
	end

	terminal_state.is_open = true
	vim.cmd("startinsert")

	local term_augroup = vim.api.nvim_create_augroup("FloatingTermLeave_" .. terminal_state.win, { clear = true })
	vim.api.nvim_create_autocmd("BufLeave", {
		group = term_augroup,
		buffer = terminal_state.buf,
		callback = function()
			if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
				vim.api.nvim_win_close(terminal_state.win, false)
				terminal_state.is_open = false
			end
		end,
		once = true,
	})
end

vim.keymap.set("n", "<leader>t", FloatingTerminal, { noremap = true, silent = true, desc = "Toggle floating terminal" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { noremap = true, silent = true, desc = "Terminal normal mode" })
vim.keymap.set("t", "<C-q>", function()
	if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
		vim.api.nvim_win_close(terminal_state.win, false)
		terminal_state.is_open = false
	end
end, { noremap = true, silent = true, desc = "Close floating terminal" })
