---@type vim.diagnostic.Opts
return {
    virtual_text = {
        prefix = "●",
        spacing = 4,
        source = "if_many",
    },

    virtual_lines = false,

    underline = true,
    signs = true,
    severity_sort = true,
    update_in_insert = false,

    float = {
        border = "rounded",
        source = "if_many",
    },
}
