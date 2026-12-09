---@class Keymap
---@field mode string|string[]
---@field lhs string
---@field rhs string|function
---@field opts? vim.keymap.set.Opts

---@type Keymap[]
local keymaps = {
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

	-- LSP

	{
		mode = "n",
		lhs = "gd",
		rhs = vim.lsp.buf.definition,
		opts = { desc = "Go to definition" },
	},
	{
		mode = "n",
		lhs = "gD",
		rhs = vim.lsp.buf.declaration,
		opts = { desc = "Go to declaration" },
	},
	{
		mode = "n",
		lhs = "gr",
		rhs = vim.lsp.buf.references,
		opts = { desc = "Find references" },
	},
	{
		mode = "n",
		lhs = "gi",
		rhs = vim.lsp.buf.implementation,
		opts = { desc = "Go to implementation" },
	},
	{
		mode = "n",
		lhs = "K",
		rhs = vim.lsp.buf.hover,
		opts = { desc = "Hover documentation" },
	},
	{
		mode = "n",
		lhs = "<leader>rn",
		rhs = vim.lsp.buf.rename,
		opts = { desc = "Rename symbol" },
	},
	{
		mode = { "n", "v" },
		lhs = "<leader>ca",
		rhs = vim.lsp.buf.code_action,
		opts = { desc = "Code actions" },
	},
	{
		mode = "i",
		lhs = "<C-k>",
		rhs = vim.lsp.buf.signature_help,
		opts = { desc = "Signature help" },
	},
}

for index = 1, 9 do
	keymaps[#keymaps + 1] = {
		mode = "n",
		lhs = "<leader>" .. index,
		rhs = "<cmd>BufferLineGoToBuffer " .. index .. "<CR>",
		opts = {
			desc = "Go to buffer " .. index,
		},
	}
end

return keymaps
