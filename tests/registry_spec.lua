local Registry = require("core.registry")

-- Test helpers

local function reset()
    Registry.clear()
end

local function create_entry()
    return {
        name = "Test",
        description = "Test registry entry",
        configured = function()
            return { enabled = true }
        end,
        runtime = function()
            return { active = true }
        end,
    }
end

-- Registration tests

reset()

assert(Registry.is_empty())
assert(Registry.count() == 0)

assert(Registry.register("test", create_entry()))
assert(Registry.contains("test"))
assert(Registry.count() == 1)
assert(not Registry.is_empty())

-- Duplicate registration

assert(not Registry.register("test", create_entry()))
assert(Registry.count() == 1)

-- Query tests

local entry = Registry.get("test")

assert(entry ~= nil)
assert(entry.name == "Test")
assert(Registry.get("unknown") == nil)
assert(not Registry.contains("unknown"))

local keys = Registry.keys()

assert(#keys == 1)
assert(keys[1] == "test")

local entries = Registry.entries()

assert(entries.test ~= nil)
assert(entries.test.name == "Test")

-- Source discovery tests

local sources = Registry.sources("test")

assert(#sources == 2)
assert(vim.tbl_contains(sources, "configured"))
assert(vim.tbl_contains(sources, "runtime"))

-- Inspection tests

local configured = Registry.inspect("test", "configured")
local runtime = Registry.inspect("test", "runtime")

assert(configured.enabled == true)
assert(runtime.active == true)

-- Default source tests

assert(Registry.inspect("test").active == true)

Registry.register("configured_only", {
    name = "Configured Only",
    configured = function()
        return { value = 42 }
    end,
})

assert(Registry.inspect("configured_only").value == 42)
assert(#Registry.sources("configured_only") == 1)

-- Runtime-only entry tests

Registry.register("runtime_only", {
    name = "Runtime Only",
    runtime = function()
        return { running = true }
    end,
})

assert(Registry.inspect("runtime_only").running == true)
assert(#Registry.sources("runtime_only") == 1)

-- Lazy evaluation tests

local value = 1

Registry.register("dynamic", {
    name = "Dynamic",
    runtime = function()
        return { value = value }
    end,
})

assert(Registry.inspect("dynamic").value == 1)

value = 2

assert(Registry.inspect("dynamic").value == 2)

-- Invalid entry tests

assert(not pcall(Registry.register, "invalid", {
    name = "Invalid",
}))

assert(not Registry.contains("invalid"))

-- Invalid inspection tests

assert(not pcall(Registry.inspect, "unknown"))

assert(not pcall(
    Registry.inspect,
    "configured_only",
    "runtime"
))

assert(not pcall(
    Registry.inspect,
    "runtime_only",
    "configured"
))

-- Unregistration tests

assert(Registry.unregister("test"))
assert(not Registry.contains("test"))
assert(not Registry.unregister("test"))

-- Observable tests

reset()

---@type ManagerEvent[]
local events = {}

local unsubscribe = Registry.subscribe(function(event)
    events[#events + 1] = event
end)

Registry.register("observable", create_entry())

assert(#events == 1)
assert(events[1].action == "add")
assert(events[1].id == "observable")

Registry.unregister("observable")

assert(#events == 2)
assert(events[2].action == "remove")

-- Unsubscription tests

unsubscribe()

Registry.register("another", create_entry())

assert(#events == 2)

-- Clear tests

Registry.clear()

assert(Registry.is_empty())
assert(Registry.count() == 0)
assert(#Registry.keys() == 0)
