local show_dotfiles = true

local function filter_show()
	return true
end

local function filter_hide(entry)
	return not vim.startswith(entry.name, ".")
end

local function toggle_dotfiles()
	show_dotfiles = not show_dotfiles

	require("mini.files").refresh({
		content = {
			filter = show_dotfiles and filter_show or filter_hide,
		},
	})
end

local function set_cwd()
	local entry = require("mini.files").get_fs_entry()

	if not entry then
		return
	end

	local directory = entry.fs_type == "directory" and entry.path or vim.fs.dirname(entry.path)

	if directory then
		vim.fn.chdir(directory)
		vim.notify("Working directory: " .. directory)
	end
end

local function open_split(direction)
	local files = require("mini.files")
	local state = files.get_explorer_state()

	if not state then
		return
	end

	local target = state.target_window

	if not target or not vim.api.nvim_win_is_valid(target) then
		return
	end

	local window = vim.api.nvim_win_call(target, function()
		vim.cmd("belowright " .. direction .. "split")
		return vim.api.nvim_get_current_win()
	end)

	files.set_target_window(window)
	files.go_in({ close_on_file = true })
end

local function open_horizontal()
	open_split("")
end

local function open_vertical()
	open_split("vertical ")
end

local function configure_buffer(args)
	local buffer = args.data.buf_id

	local mappings = {
		{ "g.", toggle_dotfiles, "Toggle hidden files" },
		{ "gc", set_cwd, "Set working directory" },
		{ "<C-s>", open_horizontal, "Open horizontal split" },
		{ "<C-v>", open_vertical, "Open vertical split" },
	}

	for _, mapping in ipairs(mappings) do
		vim.keymap.set("n", mapping[1], mapping[2], {
			buffer = buffer,
			silent = true,
			desc = mapping[3],
		})
	end

	vim.bo[buffer].buflisted = false
end

local function setup_autocmds()
	local group = vim.api.nvim_create_augroup("MiniFiles", {
		clear = true,
	})

	vim.api.nvim_create_autocmd("User", {
		group = group,
		pattern = "MiniFilesBufferCreate",
		callback = configure_buffer,
	})
end

local function setup(_, opts)
	require("mini.files").setup(opts)
	setup_autocmds()
end

return {
	"nvim-mini/mini.files",

	lazy = false,

	opts = {
		content = {
			filter = filter_show,
		},

		windows = {
			preview = true,
			width_focus = 30,
			width_preview = 30,
		},

		options = {
			permanent_delete = false,
			use_as_default_explorer = true,
		},
	},

	config = setup,
}
