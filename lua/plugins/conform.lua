vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
        odin = { "odinfmt" },
        rust = { "rustfmt" },
        go = { "goimports", "gofumpt" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
    },
    -- Filetypes without a formatter above (e.g. C/C++ via clangd) use the LSP.
    default_format_opts = { lsp_format = "fallback" },
    format_on_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
            return
        end
        return { timeout_ms = 500 }
    end,
})

vim.keymap.set("n", "<leader>uf", function()
    vim.g.disable_autoformat = not vim.g.disable_autoformat
    vim.notify("Format on save " .. (vim.g.disable_autoformat and "disabled" or "enabled"))
end, { desc = "Toggle format on save" })
