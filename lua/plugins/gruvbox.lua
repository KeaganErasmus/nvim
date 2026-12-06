vim.pack.add({
    "https://github.com/ellisonleao/gruvbox.nvim",
})

-- Transparent background (lets the terminal's background image show through).
-- The choice is remembered across sessions in a small state file.
local state_file = vim.fn.stdpath("state") .. "/transparent"

local function apply(transparent)
    require("gruvbox").setup({ transparent_mode = transparent })
    vim.cmd.colorscheme("gruvbox")
end

vim.g.transparent = vim.uv.fs_stat(state_file) ~= nil
apply(vim.g.transparent)

vim.keymap.set("n", "<leader>ut", function()
    vim.g.transparent = not vim.g.transparent
    apply(vim.g.transparent)
    if vim.g.transparent then
        vim.fn.writefile({}, state_file)
    else
        vim.fn.delete(state_file)
    end
    vim.notify("Transparency " .. (vim.g.transparent and "on" or "off"))
end, { desc = "Toggle transparent background" })
