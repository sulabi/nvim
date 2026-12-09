return {
	"nvim-lualine/lualine.nvim",

	event = "VeryLazy",

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		options = {
			theme = "tokyonight",
			globalstatus = true,
			icons_enabled = true,

			component_separators = {
				left = "|",
				right = "|",
			},

			section_separators = {
				left = "",
				right = "",
			},

			disabled_filetypes = {
				statusline = {
					"lazy",
					"mason",
				},
			},
		},

		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff", "diagnostics" },
			lualine_c = { "filename" },
			lualine_x = { "encoding", "fileformat", "filetype" },
			lualine_y = { "progress" },
			lualine_z = { "location" },
		},

		extensions = {
			"lazy",
			"mason",
			"quickfix",
		},
	},
}
