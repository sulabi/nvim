local LspLoader = {}

--- Registers the lsps
---@param manager Manager
function LspLoader.apply(manager)
	for name, config in pairs(manager:entries()) do
		vim.lsp.config(name, config)
		vim.lsp.enable(name)
	end
end

return LspLoader
