---@class FsEntry
---@field name string
---@field path string
---@field type string

local uv = vim.uv
local Fs = {}

-- path methods

--- Concatenates partial paths
---@param ... string
---@return string
function Fs.join(...)
	return vim.fs.joinpath(...)
end

--- Checks if path exists
---@param path string
---@return boolean
function Fs.exists(path)
	return uv.fs_stat(path) ~= nil
end

--- Checks if path is file
---@param path string
---@return boolean
function Fs.is_file(path)
	local stat = uv.fs_stat(path)

	return stat ~= nil and stat.type == "file"
end

--- Checks if path is dir
---@param path string
---@return boolean
function Fs.is_dir(path)
	local stat = uv.fs_stat(path)

	return stat ~= nil and stat.type == "directory"
end

-- dir methods

--- Reads and optionally filters directory entries
---@param path string
---@param predicate? fun(entry: FsEntry): boolean
---@return FsEntry[]|nil entries
---@return string|nil error
function Fs.read_dir(path, predicate)
	local handle, err = uv.fs_scandir(path)

	if not handle then
		return nil, err
	end

	local entries = {}

	while true do
		local name, kind = uv.fs_scandir_next(handle)

		if not name then
			break
		end

		local entry = {
			name = name,
			path = Fs.join(path, name),
			type = kind or "unknown",
		}

		if not predicate or predicate(entry) then
			entries[#entries + 1] = entry
		end
	end

	table.sort(entries, function(a, b)
		return a.name < b.name
	end)

	return entries
end

--- Returns the parent directory of a path
---@param path string
---@return string
function Fs.dirname(path)
    return vim.fs.dirname(path)
end

--- Returns the final component of a path
---@param path string
---@return string
function Fs.basename(path)
    return vim.fs.basename(path)
end

--- Returns a normalised absolute path
---@param path string
---@return string
function Fs.absolute(path)
    return vim.fs.normalize(
        vim.fn.fnamemodify(path, ":p")
    )
end

return Fs
