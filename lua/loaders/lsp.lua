local LspLoader = {}

--- Registers the lsps
---@param manager Manager
---@param configs table<string, vim.lsp.Config>
function LspLoader.register(manager, configs)
    for name, config in pairs(configs) do
        assert(
            manager:add(name, config),
            "Failed to register LSP: " .. name
        )
    end
end

--- Enables an individual language server
---@param name string
---@param config vim.lsp.Config
function LspLoader.enable(name, config)
    vim.lsp.config(name, config)
    vim.lsp.enable(name)
end

--- Applies all registered language server configurations
---@param manager Manager
function LspLoader.apply(manager)
    for name, config in pairs(manager:entries()) do
        LspLoader.enable(name, config)
    end
end

return LspLoader
