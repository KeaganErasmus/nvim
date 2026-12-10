vim.pack.add({
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

-- Renders headings, code blocks, tables, lists, checkboxes and callouts in the buffer.
-- Raw markdown comes back on the cursor line and in insert mode, so editing stays plain.
-- (LSP is marksman, formatting is prettier: see lsp-config.lua and conform.lua.)
require("render-markdown").setup({
    file_types = { "markdown" },
    render_modes = { "n", "c", "t" },
    anti_conceal = { enabled = true },
    heading = { sign = false, width = "block", left_pad = 1, right_pad = 2 },
    code = { sign = false, width = "block", left_pad = 1, right_pad = 2, border = "thin" },
    pipe_table = { preset = "round" },
    checkbox = { checked = { scope_highlight = "@markup.strikethrough" } },
    -- Offer callout / checkbox completions through mini.completion.
    completions = { lsp = { enabled = true } },
})

vim.keymap.set("n", "<leader>um", function()
    require("render-markdown").toggle()
end, { desc = "Toggle markdown rendering" })
