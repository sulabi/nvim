return {
	"akinsho/git-conflict.nvim",

	version = "*",

	event = {
		"BufReadPost",
		"BufNewFile",
	},

	opts = {
		default_mappings = true,
		default_commands = true,
		disable_diagnostics = true,

		highlights = {
			incoming = "DiffAdd",
			current = "DiffText",
		},
	},
}
