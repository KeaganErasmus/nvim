-- oldschool: classic Vim on a black terminal. Yellow line numbers, blue tildes, an underlined
-- cursor line, reverse-video selections and, of course, the pink popup menu.
-- Syntax colours are Vim's original GUI defaults for a dark background.

vim.cmd("highlight clear") -- also unsets g:colors_name
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "oldschool"

local c = {
    bg = "#000000",
    fg = "#e5e5e5",
    white = "#ffffff",
    grey = "#7f7f7f",
    lightgrey = "#bebebe",
    darkgrey = "#a9a9a9",
    shade = "#262626",

    comment = "#80a0ff",
    constant = "#ffa0a0",
    special = "#ffa500",
    identifier = "#40ffff",
    statement = "#ffff60",
    preproc = "#ff80ff",
    type = "#60ff60",

    red = "#ff0000",
    green = "#00ff00",
    yellow = "#ffff00",
    blue = "#4040ff",
    magenta = "#cd00cd",
    cyan = "#00ffff",
    seagreen = "#2e8b57",
    darkred = "#8b0000",
    darkblue = "#00008b",
    darkmagenta = "#8b008b",
    darkcyan = "#008b8b",
}

local groups = {
    -- Editor
    Normal = { fg = c.fg, bg = c.bg },
    NormalNC = { link = "Normal" },
    NormalFloat = { fg = c.fg, bg = c.bg },
    FloatBorder = { fg = c.grey, bg = c.bg },
    FloatTitle = { fg = c.yellow, bold = true },
    Cursor = { fg = c.bg, bg = c.fg },
    CursorLine = { underline = true },
    CursorColumn = { bg = c.shade },
    ColorColumn = { bg = c.darkred },
    LineNr = { fg = c.yellow },
    CursorLineNr = { fg = c.yellow, bold = true },
    SignColumn = { fg = c.cyan, bg = c.bg },
    FoldColumn = { fg = c.cyan, bg = c.bg },
    Folded = { fg = c.cyan, bg = "#303030" },
    NonText = { fg = c.blue, bold = true },
    EndOfBuffer = { link = "NonText" },
    Whitespace = { fg = c.blue },
    SpecialKey = { fg = c.cyan },
    Conceal = { fg = c.lightgrey },
    Visual = { reverse = true },
    VisualNOS = { reverse = true },
    Search = { fg = c.bg, bg = c.yellow },
    CurSearch = { fg = c.bg, bg = c.special },
    IncSearch = { reverse = true },
    Substitute = { fg = c.bg, bg = c.yellow },
    MatchParen = { bg = c.darkcyan },
    Directory = { fg = c.cyan },
    Title = { fg = c.magenta, bold = true },
    WinSeparator = { fg = c.bg, bg = c.lightgrey },
    StatusLine = { fg = c.bg, bg = c.fg, bold = true },
    StatusLineNC = { fg = c.bg, bg = c.grey },
    TabLine = { fg = c.bg, bg = c.darkgrey, underline = true },
    TabLineSel = { fg = c.white, bg = c.bg, bold = true },
    TabLineFill = { fg = c.bg, bg = c.fg },
    WildMenu = { fg = c.bg, bg = c.yellow },
    QuickFixLine = { fg = c.bg, bg = c.cyan },

    -- The pink popup menu
    Pmenu = { fg = c.bg, bg = c.magenta },
    PmenuSel = { fg = c.bg, bg = c.darkgrey, bold = true },
    PmenuSbar = { bg = c.lightgrey },
    PmenuThumb = { bg = c.white },
    PmenuKind = { fg = c.bg, bg = c.magenta, bold = true },
    PmenuExtra = { fg = c.darkmagenta, bg = c.magenta },

    -- Messages
    ModeMsg = { bold = true },
    MoreMsg = { fg = c.seagreen, bold = true },
    Question = { fg = c.green, bold = true },
    ErrorMsg = { fg = c.white, bg = c.red },
    WarningMsg = { fg = c.red },
    MsgArea = { fg = c.fg },

    -- Diff
    DiffAdd = { bg = c.darkblue },
    DiffChange = { bg = c.darkmagenta },
    DiffDelete = { fg = c.blue, bg = c.darkcyan, bold = true },
    DiffText = { bg = c.red, bold = true },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },

    -- Spelling
    SpellBad = { undercurl = true, sp = c.red },
    SpellCap = { undercurl = true, sp = c.blue },
    SpellRare = { undercurl = true, sp = c.magenta },
    SpellLocal = { undercurl = true, sp = c.cyan },

    -- Syntax (Vim's dark-background defaults)
    Comment = { fg = c.comment },
    Constant = { fg = c.constant },
    String = { link = "Constant" },
    Character = { link = "Constant" },
    Number = { link = "Constant" },
    Boolean = { link = "Constant" },
    Float = { link = "Constant" },
    Identifier = { fg = c.identifier },
    Function = { link = "Identifier" },
    Statement = { fg = c.statement, bold = true },
    Conditional = { link = "Statement" },
    Repeat = { link = "Statement" },
    Label = { link = "Statement" },
    Operator = { link = "Statement" },
    Keyword = { link = "Statement" },
    Exception = { link = "Statement" },
    PreProc = { fg = c.preproc },
    Include = { link = "PreProc" },
    Define = { link = "PreProc" },
    Macro = { link = "PreProc" },
    PreCondit = { link = "PreProc" },
    Type = { fg = c.type, bold = true },
    StorageClass = { link = "Type" },
    Structure = { link = "Type" },
    Typedef = { link = "Type" },
    Special = { fg = c.special },
    SpecialChar = { link = "Special" },
    Tag = { link = "Special" },
    Delimiter = { link = "Special" },
    SpecialComment = { link = "Special" },
    Debug = { link = "Special" },
    Underlined = { fg = c.comment, underline = true },
    Ignore = { fg = c.bg },
    Error = { fg = c.white, bg = c.red },
    Todo = { fg = c.darkblue, bg = c.yellow },

    -- Treesitter: old Vim never coloured variables, fields or brackets, so neither do we.
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { link = "Identifier" },
    ["@variable.parameter"] = { fg = c.fg },
    ["@variable.member"] = { fg = c.fg },
    ["@property"] = { fg = c.fg },
    ["@module"] = { fg = c.fg },
    ["@punctuation"] = { fg = c.fg },
    ["@punctuation.bracket"] = { fg = c.fg },
    ["@punctuation.delimiter"] = { fg = c.fg },
    ["@punctuation.special"] = { link = "Special" },
    ["@constructor"] = { link = "Identifier" },
    ["@function.builtin"] = { link = "Identifier" },
    ["@string.escape"] = { link = "Special" },
    ["@tag"] = { link = "Statement" },
    ["@tag.attribute"] = { link = "Type" },
    ["@tag.delimiter"] = { fg = c.fg },
    ["@markup.heading"] = { link = "Title" },
    ["@markup.link"] = { link = "Underlined" },
    ["@markup.raw"] = { link = "Constant" },
    ["@lsp.type.variable"] = { fg = c.fg },
    ["@lsp.type.property"] = { fg = c.fg },
    ["@lsp.type.parameter"] = { fg = c.fg },

    -- Diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.comment },
    DiagnosticHint = { fg = c.darkgrey },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = c.yellow },
    DiagnosticUnderlineInfo = { undercurl = true, sp = c.comment },
    DiagnosticUnderlineHint = { undercurl = true, sp = c.darkgrey },
    LspReferenceText = { bg = "#303030" },
    LspReferenceRead = { bg = "#303030" },
    LspReferenceWrite = { bg = "#303030", underline = true },
    LspInlayHint = { fg = c.grey },

    -- Plugins
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.yellow },
    GitSignsDelete = { fg = c.red },
    SnacksPickerMatch = { fg = c.yellow, bold = true },
    SnacksPickerDir = { fg = c.grey },
    WhichKey = { fg = c.yellow },
    WhichKeyGroup = { fg = c.preproc },
    WhichKeyDesc = { fg = c.fg },
}

for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
end

-- The terminal's 16 colours, xterm style.
-- stylua: ignore
local term = {
    "#000000", "#cd0000", "#00cd00", "#cdcd00", "#0000ee", "#cd00cd", "#00cdcd", "#e5e5e5",
    "#7f7f7f", "#ff0000", "#00ff00", "#ffff00", "#5c5cff", "#ff00ff", "#00ffff", "#ffffff",
}
for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
end
