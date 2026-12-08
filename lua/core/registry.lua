local Manager = require("core.manager")

---@alias RegistrySource "configured"|"runtime"

---@class RegistryEntry
---@field name string
---@field description? string
---@field configured? fun(): table
---@field runtime? fun(): table

---@class Registry
local Registry = {}

---@type Manager
local registry = Manager.new("registry")

--- Registers an inspectable component
---@param id string
---@param entry RegistryEntry
---@return boolean
function Registry.register(id, entry)
	assert(type(entry) == "table", "Expected a registry entry")
	assert(type(entry.name) == "string", "Expected an entry name")

	assert(entry.configured == nil or type(entry.configured) == "function", "Expected a configured getter")

	assert(entry.runtime == nil or type(entry.runtime) == "function", "Expected a runtime getter")

	assert(entry.configured or entry.runtime, "Expected at least one getter")

	return registry:add(id, entry)
end

--- Unregisters a component
---@param id string
---@return boolean
function Registry.unregister(id)
	return registry:remove(id)
end

--- Removes all registered components
function Registry.clear()
	registry:clear()
end

-- query methods

--- Retrieves a registered component
---@param id string
---@return RegistryEntry|nil
function Registry.get(id)
	return registry:get(id)
end

--- Checks whether a component is registered
---@param id string
---@return boolean
function Registry.contains(id)
	return registry:contains(id)
end

--- Retrieves all registered components
---@return table<string, RegistryEntry>
function Registry.entries()
	return registry:entries()
end

--- Retrieves all registered component IDs
---@return string[]
function Registry.keys()
	return registry:keys()
end

--- Returns the number of registered components
---@return integer
function Registry.count()
	return registry:count()
end

--- Checks whether the registry is empty
---@return boolean
function Registry.is_empty()
	return registry:is_empty()
end

--- Retrieves the supported sources of a component
---@param id string
---@return RegistrySource[]
function Registry.sources(id)
	local entry = Registry.get(id)

	assert(entry, "Unknown registry entry: " .. id)

	local sources = {}

	if entry.configured then
		sources[#sources + 1] = "configured"
	end

	if entry.runtime then
		sources[#sources + 1] = "runtime"
	end

	return sources
end

-- inspection methods

--- Retrieves information from a registered component
---@param id string
---@param source? RegistrySource
---@return table
function Registry.inspect(id, source)
	local entry = Registry.get(id)

	assert(entry, "Unknown registry entry: " .. id)

	source = source or (entry.runtime and "runtime" or "configured")

	assert(source == "configured" or source == "runtime", "Invalid registry source")

	local getter = entry[source]

	assert(type(getter) == "function", string.format("Registry entry '%s' does not support '%s'", id, source))

	return getter()
end

-- observer methods

--- Subscribes to registry changes
---@param callback fun(event: ManagerEvent)
---@return function unsubscribe
function Registry.subscribe(callback)
	return registry:subscribe(callback)
end

return Registry
