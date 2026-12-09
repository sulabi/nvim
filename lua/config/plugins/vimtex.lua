local function init()
	vim.g.vimtex_view_method = "zathura"
	vim.g.vimtex_compiler_method = "latexmk"

	vim.g.vimtex_quickfix_mode = 0
	vim.g.vimtex_syntax_enabled = 1
	vim.g.vimtex_indent_enabled = 1

	vim.g.vimtex_doc_enabled = 1
	vim.g.vimtex_mappings_enabled = 1
end

return {
	"lervag/vimtex",

	lazy = false,

	init = init,
}
