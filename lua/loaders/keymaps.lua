local KeymapsLoader = {}

--- Applies a collection of keymaps
---@param keymaps Keymap[]
function KeymapsLoader.apply(keymaps)
    for _, keymap in ipairs(keymaps) do
        vim.keymap.set(
            keymap.mode,
            keymap.lhs,
            keymap.rhs,
            keymap.opts
        )
    end
end

return KeymapsLoader
