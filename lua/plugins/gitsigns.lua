vim.pack.add({
    "https://github.com/lewis6991/gitsigns.nvim",
})

require("gitsigns").setup({
    on_attach = function(buf)
        local gs = require("gitsigns")
        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
        end

        map("n", "]c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "]c", bang = true })
            else
                gs.nav_hunk("next")
            end
        end, "Next hunk")
        map("n", "[c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "[c", bang = true })
            else
                gs.nav_hunk("prev")
            end
        end, "Previous hunk")

        map("n", "<leader>hs", gs.stage_hunk, "Stage/unstage hunk")
        map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
        map("v", "<leader>hs", function()
            gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage/unstage selection")
        map("v", "<leader>hr", function()
            gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset selection")
        map("n", "<leader>hS", gs.stage_buffer, "Stage whole file")
        -- capital R: discards every uncommitted change in the file
        map("n", "<leader>hR", gs.reset_buffer, "Reset whole file (discard changes)")
        map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>ub", gs.toggle_current_line_blame, "Toggle inline blame")
        map("n", "<leader>gb", gs.blame, "Blame file")
        map("n", "<leader>hb", function()
            gs.blame_line({ full = true })
        end, "Blame line")
        map("n", "<leader>hd", gs.diffthis, "Diff against index")
        map({ "o", "x" }, "ih", gs.select_hunk, "Select hunk")
    end,
})
