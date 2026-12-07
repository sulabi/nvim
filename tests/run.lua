package.path = "./lua/?.lua;./lua/?/init.lua;" .. package.path

local Fs = require("utils.fs")
local Source = require("utils.source")

local directory = Source.get_dir()

local entries, err = Fs.read_dir(directory, function(entry)
    return entry.type == "file"
        and entry.name:match("_spec%.lua$") ~= nil
end)

assert(entries, err)

local passed = 0
local failed = 0

for _, entry in ipairs(entries) do
    local ok, result = xpcall(function()
        dofile(entry.path)
    end, debug.traceback)

    if ok then
        passed = passed + 1
        print("[PASS] " .. entry.name)
    else
        failed = failed + 1
        print("[FAIL] " .. entry.name)
        print(result)
    end
end

print(string.format(
    "\n%d passed, %d failed",
    passed,
    failed
))

os.exit(failed > 0 and 1 or 0)
