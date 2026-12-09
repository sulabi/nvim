local function init()
	vim.g.tmux_navigator_no_mappings = 1
end

return {
	"christoomey/vim-tmux-navigator",

	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
		"TmuxNavigatorProcessList",
	},

	init = init,
}
