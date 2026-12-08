local KeymapsLoader = {}

---@type Keymap[]
local configured = {}

--- Set a configured keymap
---@param keymaps Keymap[]
function KeymapsLoader.apply(keymaps)
	for _, keymap in ipairs(keymaps) do
		vim.keymap.set(keymap.mode, keymap.lhs, keymap.rhs, keymap.opts)

		configured[#configured + 1] = vim.deepcopy(keymap)
	end
end

--- Gets all the configured keymaps
---@return Keymap[]
function KeymapsLoader.configured()
	return vim.deepcopy(configured)
end

--- Gets all the active keymaps
function KeymapsLoader.runtime()
	local mappings = {}

	local modes = {
		"n",
		"i",
		"v",
		"x",
		"s",
		"o",
		"c",
		"t",
		"l",
	}

	for _, mode in ipairs(modes) do
		mappings[mode] = {
			global = vim.api.nvim_get_keymap(mode),
			buffer = vim.api.nvim_buf_get_keymap(0, mode),
		}
	end

	return mappings
end

return KeymapsLoader
