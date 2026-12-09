vim.pack.add({
    "https://github.com/NeogitOrg/neogit",
})

-- Magit-style git status buffer: stage, commit, amend, rebase, push... all from one window.
-- In the status buffer, `?` lists every action. The common ones:
--   <Tab> expand diff   s/u/x stage/unstage/discard (file, hunk or visual lines)
--   c  commit menu (c commit, a amend, e extend without editing message, F instant fixup)
--   P push  F pull  b branch  r rebase  Z stash  l log  d diff (opens diffview)  q close
-- (Fugitive <leader>gg and lazygit <leader>gG are still around to compare against.)
require("neogit").setup({
    kind = "tab",
    graph_style = "unicode",
    integrations = {
        diffview = true, -- `d` and conflict resolution open in diffview
        snacks = true, -- branch/commit pickers use the snacks picker
    },
    -- Show recent commits expanded, like magit does.
    sections = {
        recent = { folded = false },
    },
})

vim.keymap.set("n", "<leader>gn", function()
    require("neogit").open()
end, { desc = "Neogit: status" })
vim.keymap.set("n", "<leader>gN", function()
    require("neogit").open({ "commit" })
end, { desc = "Neogit: commit menu" })
