local Manager = require("manager")

local test_manager = Manager.new("test")

-- add
assert(test_manager:add("number", true))
assert(test_manager:add("wrap", false))

-- get
assert(test_manager:get("number") == true)
assert(test_manager:get("wrap") == false)
assert(test_manager:get("unknown") == nil)

-- duplicate entries
assert(not test_manager:add("number", false))

-- contains
assert(test_manager:contains("number"))
assert(not test_manager:contains("unknown"))

-- update
assert(test_manager:update("number", false))
assert(test_manager:get("number") == false)
assert(not test_manager:update("unknown", true))

-- remove
assert(test_manager:remove("number"))
assert(not test_manager:contains("number"))
assert(not test_manager:remove("unknown"))

-- clear
test_manager:clear()
assert(next(test_manager:entries()) == nil)


-- query methods
local query = Manager.new("query")

assert(query:get_name() == "query")
assert(query:is_empty())
assert(query:count() == 0)

query:add("a", 10)
query:add("b", 20)
query:add("c", 30)

assert(not query:is_empty())
assert(query:count() == 3)
assert(#query:keys() == 3)

-- filter
local filtered = query:filter(function(id, value)
    return value >= 20
end)

assert(filtered.a == nil)
assert(filtered.b == 20)
assert(filtered.c == 30)

-- find
local value, id = query:find(function(id, value)
    return value == 20
end)

assert(value == 20)
assert(id == "b")

-- no matching entry
assert(query:find(function()
    return false
end) == nil)

-- queries must not remove entries
assert(query:count() == 3)

-- clear
query:clear()

assert(query:is_empty())
assert(query:count() == 0)

print("all tests passed")
