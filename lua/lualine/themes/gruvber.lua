-- lualine theme for colors/gruvber.lua: Gruber Darker's flat bar in Gruvbox's warm colours,
-- with the mode block in one of the theme's accents.
local bg, bg1, bg2, fg, dim = "#1a1918", "#282624", "#3a3532", "#e3d9c2", "#a89f8e"

local function mode(color)
    return {
        a = { fg = bg, bg = color, gui = "bold" },
        b = { fg = color, bg = bg2 },
        c = { fg = fg, bg = bg1 },
    }
end

return {
    normal = mode("#fbcb3a"),
    insert = mode("#a3c93a"),
    visual = mode("#b892b8"),
    replace = mode("#f04a3c"),
    command = mode("#f2872f"),
    terminal = mode("#93b38f"),
    inactive = {
        a = { fg = dim, bg = bg1, gui = "bold" },
        b = { fg = dim, bg = bg1 },
        c = { fg = dim, bg = bg1 },
    },
}
