local Manager = require("core.manager")

---@class PluginManager
local PluginManager = {}

--- Creates a plugin manager
---@return Manager
function PluginManager.new()
	return Manager.new("Plugins")
end

return PluginManager
