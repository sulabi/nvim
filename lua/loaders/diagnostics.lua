local DiagnosticsLoader = {}

--- Applies diagnostic display options
---@param config vim.diagnostic.Opts
function DiagnosticsLoader.apply(config)
    vim.diagnostic.config(config)
end

return DiagnosticsLoader
