local OptionsLoader = {}

---@type table<string, any>
local configured = {}

--- Sets nvim opt
---@param options table<string, any>
function OptionsLoader.apply(options)
	for name, value in pairs(options) do
		vim.opt[name] = value
		configured[name] = vim.deepcopy(value)
	end
end

--- Gets configured nvim opts
---@return table<string, any>
function OptionsLoader.configured()
	return vim.deepcopy(configured)
end

--- Gets active nvim opts
---@return table<string, any>
function OptionsLoader.runtime()
	local options = {}

	for name in pairs(configured) do
		options[name] = vim.api.nvim_get_option_value(name, {})
	end

	return options
end

return OptionsLoader
