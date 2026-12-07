local Observable = require("observable")

local observable = Observable.new()

assert(observable:count() == 0)

-- subscribe

local received = nil

local unsubscribe = observable:subscribe(function(value)
    received = value
end)

assert(observable:count() == 1)

-- emit

observable:emit("hello")

assert(received == "hello")

-- unsubscribe

unsubscribe()

assert(observable:count() == 0)

observable:emit("world")

assert(received == "hello")

-- idempotent unsubscribe

unsubscribe()

assert(observable:count() == 0)

-- multiple subscribers

local calls = 0

local callback = function()
    calls = calls + 1
end

local first = observable:subscribe(callback)
observable:subscribe(callback)

observable:emit()

assert(calls == 2)

first()

observable:emit()

assert(calls == 3)

-- clear

observable:clear()

assert(observable:count() == 0)

-- old unsubscribe must not affect new subscriptions

local old = observable:subscribe(callback)

observable:clear()
observable:subscribe(callback)

old()

assert(observable:count() == 1)

-- subscribe during emission

observable:clear()

local late_calls = 0

observable:subscribe(function()
    observable:subscribe(function()
        late_calls = late_calls + 1
    end)
end)

observable:emit()

assert(late_calls == 0)

observable:emit()

assert(late_calls == 1)

print("All Observable tests passed!")
