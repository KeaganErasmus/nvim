vim.pack.add({
    "https://github.com/sindrets/diffview.nvim",
})

require("diffview").setup({
    enhanced_diff_hl = true,
    view = {
        -- 3-way merge: ours | base | theirs on top, result below
        merge_tool = { layout = "diff3_mixed" },
    },
})

-- One key opens/closes the review of all uncommitted changes (also shows merge conflicts).
vim.keymap.set("n", "<leader>gv", function()
    if require("diffview.lib").get_current_view() then
        vim.cmd("DiffviewClose")
    else
        vim.cmd("DiffviewOpen")
    end
end, { desc = "Diffview: toggle review of changes" })

vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "Diffview: current file history" })
vim.keymap.set("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>", { desc = "Diffview: repo history" })
vim.keymap.set("x", "<leader>gh", ":DiffviewFileHistory<CR>", { desc = "Diffview: history of selected lines" })
