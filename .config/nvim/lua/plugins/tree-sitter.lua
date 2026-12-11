return {
	"nvim-treesitter/nvim-treesitter",
	branch = 'master',
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local configs = require("nvim-treesitter.configs")

		configs.setup({
			ensure_installed = {
				"c", "lua", "vim", "vimdoc", "query", "javascript", "html", "bash", "c_sharp", "cpp", "java", "php", "python",
				"typescript", "css", "markdown", "markdown_inline"
			},
			sync_install = false,
			auto_install = true,
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = { "markdown" }
			},
			indent = { enable = true },

			incremental_selection = {
				enable = true,
				keymaps = {
					-- set to false to disable one of the mappings
					init_selection = "<Enter>",
					node_incremental = "<Enter>",
					scope_incremental = false,
					node_decremental = "<Backspace>"
				}
			}
		})
	end
}
