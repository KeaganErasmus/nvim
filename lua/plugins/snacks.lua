vim.pack.add({
    "https://github.com/folke/snacks.nvim",
})

require("snacks").setup({
    bigfile = { enabled = true },
    dashboard = { enabled = false },
    input = { enabled = true },
    notifier = {
        enabled = true,
        timeout = 3000,
    },
    picker = {
        -- hidden/ignored are per-source options (a top-level `hidden` means something else)
        sources = {
            files = { hidden = true, ignored = true },
            explorer = { hidden = true, ignored = true },
            grep = { hidden = true }, -- not ignored: avoids grepping node_modules/target
        },
    },
    quickfile = { enabled = true },
    scope = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
    lazygit = { enabled = true },
})

-- The Ubuntu PPA build of Neovim links the distro's old LuaJIT (2.1.0-beta3), which lacks
-- `string.buffer`. Snacks uses it to save picker history/frecency, erroring on exit.
-- Provide a msgpack stand-in only while Snacks' key-value store runs: a global stand-in
-- would make Neovim's own runtime think the real module exists. No-op on modern builds.
if not pcall(require, "string.buffer") then
    local KV = require("snacks.picker.util.kv")
    local shim = { encode = vim.mpack.encode, decode = vim.mpack.decode }
    local function with_shim(fn)
        return function(...)
            package.loaded["string.buffer"] = shim
            local ok, res = pcall(fn, ...)
            package.loaded["string.buffer"] = nil
            if not ok then
                error(res, 0)
            end
            return res
        end
    end
    KV.new = with_shim(KV.new)
    KV.close = with_shim(KV.close)
end

local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>tt", function()
    Snacks.terminal()
end, "Toggle terminal")
map("<leader>e", function()
    Snacks.explorer()
end, "Toggle file explorer")

-- Find
map("<leader>ff", function()
    Snacks.picker.files()
end, "Find files")
map("<leader>fg", function()
    Snacks.picker.grep()
end, "Live grep")
map("<leader>fb", function()
    Snacks.picker.buffers()
end, "Find buffers")
map("<leader>fh", function()
    Snacks.picker.help()
end, "Find help")
map("<leader>fr", function()
    Snacks.picker.resume()
end, "Resume last picker")

-- Git
map("<leader>gs", function()
    Snacks.picker.git_status()
end, "Git Status")
map("<leader>gS", function()
    Snacks.picker.git_stash()
end, "Git Stash")
map("<leader>gd", function()
    Snacks.picker.git_diff()
end, "Git Diff (Hunks)")
map("<leader>gf", function()
    Snacks.picker.git_log_file()
end, "Git Log File")
map("<leader>gB", function()
    Snacks.picker.git_branches()
end, "Git Branches (switch)")
map("<leader>gG", function()
    Snacks.lazygit()
end, "Lazygit")

-- GitHub (needs `gh auth login`)
vim.keymap.set({ "n", "x" }, "<leader>go", function()
    Snacks.gitbrowse()
end, { desc = "Open file/line on GitHub" })
map("<leader>gi", function()
    Snacks.picker.gh_issue()
end, "GitHub Issues")
map("<leader>gm", function()
    Snacks.picker.gh_pr()
end, "GitHub Pull Requests")
