local Fs = require("utils.fs")

local directory = Fs.join(vim.fn.stdpath("config"), "lua", "config", "lsp")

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

-- Configuration generation

--- Returns the configuration path for a server
---@param name string
---@return string
function LspLoader.get_config_path(name)
	assert(name:match("^[%w_-]+$") and name ~= "init", "Invalid server name: " .. name)

	return Fs.join(directory, name .. ".lua")
end

--- Checks whether a server configuration exists
---@param name string
---@return boolean
function LspLoader.has_config(name)
	return Fs.is_file(LspLoader.get_config_path(name))
end

--- Generates a missing server configuration
---@param name string
---@return boolean created
function LspLoader.generate_config(name)
	local path = LspLoader.get_config_path(name)

	if Fs.exists(path) then
		return false
	end

	vim.fn.mkdir(directory, "p")

	local content = table.concat({
		"--- Language server: " .. name,
		"---@type vim.lsp.Config",
		"return {",
		"    settings = {},",
		"}",
		"",
	}, "\n")

	local file, err = vim.uv.fs_open(path, "wx", 420)

	assert(file, err)

	local written, write_err = vim.uv.fs_write(file, content, 0)

	vim.uv.fs_close(file)

	assert(written == #content, write_err or "Incomplete write")

	return true
end

--- Registers and enables a language server dynamically
---@param manager Manager
---@param name string
---@param config vim.lsp.Config
---@return boolean activated
function LspLoader.activate(manager, name, config)
	if manager:contains(name) then
		return false
	end

	LspLoader.enable(name, config)

	assert(manager:add(name, config), "Failed to register language server: " .. name)

	return true
end

--- Configures shared language server defaults
---@param config vim.lsp.Config
function LspLoader.configure(config)
	vim.lsp.config("*", config)
end

return LspLoader
