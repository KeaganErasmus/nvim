-- Rebuild parsers whenever nvim-treesitter itself is updated.
-- Must be registered before vim.pack.add() so it also fires on first install.
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind ~= "delete" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

-- Async; already-installed parsers are skipped. Needs the tree-sitter CLI (`cargo install tree-sitter-cli`).
require("nvim-treesitter").install({
    "bash",
    "c",
    "cpp",
    "go",
    "javascript",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "odin",
    "rust",
    "toml",
    "tsx",
    "typescript",
    "angular",
    "html",
    "css",
    "yaml",
})

-- Neovim only auto-starts treesitter for a few filetypes; start it everywhere a parser exists.
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
