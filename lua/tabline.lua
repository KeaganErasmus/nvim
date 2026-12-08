-- Hand-rolled tabline (replaces lualine's buffers/tabs tabline). Colours come from the active
-- colorscheme and lualine's mode colours, so it follows whatever theme is loaded.
--
--  * project pill on the left, coloured by the current mode (same colours as the statusline)
--  * buffers fade out the longer it has been since you visited them
--  * harpoon slots show as 󰛢1..󰛢n badges, so the <leader>1-4 targets are visible at a glance
--  * error/warning counts, a modified dot, and parent dirs for duplicate file names
--  * the current buffer pulses briefly when you switch to it
--  * click to switch, middle-click to close; on overflow it scrolls to keep the current buffer in view
--
-- Under the `oldschool` colorscheme it drops all that for a plain classic-Vim tabline.

local M = {}

local CLASSIC = { oldschool = true }

local c = {} -- resolved colours
local hl_cache = {}

local function blend(a, b, t)
    local out = "#"
    for i = 2, 6, 2 do
        local x, y = tonumber(a:sub(i, i + 1), 16), tonumber(b:sub(i, i + 1), 16)
        out = out .. string.format("%02x", math.floor(x + (y - x) * t + 0.5))
    end
    return out
end

-- fg/bg of a highlight group as hex (reverse video swapped), or nil if unset.
local function colors_of(group)
    local h = vim.api.nvim_get_hl(0, { name = group, link = false })
    local fg = h.fg and string.format("#%06x", h.fg)
    local bg = h.bg and string.format("#%06x", h.bg)
    if h.reverse then
        fg, bg = bg, fg
    end
    return fg, bg
end

local function fg_of(group, default)
    return (colors_of(group)) or default
end

local function refresh_colors()
    hl_cache = {}
    local dark = vim.o.background ~= "light"
    local fg, bg = colors_of("Normal")
    c.base = bg or (dark and "#1c1c1c" or "#f2f2f2")
    c.fresh = fg or (dark and "#d0d0d0" or "#303030")
    c.fill = not vim.g.transparent and blend(c.base, dark and "#000000" or "#ffffff", 0.3) or nil -- nil = see-through
    c.pill = blend(c.base, c.fresh, 0.2)
    c.stale = blend(c.fresh, c.base, 0.55)
    c.harpoon = fg_of("DiagnosticWarn", "#fabd2f")
    c.modified = fg_of("Special", "#fe8019")
    c.error = fg_of("DiagnosticError", "#fb4934")
    c.warn = fg_of("DiagnosticWarn", "#fabd2f")

    -- Mode accents straight from lualine's section-a colours, so the two bars always agree.
    local fallback = {
        normal = c.fresh,
        insert = fg_of("DiagnosticInfo", c.fresh),
        visual = c.warn,
        replace = c.error,
        command = fg_of("DiagnosticOk", c.fresh),
        terminal = fg_of("DiagnosticHint", c.fresh),
    }
    c.mode = {}
    for mode, color in pairs(fallback) do
        local text, accent = colors_of("lualine_a_" .. mode)
        c.mode[mode] = { accent = accent or color, text = text or c.base }
    end
end

local mode_names = {
    i = "insert",
    v = "visual",
    V = "visual",
    ["\22"] = "visual",
    s = "visual",
    S = "visual",
    ["\19"] = "visual",
    R = "replace",
    c = "command",
    t = "terminal",
}

local function mode_colors()
    local m = vim.api.nvim_get_mode().mode:sub(1, 1)
    return c.mode[mode_names[m] or "normal"]
end

-- Highlight groups are made on demand, one per fg/bg/bold combination.
local function hl(fg, bg, bold)
    local key = (fg or "none") .. (bg or "none") .. (bold and "b" or "")
    local name = hl_cache[key]
    if not name then
        name = "TablineX" .. key:gsub("#", "")
        vim.api.nvim_set_hl(0, name, { fg = fg, bg = bg, bold = bold })
        hl_cache[key] = name
    end
    return "%#" .. name .. "#"
end

local function escape(text)
    return (text:gsub("%%", "%%%%"))
end

local function norm(path)
    path = vim.fs.normalize(path)
    return vim.fn.has("win32") == 1 and path:lower() or path
end

-- Recency: the last time each buffer was entered.
local tick, seen, last_buf = 0, {}, nil

-- Pulse: 1 right after switching buffer, fading to 0.
local pulse = 0
local timer = vim.uv.new_timer()

local function start_pulse()
    pulse = 1
    timer:stop()
    timer:start(
        30,
        30,
        vim.schedule_wrap(function()
            pulse = math.max(pulse - 0.15, 0)
            vim.cmd.redrawtabline()
            if pulse == 0 then
                timer:stop()
            end
        end)
    )
end

local function harpoon_slots()
    local slots = {}
    local ok, harpoon = pcall(require, "harpoon")
    if not ok then
        return slots
    end
    local list = harpoon:list()
    for i = 1, list:length() do
        local item = list.items[i]
        if item and item.value and item.value ~= "" then
            slots[norm(vim.fn.fnamemodify(item.value, ":p"))] = i
        end
    end
    return slots
end

local function display_names(bufs)
    local names, count = {}, {}
    for _, b in ipairs(bufs) do
        local full = vim.api.nvim_buf_get_name(b)
        local n = vim.bo[b].buftype == "terminal" and "terminal"
            or full == "" and "[No Name]"
            or vim.fn.fnamemodify(full, ":t")
        names[b] = n
        count[n] = (count[n] or 0) + 1
    end
    for _, b in ipairs(bufs) do
        local full = vim.api.nvim_buf_get_name(b)
        if count[names[b]] > 1 and full ~= "" and vim.bo[b].buftype == "" then
            names[b] = vim.fn.fnamemodify(full, ":h:t") .. "/" .. names[b]
        end
    end
    return names
end

local function diagnostics(b)
    local d = vim.diagnostic.count(b)
    return d[vim.diagnostic.severity.ERROR] or 0, d[vim.diagnostic.severity.WARN] or 0
end

local function icon_for(b, name)
    if vim.bo[b].buftype == "terminal" then
        return "", c.mode.terminal.accent
    end
    local ok, devicons = pcall(require, "nvim-web-devicons")
    if not ok then
        return "", c.fresh
    end
    local icon, color = devicons.get_icon_color(name, vim.fn.fnamemodify(name, ":e"), { default = true })
    return icon, color or c.fresh
end

local function width(segs)
    local w = 0
    for _, s in ipairs(segs) do
        w = w + vim.api.nvim_strwidth(s[1])
    end
    return w
end

local function draw(segs)
    local out = {}
    for _, s in ipairs(segs) do
        out[#out + 1] = hl(s[2], s[3], s[4]) .. escape(s[1])
    end
    return table.concat(out)
end

local function clickable(b, text)
    return "%" .. b .. "@v:lua.Tabline.click@" .. text .. "%X"
end

local function buffer_tab(b, ctx)
    local cur = b == ctx.current
    local name = ctx.names[b]
    local bg = cur and ctx.pill_bg or c.fill
    local segs = {}
    local function add(text, fg, bold)
        segs[#segs + 1] = { text, fg, bg, bold }
    end

    local fg, icon_fg
    local icon, icon_color = icon_for(b, name)
    if cur then
        local on_accent = pulse > 0.4
        fg = on_accent and ctx.mode.text or ctx.mode.accent
        icon_fg = on_accent and ctx.mode.text or icon_color
        segs[1] = { "", ctx.pill_bg, c.fill }
    else
        local fade = math.min(((ctx.rank[b] or 99) - 1) / 5, 1)
        fg = blend(c.fresh, c.stale, fade)
        icon_fg = blend(icon_color, c.fill or c.base, fade * 0.6)
    end

    add(" ")
    local slot = ctx.slots[norm(vim.api.nvim_buf_get_name(b))]
    if slot then
        add("󰛢" .. slot .. " ", cur and fg or c.harpoon, true)
    end
    add(icon .. " ", icon_fg)
    add(vim.fn.strcharpart(name, 0, 24), fg, cur)
    if vim.bo[b].modified then
        add(" ●", c.modified)
    end
    local errors, warns = diagnostics(b)
    if errors > 0 then
        add("  " .. errors, c.error)
    end
    if warns > 0 then
        add("  " .. warns, c.warn)
    end
    add(" ")
    if cur then
        segs[#segs + 1] = { "", ctx.pill_bg, c.fill }
    end

    return { width = width(segs), text = clickable(b, draw(segs)) }
end

-- Classic Vim: plain TabLine/TabLineSel labels, "+" for modified, an X at the far right.
local function classic_tab(b, ctx)
    local label = " "
    local slot = ctx.slots[norm(vim.api.nvim_buf_get_name(b))]
    if slot then
        label = label .. "[" .. slot .. "] "
    end
    if vim.bo[b].modified then
        label = label .. "+ "
    end
    label = label .. vim.fn.strcharpart(ctx.names[b], 0, 24)
    local errors, warns = diagnostics(b)
    if errors > 0 then
        label = label .. " E" .. errors
    end
    if warns > 0 then
        label = label .. " W" .. warns
    end
    label = label .. " "
    local group = b == ctx.current and "%#TabLineSel#" or "%#TabLine#"
    return { width = vim.api.nvim_strwidth(label), text = clickable(b, group .. escape(label)) }
end

-- Indices [l, r] of the items that fit in `avail` columns, grown outwards from `cur_i`.
local function fit(items, cur_i, avail)
    if #items == 0 then
        return 1, 0
    end
    local l, r = cur_i or 1, cur_i or 1
    local used = items[l].width
    local grew = true
    while grew do
        grew = false
        if r < #items and used + items[r + 1].width <= avail then
            r, used, grew = r + 1, used + items[r + 1].width, true
        end
        if l > 1 and used + items[l - 1].width <= avail then
            l, used, grew = l - 1, used + items[l - 1].width, true
        end
    end
    return l, r
end

function M.click(bufnr, _, button)
    if not vim.api.nvim_buf_is_valid(bufnr) then
        return
    end
    if button == "m" then
        M.close(bufnr)
    else
        vim.api.nvim_set_current_buf(bufnr)
    end
end

function M.close(bufnr)
    bufnr = (bufnr and bufnr > 0) and bufnr or (last_buf or 0)
    if _G.Snacks then
        Snacks.bufdelete(bufnr)
    else
        vim.cmd.bdelete(bufnr)
    end
end

function M.render()
    local bufs = vim.tbl_filter(function(b)
        return vim.bo[b].buflisted
    end, vim.api.nvim_list_bufs())

    -- Rank buffers by how recently they were visited (1 = most recent).
    local by_recency = vim.list_slice(bufs)
    table.sort(by_recency, function(a, b)
        return (seen[a] or 0) > (seen[b] or 0)
    end)
    local rank = {}
    for i, b in ipairs(by_recency) do
        rank[b] = i
    end

    -- When focus is in a sidebar/picker, keep the last real buffer highlighted.
    local current = vim.api.nvim_get_current_buf()
    if not vim.bo[current].buflisted and last_buf and vim.api.nvim_buf_is_valid(last_buf) then
        current = last_buf
    end

    local classic = CLASSIC[vim.g.colors_name or ""]
    local mode = mode_colors()
    local ctx = {
        current = current,
        rank = rank,
        names = display_names(bufs),
        slots = harpoon_slots(),
        mode = mode,
        pill_bg = blend(c.pill, mode.accent, pulse),
    }

    -- Left: project pill (not in classic mode).
    local left, left_w = "", 0
    if not classic then
        local segs = {
            { " 󰉋 " .. vim.fn.fnamemodify(vim.fn.getcwd(), ":t") .. " ", mode.text, mode.accent, true },
            { "", mode.accent, c.fill },
            { " ", nil, c.fill },
        }
        left, left_w = draw(segs), width(segs)
    end

    -- Right: tab pages when there is more than one, plus the classic close button.
    local right, right_w = {}, 0
    local tabs = vim.api.nvim_list_tabpages()
    if #tabs > 1 then
        local cur_tab = vim.api.nvim_get_current_tabpage()
        if not classic then
            right[#right + 1] = hl(c.pill, c.fill) .. ""
            right_w = 1
        end
        for i, tp in ipairs(tabs) do
            local active = tp == cur_tab
            local label = " " .. i .. " "
            local group = classic and (active and "%#TabLineSel#" or "%#TabLine#")
                or (active and hl(mode.text, mode.accent, true) or hl(c.fresh, c.pill))
            right[#right + 1] = "%" .. i .. "T" .. group .. label .. "%T"
            right_w = right_w + #label
        end
    end
    if classic then
        right[#right + 1] = "%#TabLine#%@v:lua.Tabline.close@X%X"
        right_w = right_w + 1
    end

    -- Middle: as many buffer tabs as fit, keeping the current one in view.
    local items, cur_i = {}, nil
    for i, b in ipairs(bufs) do
        items[i] = classic and classic_tab(b, ctx) or buffer_tab(b, ctx)
        if b == current then
            cur_i = i
        end
    end
    local l, r = fit(items, cur_i, vim.o.columns - left_w - right_w - 8) -- 8: room for overflow markers

    local marker = classic and "%#TabLine#" or hl(c.stale, c.fill)
    local fill = classic and "%#TabLineFill#" or hl(nil, c.fill)
    local middle = {}
    if l > 1 then
        middle[#middle + 1] = marker .. "‹" .. (l - 1) .. " "
    end
    for i = l, r do
        middle[#middle + 1] = items[i].text
    end
    if r < #items then
        middle[#middle + 1] = marker .. " " .. (#items - r) .. "›"
    end

    return left .. table.concat(middle) .. fill .. "%=" .. table.concat(right)
end

_G.Tabline = M

local function redraw()
    vim.cmd.redrawtabline()
end

local group = vim.api.nvim_create_augroup("Tabline", { clear = true })
-- Registered after lualine's own ColorScheme handler, so its mode colours are already rebuilt.
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = refresh_colors })
vim.api.nvim_create_autocmd({ "ModeChanged", "DiagnosticChanged", "DirChanged" }, {
    group = group,
    callback = redraw,
})
vim.api.nvim_create_autocmd("BufEnter", {
    group = group,
    callback = function(args)
        if not vim.bo[args.buf].buflisted then
            return
        end
        tick = tick + 1
        seen[args.buf] = tick
        if last_buf and last_buf ~= args.buf and not CLASSIC[vim.g.colors_name or ""] then
            start_pulse()
        end
        last_buf = args.buf
    end,
})

local ok, harpoon = pcall(require, "harpoon")
if ok then
    harpoon:extend({ ADD = redraw, REMOVE = redraw, REORDER = redraw, LIST_CHANGE = redraw, REPLACE = redraw })
end

refresh_colors()
vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.Tabline.render()"

return M
