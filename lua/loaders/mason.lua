---@class MasonLoader
local MasonLoader = {}

--- Returns installed Mason packages
---@return string[]
function MasonLoader.installed_packages()
	return require("mason-registry").get_installed_package_names()
end

--- Returns installed language server names
---@return string[]
function MasonLoader.installed_servers()
	return require("mason-lspconfig").get_installed_servers()
end

--- Resolves a Mason package to an LSP server name
---@param package_name string
---@return string?
function MasonLoader.resolve_server(package_name)
	local mappings = require("mason-lspconfig").get_mappings()

	return mappings.package_to_lspconfig[package_name]
end

--- Observes successful language server installations
---@param callback fun(server: string)
function MasonLoader.on_install(callback)
	local registry = require("mason-registry")

	registry:on("package:install:success", vim.schedule_wrap(callback))
end

--- Refreshes Mason's package registry
---@param callback fun()
function MasonLoader.refresh(callback)
	require("mason-registry").refresh(vim.schedule_wrap(callback))
end

--- Returns installed package information
---@return table
function MasonLoader.runtime()
	return {
		packages = MasonLoader.installed_packages(),
		servers = MasonLoader.installed_servers(),
	}
end

return MasonLoader
