vim.pack.add({
    "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
    options = {
        theme = "gruvbox",
        globalstatus = true,
    },
    -- buffer list at the top (replaces tabline.nvim)
    tabline = {
        lualine_a = { "buffers" },
        lualine_z = { "tabs" },
    },
})
