local Fs = require("utils.fs")
local Source = require("utils.source")

local Modules = {}


--- Resolves a directory to a Lua module namespace
---@param directory string
---@return string
function Modules.resolve_namespace(directory)
    directory = Fs.absolute(directory):gsub("/+$", "")

    for _, runtime in ipairs(vim.api.nvim_list_runtime_paths()) do
        local root = string.gsub(Fs.absolute(
            Fs.join(runtime, "lua")
        ), "/+$", "")

        if directory == root then
            return ""
        end

        local prefix = root .. "/"

        if string.sub(directory, 1, #prefix) == prefix then
            local relative = string.sub(directory, #prefix + 1)

            return string.gsub(relative, "/", ".")
        end
    end

    error("Unable to resolve namespace: " .. directory)
end

--- Requires a module relative to the caller
---@param name string
---@param level? integer
---@return any
function Modules.relative_require(name, level)
    local directory = Source.get_dir((level or 1) + 1)
    local namespace = Modules.resolve_namespace(directory)

    name = name:gsub("^%.", "")

    if namespace == "" then
        return require(name)
    end

    return require(namespace .. "." .. name)
end


--- Discovers and loads neighbouring Lua modules
---@param predicate? fun(entry: FsEntry): boolean
---@param level? integer
---@return table<string, any>
function Modules.load_dir(predicate, level)
    local directory = Source.get_dir((level or 1) + 1)
    local namespace = Modules.resolve_namespace(directory)

    local entries, err = Fs.read_dir(directory, function(entry)
        if entry.type ~= "file"
            or entry.name == "init.lua"
            or not entry.name:match("%.lua$")
        then
            return false
        end

        return not predicate or predicate(entry)
    end)

    assert(entries, err)

    local modules = {}

    for _, entry in ipairs(entries) do
        local name = entry.name:gsub("%.lua$", "")

        local module = namespace == ""
            and name
            or namespace .. "." .. name

        modules[name] = require(module)
    end

    return modules
end

return Modules
