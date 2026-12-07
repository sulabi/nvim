package.path = "./lua/?.lua;./lua/?/init.lua;" .. package.path

local passed = 0
local failed = 0

local files = assert(io.popen("find tests -type f -name '*_spec.lua' | sort"))

for file in files:lines() do
	local ok, err = pcall(dofile, file)

	if ok then
		passed = passed + 1
		print("PASS: " .. file)
	else
		failed = failed + 1
		print("FAIL: " .. file)
		print(err)
	end
end

files:close()

print(string.format("\n%d passed, %d failed", passed, failed))
os.exit(failed == 0 and 0 or 1)
