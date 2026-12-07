local OptionsLoader = {}

--- Applies Neovim options
---@param options table<string, any>
function OptionsLoader.apply(options)
    for name, value in pairs(options) do
        vim.opt[name] = value
    end
end

return OptionsLoader
