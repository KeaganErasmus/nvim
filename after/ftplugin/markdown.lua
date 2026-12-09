-- Prose-friendly defaults for markdown buffers.
vim.opt_local.wrap = true
vim.opt_local.linebreak = true -- wrap at word boundaries
vim.opt_local.breakindent = true
vim.opt_local.spell = true
vim.opt_local.spelllang = "en_gb"
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2

-- Move by screen line on wrapped text (counts like 5j still move by real lines).
for _, key in ipairs({ "j", "k" }) do
    vim.keymap.set({ "n", "x" }, key, function()
        return vim.v.count == 0 and "g" .. key or key
    end, { buffer = true, expr = true })
end

-- Toggle a task-list checkbox on the current line: - [ ] <-> - [x]
vim.keymap.set("n", "<leader>mx", function()
    local line = vim.api.nvim_get_current_line()
    local new = line:gsub("%[ %]", "[x]", 1)
    if new == line then
        new = line:gsub("%[[xX]%]", "[ ]", 1)
    end
    vim.api.nvim_set_current_line(new)
end, { buffer = true, desc = "Markdown: toggle checkbox" })
