---@class Keymap
---@field mode string|string[]
---@field lhs string
---@field rhs string|function
---@field opts? vim.keymap.set.Opts

---@type Keymap[]
return {
	{
		mode = "i",
		lhs = "jk",
		rhs = "<ESC>",
		opts = {
			desc = "Exit insert mode",
		},
	},
	{
		mode = "i",
		lhs = "qq",
		rhs = "\\",
		opts = {
			desc = "Insert backslash",
		},
	},
	{
		mode = "i",
		lhs = "QQ",
		rhs = "|",
		opts = {
			desc = "Insert pipe",
		},
	},

	-- Telescope
	{
		mode = "n",
		lhs = "<leader>ff",
		rhs = "<cmd>Telescope find_files<CR>",
		opts = { desc = "Find files" },
	},
	{
		mode = "n",
		lhs = "<leader>fg",
		rhs = "<cmd>Telescope live_grep<CR>",
		opts = { desc = "Find text" },
	},
	{
		mode = "n",
		lhs = "<leader>fb",
		rhs = "<cmd>Telescope buffers<CR>",
		opts = { desc = "Find buffers" },
	},
	{
		mode = "n",
		lhs = "<leader>fh",
		rhs = "<cmd>Telescope help_tags<CR>",
		opts = { desc = "Find help" },
	},


	-- Conform formatting
	{
		mode = { "n", "v" },
		lhs = "<leader>fm",
		rhs = function()
			require("conform").format()
		end,
		opts = {
			desc = "Format file or selection",
		},
	},
}
