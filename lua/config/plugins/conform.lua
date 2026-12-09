local prettier = {
	"prettierd",
	"prettier",
	stop_after_first = true,
}

local stylua = { "stylua" }
local latexindent = { "latexindent" }

return {
	"stevearc/conform.nvim",

	cmd = { "ConformInfo" },

	opts = {
		default_format_opts = {
			lsp_format = "fallback",
			timeout_ms = 5000,
			async = false,
		},

		formatters_by_ft = {
			-- Lua
			lua = stylua,
			luau = stylua,

			-- Python
			python = { "isort", "black" },

			-- Rust
			rust = { "rustfmt" },

			-- LaTeX
			tex = latexindent,
			plaintex = latexindent,

			-- Web
			javascript = prettier,
			javascriptreact = prettier,
			typescript = prettier,
			typescriptreact = prettier,
			vue = prettier,
			html = prettier,
			css = prettier,
			scss = prettier,

			-- Data
			json = prettier,
			jsonc = prettier,
		},

		formatters = {
			prettierd = {
				env = {
					PRETTIERD_DEFAULT_CONFIG = vim.fs.joinpath(vim.fn.stdpath("config"), "prettierrc.json"),
				},
			},

			prettier = {
				append_args = {
					"--use-tabs",
					"--tab-width",
					"4",
				},
			},

			stylua = {
				append_args = {
					"--indent-width",
					"4",
					"--indent-type",
					"Tabs",
					"--collapse-simple-statement",
					"Never",
					"--quote-style",
					"AutoPreferDouble",
				},
			},
		},
	},
}
