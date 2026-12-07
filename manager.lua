--[[
Goal:
	- To create an abstract class manager for plugins, lsp, mappings, options, more.
	- Link with ui
	- Hold entries and that's it
]]

---@class Manager
---@field private _name string
---@field private _entries table
---@field private _listeners table
local Manager = {}
Manager.__index = Manager

function Manager.new(name)
	local self = setmetatable({}, Manager)
	
	self._name = name
	self._entries = {}
	self._listeners = {}

	return self
end

--- core methods

--- Registers an entry to the manager
---@param id string
---@param value any
---@return boolean success
function Manager.add(self, id, value)
	assert(type(id) == "string", "id expects a string")
	assert(type(value) ~= "nil", "value is nil")

	if self:contains(id) then
		return false
	end

	self._entries[id] = value

	return true
end

--- Checks if the entry exists by id
---@param id string
---return boolean contains
function Manager.contains(self, id)
	assert(type(id) == "string", "id expects a string")

	return self._entries[id] ~= nil
end

--- Gets the entry by id
---@param id string
---@return any|nil value
function Manager.get(self, id)
	assert(type(id) == "string", "id expects a string")

	return self._entries[id]
end

--- Updates an entry by id
---@param id string
---@param value any
---@return boolean updated
function Manager.update(self, id, value)
	assert(type(id) == "string", "id expects a string")
	assert(type(value) ~= "nil", "value is nil")

	if not self:contains(id) then
		return false
	end

	self._entries[id] = value

	return true
end

--- Removes an entry by id
---@param id string
---@return boolean removed
function Manager.remove(self, id)
	assert(type(id) == "string", "id expects a string")

	if not self:contains(id) then
		return false
	end

	self._entries[id] = nil

	return true
end


--- Clears all the entries
---@return boolean cleared
function Manager.clear(self)
	self._entries = {}

	return true
end

--- Returns a shallow copy of all the entries
---@return table<string, any> entries
function Manager.entries(self)
	local entries = {}
	for id, value in pairs(self._entries) do
		entries[id] = value
	end

	return entries
end


--- query methods

--- Returns the managers name
---@return string name
function Manager.get_name(self)
	return self._name
end


--- Returns all entry keys
---@return string[] keys
function Manager.keys(self)
	local keys = {}

	for id in pairs(self._entries) do
		keys[#keys + 1] = id
	end

	return keys
end

--- Returns the number of entries
---@return integer count
function Manager.count(self)
	local count = 0
	for _ in pairs(self._entries) do
		count = count + 1
	end

	return count
end

--- Checks if the manager has no entries
---@return boolean empty
function Manager.is_empty(self)
	return next(self._entries) == nil
end

--- Filters entries matching a predicate
---@param predicate fun(id: string, value: any): boolean
---@return table<string, any>
function Manager.filter(self, predicate)
	assert(type(predicate) == "function", "predicate must be a function")

	local filtered = {}

	for id, value in pairs(self._entries) do
		if predicate(id, value) == true then
			filtered[id] = value
		end
	end

	return filtered
end

--- Returns the first entry matching the predicate
---@param predicate fun(id: string, value: any): boolean
---@return any|nil value
---@return string|nil id
function Manager.find(self, predicate)
	assert(type(predicate) == "function", "predicate must be a function")

	for id, value in pairs(self._entries) do
		if predicate(id, value) == true then
			return value, id
		end
	end

	return nil, nil
end

return Manager
