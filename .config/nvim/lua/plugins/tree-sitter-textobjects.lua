return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	dependencies = {
		"nvim-treesitter/nvim-treesitter"
	},
	init = function()
		local config = require"nvim-treesitter.configs";
		config.setup({
			textobjects = {
				select = {
					enable = true,
					lookahead = true, -- automatically jump forward to textobj, similar to targets.vim
					keymaps = {
						["af"] = "@function.outer",
						["if"] = "@function.inner",
						["ac"] = "@class.outer",
						["ic"] = { query = "@class.inner", desc = "Select inner part of a class" },
						["as"] = { query = "@local.scope", query_group = "locals", desc = "Select language scope" },
					},
					selection_modes = {
						["@parameter.outer"] = "v", -- charwise
						["@function.outer"] = "V", -- linewise
						["@class.outer"] = "<c-v>", -- blockwise
					},
					include_surrounding_whitespace = true,
				},
				swap = {
					enable = true,
					swap_next = {
						["<leader>a"] = "@parameter.inner",
					},
					swap_previous = {
						["<leader>A"] = "@parameter.inner",
					}
				},
				move = {
					enable = true,
					set_jumps = true, -- whether to set jumps in the jump list
					goto_next_start = {
						["]]"] = "@function.outer",
						["]m"] = { query = "@class.outer", desc = "Next class start" },
						["]o"] = "@loop.*",
						["]d"] = "@conditional.outer",
					},
					goto_next_end = {
						["]["] = "@function.outer",
						["]M"] = "@class.outer",
					},
					goto_previous_start = {
						["[["] = "@function.outer",
						["[m"] = "@class.outer",
						["[d"] = "@conditional.outer",
					},
					goto_previous_end = {
						["[]"] = "@function.outer",
						["[M"] = "class.outer",
					},
				}
			}
		})
	end
}
