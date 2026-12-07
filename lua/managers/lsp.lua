local Manager = require("core.manager")

local LspManager = {}

---@return Manager
function LspManager.new()
	return Manager.new("lsp")
end

return LspManager
