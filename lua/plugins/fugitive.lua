vim.pack.add({
    "https://github.com/tpope/vim-fugitive",
})

local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>gg", "<cmd>Git<CR>", "Fugitive Status")
map("<leader>gb", "<cmd>Git blame<CR>", "Fugitive Blame")
map("<leader>gc", "<cmd>Git commit<CR>", "Git Commit")
map("<leader>gp", "<cmd>Git push<CR>", "Git Push")
map("<leader>gP", "<cmd>Git pull --rebase<CR>", "Git Pull (rebase)")
map("<leader>gw", "<cmd>Gwrite<CR>", "Stage Current File")
-- capital R: discards all unsaved/uncommitted edits to the file, so harder to hit by accident
map("<leader>gR", "<cmd>Gread<CR>", "Checkout Current File (discard changes)")
map("<leader>gD", "<cmd>Gvdiffsplit<CR>", "Diff Against Index")
map("<leader>ge", "<cmd>Gedit<CR>", "Edit Index Version")
map("<leader>gl", "<cmd>Git log<CR>", "Git Log")
map("<leader>gL", "<cmd>Git log --oneline<CR>", "Git Log (oneline)")
