-- lualine theme for colors/oldschool.lua: the reverse-video status bar of classic Vim,
-- with the mode block in one of the old terminal colours.
local black, white, grey = "#000000", "#e5e5e5", "#7f7f7f"

local function mode(color)
    return {
        a = { fg = black, bg = color, gui = "bold" },
        b = { fg = black, bg = grey },
        c = { fg = black, bg = white },
    }
end

return {
    normal = mode("#ffff00"),
    insert = mode("#00ff00"),
    visual = mode("#ff00ff"),
    replace = mode("#ff0000"),
    command = mode("#00ffff"),
    terminal = mode("#00cdcd"),
    inactive = {
        a = { fg = white, bg = black },
        b = { fg = white, bg = black },
        c = { fg = grey, bg = black },
    },
}
