vim.cmd([[set mouse=]])
vim.opt.hlsearch = false
vim.opt.tabstop = 2
vim.opt.cursorcolumn = false
vim.opt.ignorecase = true
vim.opt.shiftwidth = 2
vim.opt.smartindent = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.clipboard = "unnamedplus"

vim.diagnostic.config({
	severity_sort = true
})

local map = vim.keymap.set
vim.g.mapleader = " "

vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	-- themes
	{ src = "https://github.com/sainnhe/gruvbox-material" },
	{ src = "https://github.com/edeneast/nightfox.nvim" },
	{ src = "https://github.com/rebelot/kanagawa.nvim" },
	{ src = "https://github.com/dchinmay2/alabaster.nvim" },
	{ src = "https://github.com/junegunn/seoul256.vim" },
	{ src = "https://github.com/wuelnerdotexe/vim-enfocado" },
	{ src = "https://github.com/romgrk/github-light.vim" },
	-- mirror gpui-shell's built-in themes, for the theme-picker loader below
	{ src = "https://github.com/folke/tokyonight.nvim" },
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
})

-- require'nvim-treesitter'.install { 'all' }

require("oil").setup({ keymaps = { ["\\"] = "actions.close" } })

require("fzf-lua").setup({
	grep = {
		rg_opts = table.concat({
			"--column",
			"--line-number",
			"--no-heading",
			"--color=always",
			"--smart-case",
			"--hidden",
		}, " "),
	},
})

map("v", ">", ">gv")
map("v", "<", "<gv")
map("n", "\\", ":Oil<CR>")
map("n", "<leader>f", ":FzfLua files<CR>")
map("n", "<leader>g", ":FzfLua grep_project<CR>")
map("n", "grf", vim.lsp.buf.format)
map("n", "grd", vim.diagnostic.open_float)
map("n", "gd", ":FzfLua lsp_definitions<CR>")
map("n", "grr", ":FzfLua lsp_references<CR>")

vim.lsp.enable({ "eslint","gopls", "zls", "lua_ls", "vtsls", "rust_analyzer", "qmlls", "nixd", "csharp-ls" })

-- colors

vim.opt.background = "light"
vim.cmd.colorscheme("github-light")

-- gpui-shell's theme picker writes the active theme's slug here on every
-- change (see src/theme/targets.rs::NeovimTarget). Mirrors it to one of the
-- colorscheme plugins above for sessions started after that, leaving the
-- static choice above untouched when the file is absent (e.g. gpui-shell has
-- never been used to set a theme) or names something not in this table.
local gpui_shell_colorschemes = {
	["gruvbox-dark"] = { background = "dark", colorscheme = "gruvbox-material" },
	["tokyo-night"] = { background = "dark", colorscheme = "tokyonight" },
	["rose-pine"] = { background = "dark", colorscheme = "rose-pine" },
	["catppuccin-latte"] = { background = "light", colorscheme = "catppuccin-latte" },
}

local state_path = vim.fn.expand("~/.local/state/gpui-shell/neovim-theme")
local slug = vim.fn.filereadable(state_path) == 1 and vim.fn.trim(vim.fn.readfile(state_path)[1] or "") or nil
local picked = slug and gpui_shell_colorschemes[slug]
if picked then
	vim.opt.background = picked.background
	vim.cmd.colorscheme(picked.colorscheme)
end

vim.cmd(":hi statusline guibg=NONE")
