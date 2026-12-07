local Manager = require("manager")

local manager = Manager.new("test")
local events = {}

local unsubscribe = manager:subscribe(function(event)
    events[#events + 1] = event
end)

-- add

assert(manager:add("number", true))

assert(#events == 1)
assert(events[1].action == "add")
assert(events[1].id == "number")
assert(events[1].new_value == true)

-- update

assert(manager:update("number", false))

assert(#events == 2)
assert(events[2].action == "update")
assert(events[2].old_value == true)
assert(events[2].new_value == false)

-- remove

assert(manager:remove("number"))

assert(#events == 3)
assert(events[3].action == "remove")
assert(events[3].old_value == false)

-- failed operations

assert(not manager:remove("unknown"))
assert(not manager:update("unknown", true))

assert(#events == 3)

-- clear

manager:add("wrap", false)
manager:clear()

assert(#events == 5)
assert(events[5].action == "clear")
assert(events[5].old_value.wrap == false)

-- clear empty manager

manager:clear()

assert(#events == 5)

-- unsubscribe

unsubscribe()

manager:add("number", true)

assert(#events == 5)

-- instance isolation

local other = Manager.new("other")
local calls = 0

manager:subscribe(function()
    calls = calls + 1
end)

other:add("wrap", true)

assert(calls == 0)

-- state consistency

manager:subscribe(function(event)
    if event.action == "update" then
        assert(manager:get(event.id) == event.new_value)
    end
end)

manager:update("number", false)

print("All manager integration tests passed!")
