vim.pack.add({
    "https://github.com/ellisonleao/gruvbox.nvim",
    "https://github.com/blazkowolf/gruber-darker.nvim", -- Tsoding's Emacs theme (`gruber-darker`)
})

-- Colorscheme and transparent background, both remembered across sessions in small state files.
--   <leader>uc  theme browser (live preview; <C-t> in it toggles transparency)
--   <leader>ur  random theme
--   <leader>ut  toggle transparency (lets the terminal's background image show through)
local DEFAULT = "gruvbox"
local state = vim.fn.stdpath("state")
local scheme_file = state .. "/colorscheme"
local transparent_file = state .. "/transparent"

vim.g.transparent = vim.uv.fs_stat(transparent_file) ~= nil

-- For schemes without their own transparency option: drop the background of these groups.
local see_through = {
    "Normal",
    "NormalNC",
    "SignColumn",
    "FoldColumn",
    "LineNr",
    "CursorLineNr",
    "EndOfBuffer",
}

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("Colorscheme", { clear = true }),
    callback = function(args)
        if vim.g.transparent then
            for _, name in ipairs(see_through) do
                local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
                hl.bg, hl.ctermbg = nil, nil
                vim.api.nvim_set_hl(0, name, hl)
            end
        end
        -- Remember the scheme (the theme browser's preview passes through here too, and so does its
        -- revert on cancel, so what sticks is whatever ends up applied).
        vim.fn.writefile({ args.match }, scheme_file)
    end,
})

local function apply(name)
    require("gruvbox").setup({ transparent_mode = vim.g.transparent })
    if not pcall(vim.cmd.colorscheme, name) then
        vim.notify("Colorscheme '" .. name .. "' not found, using " .. DEFAULT, vim.log.levels.WARN)
        vim.cmd.colorscheme(DEFAULT)
    end
end

local saved = vim.uv.fs_stat(scheme_file) and vim.fn.readfile(scheme_file)[1]
apply(saved or DEFAULT)

local function toggle_transparent()
    vim.g.transparent = not vim.g.transparent
    if vim.g.transparent then
        vim.fn.writefile({}, transparent_file)
    else
        vim.fn.delete(transparent_file)
    end
    apply(vim.g.colors_name or DEFAULT)
    vim.notify("Transparency " .. (vim.g.transparent and "on" or "off"))
end

vim.keymap.set("n", "<leader>ut", toggle_transparent, { desc = "Toggle transparent background" })

vim.keymap.set("n", "<leader>uc", function()
    Snacks.picker.colorschemes({
        title = "Themes  ·  <C-t> transparency",
        actions = {
            toggle_transparent = function()
                toggle_transparent()
            end,
        },
        win = {
            input = {
                keys = { ["<C-t>"] = { "toggle_transparent", mode = { "n", "i" } } },
            },
        },
    })
end, { desc = "Theme browser" })

vim.keymap.set("n", "<leader>ur", function()
    local schemes = vim.tbl_filter(function(name)
        return name ~= vim.g.colors_name
    end, vim.fn.getcompletion("", "color"))
    local pick = schemes[math.random(#schemes)]
    apply(pick)
    vim.notify("Theme: " .. pick)
end, { desc = "Random theme" })
