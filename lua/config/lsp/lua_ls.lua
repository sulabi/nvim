local lua_ls = {
	cmd = { "lua-language-server" },

	filetypes = { "lua" },

	root_markers = {
		".luarc.json",
		".luarc.jsonc",
		".git",
	},

	on_init = function(client)
		local folders = client.workspace_folders

		if folders and folders[1] then
			local path = folders[1].name

			if path ~= vim.fn.stdpath("config")
				and (
					vim.uv.fs_stat(path .. "/.luarc.json")
					or vim.uv.fs_stat(path .. "/.luarc.jsonc")
				)
			then
				return
			end
		end

		client.config.settings.Lua = vim.tbl_deep_extend(
			"force",
			client.config.settings.Lua,
			{
				runtime = {
					version = "LuaJIT",
					path = {
						"lua/?.lua",
						"lua/?/init.lua",
					},
				},

				diagnostics = {
					globals = { "vim" },
				},

				workspace = {
					checkThirdParty = false,
					library = {
						vim.env.VIMRUNTIME,
					},
				},

				telemetry = {
					enable = false,
				},
			}
		)
	end,

	settings = {
		Lua = {},
	},
}

return lua_ls
