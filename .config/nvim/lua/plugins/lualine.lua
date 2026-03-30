return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("lualine").setup({
			options = {
				theme = my_theme, -- works with rose-pine, catppuccin, kanagawa
				globalstatus = true,
				component_separators = { left = "│", right = "│" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = { "dashboard", "alpha", "starter" },
			},

			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(str)
							return " " .. str
						end,
					},
				},

				lualine_b = {
					{
						"branch",
						icon = "",
					},
					"diff",
				},

				lualine_c = {
					{
						"filename",
						path = 1, -- relative path
						symbols = {
							modified = "●",
							readonly = "",
							unnamed = "[No Name]",
						},
					},
				},

				lualine_x = {
					{
						"diagnostics",
						sources = { "nvim_diagnostic" },
						symbols = {
							error = " ",
							warn = " ",
							info = " ",
							hint = " ",
						},
					},
					"filetype",
					"filesize"
				},

				lualine_y = {
					"progress",
				},

				lualine_z = {
					{
						"location",
						icon = "",
					},
				},
			},

			extensions = {
				"fzf",
				"lazy",
				"mason",
				"oil",
				"quickfix",
			},
		})
	end,
}
