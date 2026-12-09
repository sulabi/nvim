local Registry = require("core.registry")

local OptionsLoader = require("loaders.options")
local KeymapsLoader = require("loaders.keymaps")
local DiagnosticsLoader = require("loaders.diagnostics")
local LspLoader = require("loaders.lsp")
local PluginLoader = require("loaders.plugins")
local MasonLoader = require("loaders.mason")
local TreesitterLoader = require("loaders.treesitter")

local LspManager = require("managers.lsp")
local PluginManager = require("managers.plugins")

local UI = require("ui")

---@class Core
local Core = {}

-- Configuration methods

local function setup_options()
	OptionsLoader.apply(require("config.options"))

	Registry.register("options", {
		name = "Options",
		description = "Neovim editor options",
		configured = OptionsLoader.configured,
		runtime = OptionsLoader.runtime,
	})
end

local function setup_keymaps()
	KeymapsLoader.apply(require("config.keymaps"))

	Registry.register("keymaps", {
		name = "Keymaps",
		description = "Neovim keyboard mappings",
		configured = KeymapsLoader.configured,
		runtime = KeymapsLoader.runtime,
	})
end

local function setup_diagnostics()
	local config = require("config.diagnostics")

	DiagnosticsLoader.apply(config)

	Registry.register("diagnostics", {
		name = "Diagnostics",
		description = "Diagnostic configuration and messages",
		configured = function()
			return vim.deepcopy(config)
		end,
		runtime = function()
			return vim.diagnostic.get(0)
		end,
	})
end

local setup_lsp
do
	local manager = LspManager.new()

	--- Activates an installed language server
	---@param server string
	local function activate(server)
		local created = LspLoader.generate_config(server)

		if manager:contains(server) then
			local config = manager:get(server)

			LspLoader.enable(server, config)
		else
			local config = require("config.lsp." .. server)

			LspLoader.activate(manager, server, config)
		end

		if created then
			vim.notify("Generated LSP configuration: " .. server, vim.log.levels.INFO)
		end
	end

	--- Safely activates an installed language server
	---@param server string
	local function safe_activate(server)
		local ok, err = pcall(activate, server)

		if not ok then
			vim.notify("Failed to activate " .. server .. ":\n" .. tostring(err), vim.log.levels.ERROR)
		end
	end

	--- Synchronises installed language servers
	local function sync()
		for _, server in ipairs(MasonLoader.installed_servers()) do
			safe_activate(server)
		end
	end

	--- Returns registered language server configurations
	---@return table
	local function configured()
		return LspLoader.configured(manager)
	end

	--- Observes changes to registered language servers
	---@param event ManagerEvent
	local function on_lsp_change(event)
		if event.action == "add" or event.action == "update" then
			if event.id then
				TreesitterLoader.sync_server(event.id)
			end
		end
	end

	--- Initialises language server management
	function setup_lsp()
		LspLoader.configure({
			capabilities = require("cmp_nvim_lsp").default_capabilities(),
		})

		LspLoader.register(manager, require("config.lsp"))
		LspLoader.apply(manager)

		-- Synchronise existing language servers
		for _, server in ipairs(manager:keys()) do
			TreesitterLoader.sync_server(server)
		end

		-- Observe dynamically registered language servers
		manager:subscribe(on_lsp_change)

		Registry.register("lsp", {
			name = "Language Servers",
			description = "Configured and active language servers",
			configured = configured,
			runtime = LspLoader.runtime,
		})

		MasonLoader.on_install(sync)

		sync()

		MasonLoader.refresh(sync)

		vim.api.nvim_create_user_command("LspSync", sync, {
			desc = "Synchronise Mason language servers",
		})
	end
end

-- Runtime registration methods

local function setup_registers()
	Registry.register("registers", {
		name = "Registers",
		description = "Neovim register contents",
		runtime = function()
			local registers = {}
			local names = '"0123456789abcdefghijklmnopqrstuvwxyz-+*'

			for name in string.gmatch(names, ".") do
				local info = vim.fn.getreginfo(name)

				if info.regcontents and #info.regcontents > 0 then
					registers[name] = info
				end
			end

			return registers
		end,
	})
end

local function setup_plugins()
	local manager = PluginManager.new()

	PluginLoader.bootstrap()

	PluginLoader.register(manager, require("config.plugins"))

	PluginLoader.apply(manager)

	Registry.register("plugins", {
		name = "Plugins",
		description = "Configured and installed plugins",
		configured = function()
			return PluginLoader.configured(manager)
		end,
		runtime = PluginLoader.runtime,
	})
end

local function setup_mason()
	Registry.register("mason", {
		name = "Mason",
		description = "Installed development tools",
		runtime = MasonLoader.runtime,
	})
end

local function setup_treesitter()
	TreesitterLoader.apply(require("config.treesitter"))

	Registry.register("treesitter", {
		name = "Tree-sitter",
		description = "Syntax parsers and highlighting",
		configured = TreesitterLoader.configured,
		runtime = TreesitterLoader.runtime,
	})
end

-- Lifecycle methods

--- Initialises the framework
function Core.setup()
	setup_options()
	setup_keymaps()
	setup_diagnostics()

	setup_plugins()
	setup_treesitter()
	setup_mason()
	setup_lsp()

	setup_registers()

	UI.setup()
end

return Core
