vim.keymap.set("i", "jk", "<ESC>")
vim.keymap.set("i", "qq", "\\")
vim.keymap.set("i", "QQ", "|")

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.autoindent = true

local LspManager = require("managers.lsp")
local LspLoader = require("loaders.lsp")
local lsp_config = require("config.lsp")

local lsp = LspManager.new()

for name, config in pairs(lsp_config) do
	lsp:add(name, config)
end

LspLoader.apply(lsp)
