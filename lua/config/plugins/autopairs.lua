local function setup(_, opts)
	local autopairs = require("nvim-autopairs")
	local completion = require("nvim-autopairs.completion.cmp")
	local cmp = require("cmp")

	autopairs.setup(opts)

	cmp.event:on("confirm_done", completion.on_confirm_done())
end

return {
	"windwp/nvim-autopairs",

	event = "InsertEnter",

	dependencies = {
		"hrsh7th/nvim-cmp",
	},

	opts = {
		check_ts = true,
		enable_check_bracket_line = true,
	},

	config = setup,
}
