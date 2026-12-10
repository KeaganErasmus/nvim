vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
        rust = { "rustfmt" },
        go = { "goimports", "gofumpt" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        markdown = { "prettierd", "prettier", stop_after_first = true },
        c = { "clang_format" },
        cpp = { "clang_format" },
    },
    formatters = {
        clang_format = {
            -- Use the project's .clang-format if it has one, otherwise the one in this config.
            -- (clangd can't do this: its --fallback-style only takes a named style like LLVM.)
            prepend_args = function(_, ctx)
                local project = vim.fs.find({ ".clang-format", "_clang-format" }, { path = ctx.dirname, upward = true })[1]
                if project then
                    return { "--style=file" }
                end
                return { "--style=file:" .. vim.fn.stdpath("config") .. "/.clang-format" }
            end,
        },
    },
    -- Filetypes without a formatter above (e.g. Odin via ols) use the LSP.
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
