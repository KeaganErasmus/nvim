vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
})

-- Tell every server what mini.completion supports (snippets, resolve, etc.).
vim.lsp.config("*", {
    capabilities = MiniCompletion.get_lsp_capabilities(),
})

-- Lua LS set up for editing this Neovim config.
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim", "Snacks", "MiniCompletion" } },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
            },
        },
    },
})

vim.lsp.enable({
    "lua_ls",
    "vtsls",
    "clangd",
    "stylua",
    "ols",
    "angularls",
    "gopls",
    "rust_analyzer",
    "marksman",
})

-- Neovim already provides: K (hover), grr (references), gri (implementation),
-- grn (rename), gra (code action), grt (type definition), gO (document symbols).
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
        end

        map("gd", vim.lsp.buf.definition, "LSP: go to definition")
        map("gD", vim.lsp.buf.declaration, "LSP: go to declaration")
        map("<leader>rn", vim.lsp.buf.rename, "LSP: rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
    end,
})
