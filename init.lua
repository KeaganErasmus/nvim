vim.g.mapleader = " "

-- Remote-plugin providers: no plugin here uses them, so skip loading/checking them.
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

-- OPTIONS
vim.o.number = true
vim.o.relativenumber = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.list = true
vim.o.confirm = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.undofile = true -- persist undo history across sessions
vim.o.signcolumn = "yes" -- avoid text shifting when signs appear
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.inccommand = "split" -- live preview of :s substitutions
vim.o.updatetime = 250
vim.o.winborder = "rounded" -- borders on LSP hover and other floats
vim.o.breakindent = true

vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldcolumn = "0"
vim.o.foldtext = ""
vim.o.foldlevel = 99

-- Sync clipboard between OS and Neovim.
vim.api.nvim_create_autocmd("UIEnter", {
    callback = function()
        vim.o.clipboard = "unnamedplus"
    end,
})

-- KEYMAPS
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`
-- (window/pane navigation lives in plugins/smart-splits.lua)

vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Terminal: exit to normal mode" })

vim.keymap.set("n", "<leader>k", vim.diagnostic.open_float, { desc = "Show line diagnostics in a float" })

-- moving around buffers
vim.keymap.set("n", "<A-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<A-h>", "<cmd>bprev<CR>", { desc = "Previous buffer" })

vim.keymap.set("n", "<leader>pu", function()
    vim.pack.update()
end, { desc = "Plugins: update" })

-- AUTOCOMMANDS (EVENT HANDLERS)
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Highlight when yanking (copying) text.
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
        vim.hl.hl_op()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "snacks_picker_input" },
    callback = function(args)
        vim.b[args.buf].minicompletion_disable = true
    end,
})

-- PLUGINS
-- See `:h :packadd`, `:h vim.pack`
vim.cmd("packadd! nohlsearch")
vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    -- Autocompletion
    "https://github.com/nvim-mini/mini.completion",
    -- Enhanced quickfix/loclist
    "https://github.com/stevearc/quicker.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/windwp/nvim-autopairs",
})
require("mini.completion").setup({})
require("quicker").setup({})
require("nvim-autopairs").setup()

require("plugins")
require("tabline")
