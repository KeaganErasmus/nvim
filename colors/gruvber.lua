-- gruvber: Gruber Darker's layout in Gruvbox's colours.
--
-- From Gruber Darker (Tsoding's Emacs theme): the near-black background, the minimal syntax
-- scheme (bold yellow keywords, green strings, brown comments, blue-grey functions, sage types,
-- and plain identifiers/variables), and the yellow cursor.
-- From Gruvbox: the warm cream foreground, the warm brown-grey UI shades (no purple-grey), softer
-- accents with less neon (each sits between the two themes' hues), and orange for escapes and
-- special characters.

vim.cmd("highlight clear") -- also unsets g:colors_name
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "gruvber"

-- stylua: ignore
local c = {
    -- background ramp: Gruber's depth, Gruvbox's warmth
    ["bg-1"] = "#121110",
    bg       = "#1a1918",
    ["bg+1"] = "#282624",
    ["bg+2"] = "#3a3532",
    ["bg+3"] = "#4b4440",
    ["bg+4"] = "#6a605a",
    -- foreground: Gruvbox cream, toned toward Gruber's neutral white
    ["fg-1"] = "#a89f8e",
    fg       = "#e3d9c2",
    ["fg+1"] = "#f1e9d6",
    white    = "#fbf6ea",
    -- accents (Gruber hue meets Gruvbox hue)
    yellow   = "#fbcb3a", -- keywords   (#ffdd33 · #fabd2f)
    green    = "#a3c93a", -- strings    (#73d936 · #b8bb26)
    brown    = "#c98a42", -- comments   (#cc8c3c · #d79921)
    blue     = "#8ca7b8", -- functions  (#96a6c8 · #83a598)
    sage     = "#93b38f", -- types      (#95a99f · #8ec07c)
    purple   = "#b892b8", -- numbers    (#9e95c7 · #d3869b)
    orange   = "#f2872f", -- specials   (gruvbox #fe8019)
    red      = "#f04a3c", -- errors     (#f43841 · #fb4934)
    ["red-1"]  = "#5c2522",
    ["green-1"] = "#2f3a1c",
    ["yellow-1"] = "#47391a",
    ["blue-1"] = "#253239",
}

local groups = {
    -- Editor
    Normal = { fg = c.fg, bg = c.bg },
    NormalNC = { link = "Normal" },
    NormalFloat = { fg = c.fg, bg = c["bg-1"] },
    FloatBorder = { fg = c["bg+4"], bg = c["bg-1"] },
    FloatTitle = { fg = c.yellow, bg = c["bg-1"], bold = true },
    FloatFooter = { fg = c["fg-1"], bg = c["bg-1"] },
    Cursor = { fg = c.bg, bg = c.yellow },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    TermCursor = { link = "Cursor" },
    CursorLine = { bg = c["bg+1"] },
    CursorColumn = { bg = c["bg+1"] },
    ColorColumn = { bg = c["bg+1"] },
    LineNr = { fg = c["bg+4"] },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },
    CursorLineNr = { fg = c.yellow, bold = true },
    SignColumn = { fg = c["bg+4"] },
    FoldColumn = { fg = c.brown },
    Folded = { fg = c.brown, bg = c["bg+1"], italic = true },
    NonText = { fg = c["bg+3"] },
    EndOfBuffer = { fg = c["bg+3"] },
    Whitespace = { fg = c["bg+3"] },
    SpecialKey = { fg = c["bg+4"] },
    Conceal = { fg = c["fg-1"] },
    Visual = { bg = c["bg+2"] },
    VisualNOS = { link = "Visual" },
    Search = { fg = c.bg, bg = c.brown },
    CurSearch = { fg = c.bg, bg = c.yellow, bold = true },
    IncSearch = { link = "CurSearch" },
    Substitute = { fg = c.bg, bg = c.orange },
    MatchParen = { fg = c.white, bg = c["bg+3"], bold = true },
    Directory = { fg = c.blue },
    Title = { fg = c.yellow, bold = true },
    WinSeparator = { fg = c["bg+2"] },
    StatusLine = { fg = c.fg, bg = c["bg+1"] },
    StatusLineNC = { fg = c["fg-1"], bg = c["bg+1"] },
    TabLine = { fg = c["fg-1"], bg = c["bg+1"] },
    TabLineSel = { fg = c.yellow, bg = c.bg, bold = true },
    TabLineFill = { bg = c["bg-1"] },
    WinBar = { fg = c.fg, bold = true },
    WinBarNC = { fg = c["fg-1"] },
    WildMenu = { fg = c.bg, bg = c.yellow },
    QuickFixLine = { bg = c["bg+2"], bold = true },

    -- Popup menu
    Pmenu = { fg = c.fg, bg = c["bg+1"] },
    PmenuSel = { fg = c.white, bg = c["bg+3"], bold = true },
    PmenuSbar = { bg = c["bg+1"] },
    PmenuThumb = { bg = c["bg+4"] },
    PmenuKind = { fg = c.sage, bg = c["bg+1"] },
    PmenuKindSel = { fg = c.sage, bg = c["bg+3"], bold = true },
    PmenuExtra = { fg = c["fg-1"], bg = c["bg+1"] },
    PmenuExtraSel = { fg = c["fg-1"], bg = c["bg+3"] },
    PmenuMatch = { fg = c.yellow, bg = c["bg+1"], bold = true },
    PmenuMatchSel = { fg = c.yellow, bg = c["bg+3"], bold = true },

    -- Messages
    ModeMsg = { fg = c["fg+1"], bold = true },
    MoreMsg = { fg = c.green, bold = true },
    Question = { fg = c.blue },
    ErrorMsg = { fg = c.red, bold = true },
    WarningMsg = { fg = c.yellow },
    MsgArea = { fg = c.fg },

    -- Diff: tinted backgrounds so the code's own syntax colours stay visible
    DiffAdd = { bg = c["green-1"] },
    DiffChange = { bg = c["blue-1"] },
    DiffDelete = { fg = c.red, bg = c["red-1"] },
    DiffText = { bg = c["yellow-1"], bold = true },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },

    -- Spelling
    SpellBad = { undercurl = true, sp = c.red },
    SpellCap = { undercurl = true, sp = c.blue },
    SpellRare = { undercurl = true, sp = c.purple },
    SpellLocal = { undercurl = true, sp = c.sage },

    -- Syntax: Gruber Darker's mapping
    Comment = { fg = c.brown, italic = true },
    Constant = { fg = c.sage },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.purple },
    Float = { link = "Number" },
    Boolean = { fg = c.yellow, bold = true },
    Identifier = { fg = c["fg+1"] },
    Function = { fg = c.blue },
    Statement = { fg = c.yellow, bold = true },
    Conditional = { link = "Statement" },
    Repeat = { link = "Statement" },
    Label = { link = "Statement" },
    Keyword = { link = "Statement" },
    Exception = { link = "Statement" },
    Operator = { fg = c.fg },
    PreProc = { fg = c.sage },
    Include = { link = "PreProc" },
    Define = { link = "PreProc" },
    Macro = { link = "PreProc" },
    PreCondit = { link = "PreProc" },
    Type = { fg = c.sage },
    StorageClass = { link = "Statement" },
    Structure = { link = "Statement" },
    Typedef = { link = "Statement" },
    Special = { fg = c.orange },
    SpecialChar = { link = "Special" },
    Tag = { fg = c.yellow },
    Delimiter = { fg = c.fg },
    SpecialComment = { fg = c.purple, bold = true },
    Debug = { fg = c.orange },
    Underlined = { fg = c.blue, underline = true },
    Ignore = { fg = c["bg+3"] },
    Error = { fg = c.red, bold = true },
    Todo = { fg = c.bg, bg = c.yellow, bold = true },

    -- Treesitter (current capture names)
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.yellow },
    ["@variable.parameter"] = { fg = c.fg },
    ["@variable.member"] = { fg = c.blue },
    ["@property"] = { fg = c.blue },
    ["@module"] = { fg = c.sage },
    ["@constant"] = { fg = c.sage },
    ["@constant.builtin"] = { fg = c.yellow, bold = true },
    ["@constant.macro"] = { link = "Macro" },
    ["@string.escape"] = { fg = c.orange },
    ["@string.regexp"] = { fg = c.orange },
    ["@string.special"] = { fg = c.orange },
    ["@string.special.url"] = { fg = c.blue, underline = true },
    ["@string.documentation"] = { fg = c.green },
    ["@character.special"] = { fg = c.orange },
    ["@type.builtin"] = { fg = c.yellow },
    ["@type.qualifier"] = { link = "Statement" },
    ["@attribute"] = { fg = c.sage },
    ["@function.builtin"] = { fg = c.yellow },
    ["@function.macro"] = { link = "Macro" },
    ["@constructor"] = { fg = c.blue },
    ["@keyword.directive"] = { link = "PreProc" },
    ["@keyword.import"] = { link = "PreProc" },
    ["@operator"] = { fg = c.fg },
    ["@punctuation.bracket"] = { fg = c.purple },
    ["@punctuation.delimiter"] = { fg = c.fg },
    ["@punctuation.special"] = { fg = c.orange },
    ["@comment.documentation"] = { fg = c.green, italic = true },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.note"] = { fg = c.bg, bg = c.blue, bold = true },
    ["@comment.warning"] = { fg = c.bg, bg = c.orange, bold = true },
    ["@comment.error"] = { fg = c.white, bg = c.red, bold = true },
    ["@tag"] = { fg = c.yellow },
    ["@tag.builtin"] = { fg = c.yellow },
    ["@tag.attribute"] = { fg = c.blue },
    ["@tag.delimiter"] = { fg = c["fg-1"] },
    ["@diff.plus"] = { link = "Added" },
    ["@diff.minus"] = { link = "Removed" },
    ["@diff.delta"] = { link = "Changed" },

    -- Markup (markdown, help)
    ["@markup.heading"] = { fg = c.yellow, bold = true },
    ["@markup.heading.1"] = { fg = c.yellow, bold = true },
    ["@markup.heading.2"] = { fg = c.orange, bold = true },
    ["@markup.heading.3"] = { fg = c.green, bold = true },
    ["@markup.heading.4"] = { fg = c.blue, bold = true },
    ["@markup.heading.5"] = { fg = c.sage, bold = true },
    ["@markup.heading.6"] = { fg = c.purple, bold = true },
    ["@markup.strong"] = { fg = c["fg+1"], bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { fg = c["fg-1"], strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.quote"] = { fg = c["fg-1"], italic = true },
    ["@markup.math"] = { fg = c.purple },
    ["@markup.link"] = { fg = c.blue },
    ["@markup.link.label"] = { fg = c.blue },
    ["@markup.link.url"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.green },
    ["@markup.list"] = { fg = c.orange },
    ["@markup.list.checked"] = { fg = c.green },
    ["@markup.list.unchecked"] = { fg = c["fg-1"] },

    -- LSP semantic tokens: keep them in line with the treesitter colours above
    ["@lsp.type.variable"] = {},
    ["@lsp.type.parameter"] = { fg = c.fg },
    ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.macro"] = { link = "Macro" },
    ["@lsp.type.enumMember"] = { link = "@constant" },
    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
    LspReferenceText = { bg = c["bg+2"] },
    LspReferenceRead = { bg = c["bg+2"] },
    LspReferenceWrite = { bg = c["bg+2"], underline = true },
    LspInlayHint = { fg = c["bg+4"], italic = true },
    LspSignatureActiveParameter = { fg = c.yellow, bold = true },

    -- Diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.sage },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = c.yellow },
    DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue },
    DiagnosticUnderlineHint = { undercurl = true, sp = c.sage },
    DiagnosticUnnecessary = { fg = c["bg+4"] },

    -- Git
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.yellow },
    GitSignsDelete = { fg = c.red },

    -- Snacks
    SnacksPickerMatch = { fg = c.yellow, bold = true },
    SnacksPickerDir = { fg = c["fg-1"] },
    SnacksPickerPrompt = { fg = c.yellow },
    SnacksIndent = { fg = c["bg+2"] },
    SnacksIndentScope = { fg = c["bg+4"] },

    -- Neogit (it derives the rest from these; left alone, it would read most colours as sage)
    NeogitSectionHeader = { fg = c.yellow, bold = true },
    NeogitBranch = { fg = c.blue, bold = true },
    NeogitBranchHead = { fg = c.blue, bold = true, underline = true },
    NeogitRemote = { fg = c.green, bold = true },
    NeogitTagName = { fg = c.yellow },
    NeogitFilePath = { fg = c.blue, italic = true },
    NeogitChangeModified = { fg = c.blue, bold = true, italic = true },
    NeogitChangeAdded = { fg = c.green, bold = true, italic = true },
    NeogitChangeNewFile = { fg = c.green, bold = true, italic = true },
    NeogitChangeDeleted = { fg = c.red, bold = true, italic = true },
    NeogitChangeRenamed = { fg = c.purple, bold = true, italic = true },
    NeogitChangeUpdated = { fg = c.orange, bold = true, italic = true },
    NeogitChangeUnmerged = { fg = c.yellow, bold = true, italic = true },
    NeogitUnpushedTo = { fg = c.purple, bold = true },
    NeogitUnpulledFrom = { fg = c.purple, bold = true },
    NeogitUnmergedInto = { fg = c.purple, bold = true },
    NeogitPopupSwitchKey = { fg = c.orange },
    NeogitPopupOptionKey = { fg = c.orange },
    NeogitPopupConfigKey = { fg = c.orange },
    NeogitPopupActionKey = { fg = c.yellow, bold = true },
    NeogitHunkHeader = { fg = c["fg-1"], bg = c["bg+2"], bold = true },
    NeogitHunkHeaderHighlight = { fg = c.bg, bg = c.brown, bold = true },
    NeogitHunkHeaderCursor = { fg = c.bg, bg = c.brown, bold = true },
    NeogitDiffHeader = { fg = c.blue, bg = c["bg+2"], bold = true },
    NeogitDiffHeaderHighlight = { fg = c.orange, bg = c["bg+2"], bold = true },
    NeogitDiffContext = { bg = c.bg },
    NeogitDiffContextHighlight = { bg = c["bg+1"] },
    NeogitDiffContextCursor = { bg = c["bg+1"] },
    NeogitDiffAdd = { fg = c.green, bg = c["green-1"] },
    NeogitDiffAddHighlight = { fg = c.green, bg = c["green-1"] },
    NeogitDiffAddCursor = { fg = c.green, bg = c["bg+1"] },
    NeogitDiffDelete = { fg = c.red, bg = c["red-1"] },
    NeogitDiffDeleteHighlight = { fg = c.red, bg = c["red-1"] },
    NeogitDiffDeleteCursor = { fg = c.red, bg = c["bg+1"] },
    NeogitDiffAdditions = { fg = c.green },
    NeogitDiffDeletions = { fg = c.red },
    NeogitGraphAuthor = { fg = c.orange },
    NeogitActiveItem = { fg = c.bg, bg = c.yellow, bold = true },
    NeogitCommitViewHeader = { fg = c.bg, bg = c.blue },
    NeogitFloatHeader = { bg = c["bg-1"], bold = true },
    NeogitFloatHeaderHighlight = { fg = c.yellow, bg = c["bg+1"], bold = true },

    -- which-key
    WhichKey = { fg = c.yellow },
    WhichKeyGroup = { fg = c.blue },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c["bg+4"] },

    -- render-markdown: headings get a faint tint of their colour
    RenderMarkdownH1Bg = { bg = c["yellow-1"] },
    RenderMarkdownH2Bg = { bg = "#43301e" },
    RenderMarkdownH3Bg = { bg = c["green-1"] },
    RenderMarkdownH4Bg = { bg = c["blue-1"] },
    RenderMarkdownH5Bg = { bg = "#2b3529" },
    RenderMarkdownH6Bg = { bg = "#382a37" },
    RenderMarkdownCode = { bg = c["bg-1"] },
    RenderMarkdownCodeInline = { fg = c.green, bg = c["bg+1"] },
    RenderMarkdownBullet = { fg = c.orange },
    RenderMarkdownTableHead = { fg = c["bg+4"] },
    RenderMarkdownTableRow = { fg = c["bg+4"] },
    RenderMarkdownUnchecked = { fg = c["fg-1"] },
    RenderMarkdownChecked = { fg = c.green },
}

for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
end

-- Terminal palette: Gruvbox's layout, gruvber's colours.
-- stylua: ignore
local term = {
    c["bg+1"], c.red, c.green, c.yellow, c.blue, c.purple, c.sage, c.fg,
    c["bg+4"], "#ff6a5c", "#bce05a", "#ffdb66", "#a9c3d3", "#d4abd3", "#b0cfa9", c.white,
}
for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
end
