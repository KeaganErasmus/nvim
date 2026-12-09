vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

require("mason").setup()

-- Everything the LSP/formatter config expects; installed automatically if missing.
-- (rustfmt comes from rustup, odinfmt ships with ols.)
require("mason-tool-installer").setup({
    ensure_installed = {
        -- LSP servers
        "lua-language-server",
        "vtsls",
        "clangd",
        "ols",
        "angular-language-server",
        "gopls",
        "rust-analyzer",
        "marksman",
        -- formatters
        "stylua",
        "goimports",
        "gofumpt",
        "prettierd",
        "clang-format",
        -- NOTE: nvim-treesitter needs the tree-sitter CLI. Mason's prebuilt binary requires
        -- glibc 2.39 (this system has 2.35), so it comes from `cargo install tree-sitter-cli`.
    },
})
