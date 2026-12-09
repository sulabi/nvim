local Registry = require("core.registry")

local OptionsLoader = require("loaders.options")
local KeymapsLoader = require("loaders.keymaps")
local DiagnosticsLoader = require("loaders.diagnostics")

local LspManager = require("managers.lsp")
local LspLoader = require("loaders.lsp")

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

local function setup_lsp()
	local manager = LspManager.new()

	LspLoader.register(manager, require("config.lsp"))
	LspLoader.apply(manager)

	Registry.register("lsp", {
		name = "Language Servers",
		description = "Configured and active language servers",
		configured = function()
			return LspLoader.configured(manager)
		end,
		runtime = LspLoader.runtime,
	})
end

-- Runtime registration methods

local function setup_registers()
	Registry.register("registers", {
		name = "Registers",
		description = "Neovim register contents",
		runtime = function()
			local registers = {}
			local names = '"0123456789abcdefghijklmnopqrstuvwxyz-+*'

			for name in names:gmatch(".") do
				local info = vim.fn.getreginfo(name)

				if info.regcontents and #info.regcontents > 0 then
					registers[name] = info
				end
			end

			return registers
		end,
	})
end

-- Lifecycle methods

--- Initialises the framework
function Core.setup()
	setup_options()
	setup_keymaps()
	setup_diagnostics()
	setup_lsp()
	setup_registers()

	UI.setup()
end

return Core
