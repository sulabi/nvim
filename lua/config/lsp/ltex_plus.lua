---@type vim.lsp.Config
return {
	settings = {
		ltex = {
			language = "en-GB",
			checkFrequency = "edit",
			diagnosticSeverity = "information",

			additionalRules = {
				enablePickyRules = false,
				motherTongue = "en-GB",
			},
		},
	},
}
