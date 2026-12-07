---@class Keymap
---@field mode string|string[]
---@field lhs string
---@field rhs string|function
---@field opts? vim.keymap.set.Opts

---@type Keymap[]
return {
    {
        mode = "i",
        lhs = "jk",
        rhs = "<ESC>",
        opts = {
            desc = "Exit insert mode",
        },
    },
    {
        mode = "i",
        lhs = "qq",
        rhs = "\\",
        opts = {
            desc = "Insert backslash",
        },
    },
    {
        mode = "i",
        lhs = "QQ",
        rhs = "|",
        opts = {
            desc = "Insert pipe",
        },
    },
}
