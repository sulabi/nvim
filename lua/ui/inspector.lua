local Registry = require("core.registry")

---@class Inspector
local Inspector = {}

--- Displays all registered components
function Inspector.list()
	local entries = {}

	for _, id in ipairs(Registry.keys()) do
		local entry = Registry.get(id)

		if entry then
			entries[id] = {
				name = entry.name,
				description = entry.description,
				sources = Registry.sources(id),
			}
		end
	end

	vim.print(entries)
end

--- Displays information about a registered component
---@param id string
---@param source? RegistrySource
function Inspector.inspect(id, source)
	vim.print(Registry.inspect(id, source))
end

--- Completes inspector command arguments
---@param arglead string
---@param cmdline string
---@param cursorpos integer
---@return string[]
local function complete(arglead, cmdline, cursorpos)
	local prefix = cmdline:sub(1, cursorpos)
	local args = vim.split(prefix, "%s+")
	local candidates = {}

	if #args == 2 then
		candidates = Registry.keys()
	elseif #args == 3 and Registry.contains(args[2]) then
		candidates = Registry.sources(args[2])
	end

	candidates = vim.tbl_filter(function(value)
		return vim.startswith(value, arglead)
	end, candidates)

	table.sort(candidates)

	return candidates
end

-- Lifecycle methods

--- Initialises the inspector
function Inspector.setup()
	vim.api.nvim_create_user_command("Inspect", function(opts)
		local id = opts.fargs[1]
		local source = opts.fargs[2]

		if #opts.fargs > 2 then
			error("Usage: Inspect [component] [source]")
		end

		if not id then
			Inspector.list()
			return
		end

		if source ~= nil and source ~= "configured" and source ~= "runtime" then
			error("Invalid inspection source: " .. source)
		end

		Inspector.inspect(id, source)
	end, {
		nargs = "*",
		complete = complete,
		desc = "Inspect registered framework components",
	})
end

return Inspector
