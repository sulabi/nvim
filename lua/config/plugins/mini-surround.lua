return {
	"nvim-mini/mini.surround",

	event = "VeryLazy",

	opts = {
		n_lines = 20,

		mappings = {
			add = "sa",
			delete = "sd",
			find = "sf",
			find_left = "sF",
			highlight = "sh",
			replace = "sr",

			suffix_last = "l",
			suffix_next = "n",
		},
	},
}
