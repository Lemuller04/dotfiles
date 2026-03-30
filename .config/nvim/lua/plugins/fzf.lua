return {
	"ibhagwan/fzf-lua",
	dependencies = { "echasnovski/mini.icons" },
	keys = {
		{ "<leader>ff", function() require("fzf-lua").files() end, desc = "Find files in project directory" },
		{ "<leader>fg", function() require("fzf-lua").live_grep() end, desc = "Grep in project directory" },
		{ "<leader><leader>", function() require("fzf-lua").buffers() end, desc = "Find existing buffers" },
		{ "<leader>/", function() require("fzf-lua").lgrep_curbuf() end, desc = "Live grep the current buffer" },
	}
}
