return {
	"mason-org/mason-lspconfig.nvim",
	lazy = false,
	dependencies = {
		"mason-org/mason.nvim",
		"neovim/nvim-lspconfig",
	},

	opts = function()
		local configs = require("config.lsp")
		local servers = vim.tbl_keys(configs)

		table.sort(servers)

		return {
			ensure_installed = servers,
			automatic_enable = false,
		}
	end,
}
