---@alias ManagerAction "add"|"update"|"remove"|"clear"

---@class ManagerEvent
---@field action ManagerAction
---@field id? string
---@field old_value? any
---@field new_value? any

local Observable = require("core.observable")

---@class Manager
---@field private _name string
---@field private _entries table
---@field private _observable Observable
local Manager = {}
Manager.__index = Manager

function Manager.new(name)
	local self = setmetatable({}, Manager)

	self._name = name
	self._entries = {}
	self._observable = Observable.new()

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

	self:_notify({
		action = "add",
		id = id,
		new_value = value,
	})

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

	local old_value = self._entries[id]

	self._entries[id] = value

	self:_notify({
		action = "update",
		id = id,
		old_value = old_value,
		new_value = value,
	})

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

	local old_value = self._entries[id]

	self._entries[id] = nil

	self:_notify({
		action = "remove",
		id = id,
		old_value = old_value,
	})

	return true
end

--- Clears all the entries
---@return boolean cleared
function Manager.clear(self)
	if self:is_empty() then
		return true
	end

	local old_entries = self._entries
	self._entries = {}

	self:_notify({
		action = "clear",
		old_value = old_entries,
	})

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

-- observable methods

--- Subscribe to changes in the manger
---@param callback fun(event: ManagerEvent)
---@return function unsubscribe
function Manager.subscribe(self, callback)
	return self._observable:subscribe(callback)
end

--- Notifies subscribers of a state change
---@private
---@param event ManagerEvent
function Manager._notify(self, event)
	self._observable:emit(event)
end

return Manager
