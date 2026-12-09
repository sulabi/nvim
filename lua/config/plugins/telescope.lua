return {
	"nvim-telescope/telescope.nvim",

	dependencies = {
		"nvim-lua/plenary.nvim",
	},

	cmd = "Telescope",

	opts = {
		defaults = {
			sorting_strategy = "ascending",

			layout_config = {
				prompt_position = "top",
			},
		},

		pickers = {
			find_files = {
				hidden = false,

				mappings = {
					n = {
						q = "close",
					},
				},
			},
		},
	},
}
