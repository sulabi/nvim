---@class TreesitterConfig
---@field ensure_installed string[]
---@field auto_install boolean
---@field sync_lsp boolean
---@field highlight boolean

---@type TreesitterConfig
return {
	ensure_installed = {
		"lua",
		"vim",
		"vimdoc",
		"query",
		"markdown",
		"markdown_inline",
		"json",
		"yaml",
		"bash",
	},

	auto_install = true,
	sync_lsp = true,
	highlight = true,
}
