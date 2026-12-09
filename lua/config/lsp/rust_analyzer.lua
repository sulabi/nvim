--- Language server: rust_analyzer
---@type vim.lsp.Config
return {
	root_markers = {
		"Cargo.toml",
		"rust-project.json",
		".git",
	},
	settings = {
		["rust-analyzer"] = {
			cargo = {
				allFeatures = true,
			},
			checkOnSave = {
				command = "clippy",
			},
			procMacro = {
				enable = true,
			},
		},
	},
}
