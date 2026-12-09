local function on_highlights(hl, colors)
	hl.WinSeparator = {
		fg = colors.blue,
		bg = colors.bg,
	}
end

local function setup(_, opts)
	require("tokyonight").setup(opts)
	vim.cmd.colorscheme("tokyonight")
end

return {
	"folke/tokyonight.nvim",

	lazy = false,
	priority = 1000,

	opts = {
		style = "night",
		transparent = false,
		terminal_colors = true,

		styles = {
			comments = { italic = true },
			keywords = { italic = false },
			functions = {},
			variables = {},
			sidebars = "dark",
			floats = "dark",
		},

		plugins = {
			auto = true,
		},

		on_highlights = on_highlights,
	},

	config = setup,
}
