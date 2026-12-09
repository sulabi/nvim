---@type vim.lsp.Config
return {
	settings = {
		texlab = {
			build = {
				executable = "latexmk",

				args = {
					"-pdf",
					"-interaction=nonstopmode",
					"-synctex=1",
					"-file-line-error",
					"%f",
				},

				onSave = false,
				forwardSearchAfter = false,
			},

			forwardSearch = {
				executable = "zathura",

				args = {
					"--synctex-forward",
					"%l:1:%f",
					"%p",
				},
			},

			chktex = {
				onOpenAndSave = true,
				onEdit = true,
			},

			diagnosticsDelay = 300,

			latexFormatter = "latexindent",
			bibtexFormatter = "texlab",
			formatterLineLength = 80,

			latexindent = {
				modifyLineBreaks = false,
			},

			inlayHints = {
				labelDefinitions = true,
				labelReferences = true,
				maxLength = 40,
			},

			experimental = {
				followPackageLinks = true,
			},
		},
	},
}
