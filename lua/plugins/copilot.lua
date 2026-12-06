-- Start with Copilot suggestions off; turn on per session with <leader>ce.
-- Set before copilot.vim loads so it never starts suggesting.
vim.g.copilot_enabled = false

vim.pack.add({
    "https://github.com/github/copilot.vim",
    "https://github.com/folke/sidekick.nvim",
})

-- Next Edit Suggestions need the copilot LSP (not copilot.vim), so keep them off.
require("sidekick").setup({ nes = { enabled = false } })

vim.keymap.set("n", "<leader>aa", function()
    require("sidekick.cli").toggle()
end, { desc = "Toggle Sidekick AI CLI" })

vim.keymap.set("n", "<leader>ce", "<cmd>Copilot enable<CR>", { desc = "Copilot: enable" })
vim.keymap.set("n", "<leader>cd", "<cmd>Copilot disable<CR>", { desc = "Copilot: disable" })
