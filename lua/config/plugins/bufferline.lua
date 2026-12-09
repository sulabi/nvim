return {
	"akinsho/bufferline.nvim",

	version = "*",

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	lazy = false,

	opts = {
		options = {
			mode = "buffers",
			numbers = "ordinal",
			diagnostics = "nvim_lsp",
			always_show_bufferline = true,
			color_icons = true,
		},
	},
}
