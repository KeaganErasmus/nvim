vim.pack.add({
    "https://github.com/NeogitOrg/neogit",
})

-- Magit-style git status buffer: stage, commit, amend, rebase, push... all from one window.
-- In the status buffer, `?` lists every action. The common ones:
--   <Tab> expand diff   s/u/x stage/unstage/discard (file, hunk or visual lines)
--   c  commit menu (c commit, a amend, e extend without editing message, F instant fixup)
--   P push  F pull  b branch  r rebase  Z stash  l log  d diff (opens diffview)  q close
-- Lazygit is still on <leader>gG; blame and whole-file stage/reset live in gitsigns.lua.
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

-- Status buffer, plus shortcuts straight into the popups you'd otherwise reach from it.
local function open(popup)
    return function()
        require("neogit").open(popup and { popup } or nil)
    end
end

vim.keymap.set("n", "<leader>gg", open(), { desc = "Neogit: status" })
vim.keymap.set("n", "<leader>gc", open("commit"), { desc = "Neogit: commit menu" })
vim.keymap.set("n", "<leader>gp", open("push"), { desc = "Neogit: push menu" })
vim.keymap.set("n", "<leader>gP", open("pull"), { desc = "Neogit: pull menu" })
vim.keymap.set("n", "<leader>gl", open("log"), { desc = "Neogit: log menu" })
