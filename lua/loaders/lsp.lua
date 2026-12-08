---@class LspLoader
local LspLoader = {}

---@class LspClientInfo
---@field id integer
---@field name string
---@field root_dir? string
---@field initialized boolean
---@field attached_buffers integer[]

--- Register LSP's
---@param manager Manager
---@param configs table<string, vim.lsp.Config>
function LspLoader.register(manager, configs)
	for name, config in pairs(configs) do
		assert(manager:add(name, config), "LSP already registered: " .. name)
	end
end

--- Enable LSP config
---@param name string
---@param config vim.lsp.Config
function LspLoader.enable(name, config)
	vim.lsp.config(name, config)
	vim.lsp.enable(name)
end

--- Disables an LSP
---@param name string
function LspLoader.disable(name)
	vim.lsp.enable(name, false)
end

--- Applies all registered LSP's
---@param manager Manager
function LspLoader.apply(manager)
	for name, config in pairs(manager:entries()) do
		LspLoader.enable(name, config)
	end
end

--- Get all LSP's
---@param manager Manager
---@return table<string, vim.lsp.Config>
function LspLoader.configured(manager)
	return manager:entries()
end

--- Get all running LSP information
---@return LspClientInfo[]
function LspLoader.runtime()
	local clients = {}

	for _, client in ipairs(vim.lsp.get_clients()) do
		clients[#clients + 1] = {
			id = client.id,
			name = client.name,
			root_dir = client.root_dir,
			initialized = client.initialized,
			attached_buffers = vim.deepcopy(client.attached_buffers),
		}
	end

	return clients
end

return LspLoader
