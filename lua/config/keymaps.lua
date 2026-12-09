---@class Keymap
---@field mode string|string[]
---@field lhs string
---@field rhs string|function
---@field opts? vim.keymap.set.Opts

local function open_files()
	local files = require("mini.files")

	if files.close() then
		return
	end

	local path = vim.api.nvim_buf_get_name(0)

	if path == "" or vim.bo.buftype ~= "" then
		path = vim.uv.cwd()
	end

	files.open(path, true)
end

local function open_files_cwd()
	local files = require("mini.files")

	if not files.close() then
		files.open(vim.uv.cwd(), true)
	end
end

local function toggle_inlay_hints()
	local buffer = vim.api.nvim_get_current_buf()

	local enabled = vim.lsp.inlay_hint.is_enabled({
		bufnr = buffer,
	})

	vim.lsp.inlay_hint.enable(not enabled, {
		bufnr = buffer,
	})
end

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
	{
		mode = "n",
		lhs = "<leader>ih",
		rhs = toggle_inlay_hints,
		opts = { desc = "Toggle LSP inlay hints" },
	},

	-- mini files

	{
		mode = "n",
		lhs = "<leader>n",
		rhs = open_files,
		opts = { desc = "Toggle file explorer" },
	},
	{
		mode = "n",
		lhs = "<leader>N",
		rhs = open_files_cwd,
		opts = { desc = "Toggle file explorer (cwd)" },
	},

	-- keymaps
	{
		mode = "n",
		lhs = "]h",
		rhs = "<cmd>Gitsigns next_hunk<CR>",
		opts = { desc = "Next Git hunk" },
	},
	{
		mode = "n",
		lhs = "[h",
		rhs = "<cmd>Gitsigns prev_hunk<CR>",
		opts = { desc = "Previous Git hunk" },
	},
	{
		mode = "n",
		lhs = "<leader>gp",
		rhs = "<cmd>Gitsigns preview_hunk<CR>",
		opts = { desc = "Preview Git hunk" },
	},
	{
		mode = "n",
		lhs = "<leader>gs",
		rhs = "<cmd>Gitsigns stage_hunk<CR>",
		opts = { desc = "Stage Git hunk" },
	},
	{
		mode = "n",
		lhs = "<leader>gr",
		rhs = "<cmd>Gitsigns reset_hunk<CR>",
		opts = { desc = "Reset Git hunk" },
	},
	{
		mode = "n",
		lhs = "<leader>gb",
		rhs = "<cmd>Gitsigns blame_line<CR>",
		opts = { desc = "Git blame line" },
	},

	-- vim tmux manager
	{
		mode = "n",
		lhs = "<C-h>",
		rhs = "<cmd>TmuxNavigateLeft<CR>",
		opts = { desc = "Navigate left" },
	},
	{
		mode = "n",
		lhs = "<C-j>",
		rhs = "<cmd>TmuxNavigateDown<CR>",
		opts = { desc = "Navigate down" },
	},
	{
		mode = "n",
		lhs = "<C-k>",
		rhs = "<cmd>TmuxNavigateUp<CR>",
		opts = { desc = "Navigate up" },
	},
	{
		mode = "n",
		lhs = "<C-l>",
		rhs = "<cmd>TmuxNavigateRight<CR>",
		opts = { desc = "Navigate right" },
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
