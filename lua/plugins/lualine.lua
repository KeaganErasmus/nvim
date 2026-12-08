vim.pack.add({
    "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
    options = {
        theme = "auto", -- follows the colorscheme (see plugins/colorscheme.lua)
        globalstatus = true,
    },
    -- the tabline is hand-rolled in lua/tabline.lua
})
