vim.pack.add({
    -- Pinned to v2: v3 moved WezTerm support into a separate, still-unstable backend plugin.
    -- v2 sets the IS_NVIM user var that ~/.config/wezterm/wezterm.lua checks.
    { src = "https://github.com/mrjones2014/smart-splits.nvim", version = "v2.1.1-final" },
})

local ss = require("smart-splits")
ss.setup({
    -- don't wrap to the opposite side when at an edge; hand off to WezTerm instead
    at_edge = "stop",
    multiplexer_integration = "wezterm",
})

-- Move between Neovim windows and WezTerm panes seamlessly
vim.keymap.set("n", "<C-h>", ss.move_cursor_left, { desc = "Go to left window/pane" })
vim.keymap.set("n", "<C-j>", ss.move_cursor_down, { desc = "Go to lower window/pane" })
vim.keymap.set("n", "<C-k>", ss.move_cursor_up, { desc = "Go to upper window/pane" })
vim.keymap.set("n", "<C-l>", ss.move_cursor_right, { desc = "Go to right window/pane" })

-- Same from terminal mode (leave terminal-insert first)
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
    vim.keymap.set(
        "t",
        "<C-" .. key .. ">",
        "<C-\\><C-n><cmd>lua require('smart-splits').move_cursor_" .. dir .. "()<CR>",
        { desc = "Go to " .. dir .. " window/pane" }
    )
end

-- Resize Neovim windows and WezTerm panes with the same keys
vim.keymap.set("n", "<C-A-h>", ss.resize_left, { desc = "Resize left" })
vim.keymap.set("n", "<C-A-j>", ss.resize_down, { desc = "Resize down" })
vim.keymap.set("n", "<C-A-k>", ss.resize_up, { desc = "Resize up" })
vim.keymap.set("n", "<C-A-l>", ss.resize_right, { desc = "Resize right" })
