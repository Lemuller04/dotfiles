vim.opt.expandtab = true -- convert tabs to spaces
vim.opt.shiftwidth = 2   -- amount to indent with << and >>

-- spaces per tab
vim.opt.tabstop = 2
vim.opt.softtabstop = 2

vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.breakindent = true

-- show relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- show line under cursor
-- vim.opt.cursorline = true

-- stores undos between sessions
vim.opt.undofile = true

vim.opt.showmode = false

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.signcolumn = "yes"

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.opt.scrolloff = 15

vim.opt.clipboard = "unnamedplus"

vim.filetype.add({
	extension = {
		ejs = "html",
	},
})

-- This tells Neovim: "When you see an EJS file, use the EJS treesitter queries"
vim.treesitter.language.register('ejs', 'ejs')

vim.opt.cursorline = true

local colors = {
	pink = "#eb6f92",
	bg = "#1f1d2e",
	fg = "#e0def4",
	gray = "#6e6a86",
}

local my_theme = {
	normal = {
		a = { bg = colors.pink, fg = colors.bg, gui = "bold" },
		b = { bg = colors.bg, fg = colors.fg },
		c = { bg = "none", fg = colors.gray },
	},
	insert = {
		a = { bg = "#9ccfd8", fg = colors.bg, gui = "bold" },
	},
	visual = {
		a = { bg = "#c4a7e7", fg = colors.bg, gui = "bold" },
	},
	replace = {
		a = { bg = "#ebbcba", fg = colors.bg, gui = "bold" },
	},
}

vim.opt.conceallevel = 1
