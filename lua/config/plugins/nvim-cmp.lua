local function expand_snippet(args)
	vim.snippet.expand(args.body)
end

local function configure()
	local cmp = require("cmp")
	local lspkind = require("lspkind")

	return {
		snippet = {
			expand = expand_snippet,
		},

		completion = {
			completeopt = "menu,menuone,noinsert",
		},

		preselect = cmp.PreselectMode.Item,

		window = {
			completion = cmp.config.window.bordered({
				border = "rounded",
				side_padding = 1,
				scrollbar = true,
			}),

			documentation = cmp.config.window.bordered({
				border = "rounded",
				max_width = 70,
				max_height = 20,
			}),
		},

		formatting = {
			format = lspkind.cmp_format({
				mode = "symbol_text",
				maxwidth = 50,
				ellipsis_char = "...",

				menu = {
					nvim_lsp = "[LSP]",
					buffer = "[Buf]",
					path = "[Path]",
				},
			}),
		},

		mapping = {
			["<C-Space>"] = cmp.mapping.complete(),
			["<C-e>"] = cmp.mapping.abort(),

			["<C-j>"] = cmp.mapping.select_next_item(),
			["<C-k>"] = cmp.mapping.select_prev_item(),

			["<Down>"] = cmp.mapping.select_next_item(),
			["<Up>"] = cmp.mapping.select_prev_item(),

			["<C-h>"] = cmp.mapping.scroll_docs(-4),
			["<C-l>"] = cmp.mapping.scroll_docs(4),

			["<CR>"] = cmp.mapping.confirm({
				select = true,
			}),
		},

		sources = cmp.config.sources({
			{ name = "nvim_lsp" },
			{ name = "path" },
		}, {
			{ name = "buffer", keyword_length = 3 },
		}),
	}
end

local function setup_cmdline()
	local cmp = require("cmp")

	local mapping = cmp.mapping.preset.cmdline({
		["<C-j>"] = cmp.mapping(cmp.mapping.select_next_item(), { "c" }),

		["<C-k>"] = cmp.mapping(cmp.mapping.select_prev_item(), { "c" }),

		["<C-Space>"] = cmp.mapping(cmp.mapping.complete(), { "c" }),

		["<C-e>"] = cmp.mapping(cmp.mapping.abort(), { "c" }),
	})

	cmp.setup.cmdline({ "/", "?" }, {
		mapping = mapping,

		sources = {
			{ name = "buffer" },
		},
	})

	cmp.setup.cmdline(":", {
		mapping = mapping,

		sources = cmp.config.sources({
			{ name = "path" },
		}, {
			{ name = "cmdline" },
		}),

		matching = {
			disallow_symbol_nonprefix_matching = false,
		},
	})
end

local function setup(_, opts)
	require("cmp").setup(opts)
	setup_cmdline()
end

return {
	"hrsh7th/nvim-cmp",

	lazy = false,

	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-cmdline",
		"onsails/lspkind.nvim",
	},

	opts = configure,
	config = setup,
}
