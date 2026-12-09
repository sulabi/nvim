---@class TreesitterLoader
local TreesitterLoader = {}

---@type TreesitterConfig
local configured

---@type table<string, boolean>
local requested = {}

-- Private methods

--- Returns whether a parser is available locally
---@param language string
---@return boolean
local function has_parser(language)
	local files = vim.api.nvim_get_runtime_file("parser/" .. language .. ".*", false)

	return #files > 0
end

--- Starts highlighting for a buffer
---@param bufnr integer
---@param language string
local function highlight(bufnr, language)
	if not configured.highlight then
		return
	end

	if not vim.api.nvim_buf_is_loaded(bufnr) then
		return
	end

	if has_parser(language) then
		local ok, err = pcall(vim.treesitter.start, bufnr, language)

		if not ok then
			vim.notify(tostring(err), vim.log.levels.WARN)
		end
	end
end

-- Installation methods

--- Installs supported parsers
---@param languages string[]
function TreesitterLoader.install(languages)
	local treesitter = require("nvim-treesitter")

	local available = treesitter.get_available()
	local installed = treesitter.get_installed()

	local missing = {}

	for _, language in ipairs(languages) do
		if
			vim.tbl_contains(available, language)
			and not vim.tbl_contains(installed, language)
			and not requested[language]
		then
			requested[language] = true
			missing[#missing + 1] = language
		end
	end

	if #missing > 0 then
		treesitter.install(missing)
	end
end

--- Installs parsers corresponding to an LSP server
---@param server string
function TreesitterLoader.sync_server(server)
	if not configured.sync_lsp then
		return
	end

	local config = vim.lsp.config[server]

	if not config or not config.filetypes then
		return
	end

	local languages = {}

	for _, filetype in ipairs(config.filetypes) do
		local language = vim.treesitter.language.get_lang(filetype) or filetype

		languages[#languages + 1] = language
	end

	TreesitterLoader.install(languages)
end

-- Event handlers

--- Handles filetype detection
---@param event table
local function on_filetype(event)
	local filetype = vim.bo[event.buf].filetype

	if filetype == "" then
		return
	end

	local language = vim.treesitter.language.get_lang(filetype) or filetype

	if has_parser(language) then
		highlight(event.buf, language)
	elseif configured.auto_install then
		TreesitterLoader.install({ language })
	end
end

-- Inspection methods

--- Returns declared Tree-sitter configuration
---@return TreesitterConfig
function TreesitterLoader.configured()
	return vim.deepcopy(configured)
end

--- Returns Tree-sitter runtime information
---@return table
function TreesitterLoader.runtime()
	local treesitter = require("nvim-treesitter")

	return {
		installed = treesitter.get_installed(),
		available = treesitter.get_available(),
		requested = vim.tbl_keys(requested),
		filetype = vim.bo.filetype,
		language = vim.treesitter.language.get_lang(vim.bo.filetype),
	}
end

-- Lifecycle methods

--- Initialises Tree-sitter
---@param config TreesitterConfig
function TreesitterLoader.apply(config)
	configured = vim.deepcopy(config)

	TreesitterLoader.install(config.ensure_installed)

	local group = vim.api.nvim_create_augroup("FrameworkTreesitter", { clear = true })

	vim.api.nvim_create_autocmd("FileType", {
		group = group,
		callback = on_filetype,
		desc = "Automatically configure Tree-sitter",
	})
end

return TreesitterLoader
