local Fs = require("utils.fs")

---@class PluginLoader
local PluginLoader = {}

local repository = "https://github.com/folke/lazy.nvim.git"
local path = Fs.join(vim.fn.stdpath("data"), "lazy", "lazy.nvim")

--- Installs and initialises the plugin backend
function PluginLoader.bootstrap()
	if not Fs.is_dir(path) then
		local output = vim.fn.system({
			"git",
			"clone",
			repository,
			path,
		})

		if vim.v.shell_error ~= 0 then
			error("Failed to install lazy.nvim:\n" .. output)
		end
	end

	vim.opt.runtimepath:prepend(path)
end

--- Registers plugin specifications
---@param manager Manager
---@param configs table<string, table>
function PluginLoader.register(manager, configs)
	for id, config in pairs(configs) do
		assert(manager:add(id, config), "Duplicate plugin: " .. id)
	end
end

--- Applies registered plugin specifications
---@param manager Manager
function PluginLoader.apply(manager)
	local specs = {}

	for _, config in pairs(manager:entries()) do
		specs[#specs + 1] = vim.deepcopy(config)
	end

	require("lazy").setup(specs, {
		install = {
			missing = true,
		},

		ui = {
			border = "rounded",
		},

		checker = {
			enabled = false,
		},

		change_detection = {
			enabled = true,
			notify = false,
		},
	})
end

--- Returns configured plugins
---@param manager Manager
---@return table
function PluginLoader.configured(manager)
	return vim.deepcopy(manager:entries())
end

--- Returns plugins known to the backend
---@return table
function PluginLoader.runtime()
	local plugins = {}

	for _, plugin in ipairs(require("lazy").plugins()) do
		plugins[plugin.name] = {
			name = plugin.name,
			url = plugin.url,
			dir = plugin.dir,
			installed = Fs.is_dir(plugin.dir),
		}
	end

	return plugins
end

return PluginLoader
