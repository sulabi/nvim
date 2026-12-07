local Source = {}

-- source methods

--- Returns the source file of the caller
---@param level? integer
---@return string
function Source.get_file(level)
    local info = debug.getinfo((level or 1) + 1, "S")

    assert(info, "Unable to resolve caller")

    assert(string.sub(info.source, 1, 1) == "@", "Caller is not a file")

    return vim.fs.normalize(string.sub(info.source, 2))
end

--- Returns the source directory of the caller.
---@param level? integer
---@return string
function Source.get_dir(level)
    local file = Source.get_file((level or 1) + 1)

    return vim.fs.dirname(file)
end

return Source
