---@class Observable
---@field private _listeners table<integer, function>
---@field private _next_id integer
local Observable = {}
Observable.__index = Observable

function Observable.new()
	local self = setmetatable({}, Observable)

	self._listeners = {}
	self._next_id = 0

	return self
end

--- Registers a callback and returns an unsubscribe function
---@param callback function
---return function unsubscribe
function Observable.subscribe(self, callback)
	assert(type(callback) == "function", "Needs a function")

	local id = self._next_id + 1
	self._next_id = id

	self._listeners[id] = callback

	local unsubscribe = self._unsubscribe
	return function()
		unsubscribe(self, id)
	end
end

--- Removes the listener by subscription id
---@private
---@param id integer
function Observable._unsubscribe(self, id)
	self._listeners[id] = nil
end

--- Notifies all active subscribers
---@param ... any
function Observable.emit(self, ...)
	local snapshot = {}

	for id, callback in pairs(self._listeners) do
		snapshot[id] = callback
	end

	for id, callback in pairs(snapshot) do
		if self._listeners[id] == callback then
			callback(...)
		end
	end
end

--- Clears all listeners
function Observable.clear(self)
	self._listeners = {}
end

--- Returns the amount of listeners
---@return integer count
function Observable.count(self)
	local count = 0

	for _ in pairs(self._listeners) do
		count = count + 1
	end

	return count
end

return Observable
