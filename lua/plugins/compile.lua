-- Emacs-style compile mode (M-x compile / next-error), à la Tsoding.
--   <leader>cc  prompt for a command and run it in the *compilation* buffer
--   <leader>cr  rerun the last command
--   ]e / [e     jump the code window to the next/previous error
-- Inside *compilation*: <CR> jump to error, <Tab>/<S-Tab> move between errors,
-- <C-r> recompile, <C-c> interrupt, <C-q> send errors to quickfix, q close.
vim.pack.add({
    { src = "https://github.com/ej-shafran/compile-mode.nvim", version = vim.version.range("5.*") },
})

---@type CompileModeOpts
vim.g.compile_mode = {
    -- pre-filled prompt per filetype ("*" = fallback); edit before hitting <CR>
    default_command = {
        c = "make -k ",
        cpp = "make -k ",
        odin = "odin build . ",
        rust = "cargo build ",
        go = "go build ./... ",
        ["*"] = "make -k ",
    },
    bang_expansion = true, -- allow % (current file) etc. in commands
    focus_compilation_buffer = true, -- cursor lands in *compilation* so you can walk the errors
    error_regexp_table = {
        -- Odin: /path/main.odin(12:5) Error: Undeclared name: foo
        odin = {
            regex = "^\\([^ (\t\n]\\+\\.odin\\)(\\([0-9]\\+\\):\\([0-9]\\+\\)) \\%(Syntax \\)\\?\\%(Error\\|\\(Warning\\)\\)",
            filename = 1,
            row = 2,
            col = 3,
            type = { 4 },
        },
    },
}

vim.keymap.set("n", "<leader>cc", "<cmd>Compile<CR>", { desc = "Compile: run command" })
vim.keymap.set("n", "<leader>cr", "<cmd>Recompile<CR>", { desc = "Compile: rerun last command" })
vim.keymap.set("n", "]e", "<cmd>NextError<CR>", { desc = "Compile: next error" })
vim.keymap.set("n", "[e", "<cmd>PrevError<CR>", { desc = "Compile: previous error" })
