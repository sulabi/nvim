local Core = {}

local OptionsLoader = require("loaders.options")
local KeymapsLoader = require("loaders.keymaps")
local DiagnosticsLoader = require("loaders.diagnostics")

local LspManager = require("managers.lsp")
local LspLoader = require("loaders.lsp")

function Core.setup()
    OptionsLoader.apply(require("config.options"))
    KeymapsLoader.apply(require("config.keymaps"))
    DiagnosticsLoader.apply(require("config.diagnostics"))

    local lsp = LspManager.new()

    LspLoader.register(lsp, require("config.lsp"))
    LspLoader.apply(lsp)
end

return Core
