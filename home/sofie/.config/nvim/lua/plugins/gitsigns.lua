vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

local gitsigns = require("gitsigns")

gitsigns.setup({
    on_attach = function(bufnr)
        local function map(mode, lhs, rhs)
            vim.keymap.set(mode, lhs, rhs, { buf = bufnr })
        end

        local function lines() return { vim.fn.line("."), vim.fn.line("v") } end

        map("n", "<Leader>hs", gitsigns.stage_hunk)
        map("n", "<Leader>hr", gitsigns.reset_hunk)
        map("x", "<Leader>hs", function() gitsigns.stage_hunk(lines()) end)
        map("x", "<Leader>hr", function() gitsigns.reset_hunk(lines()) end)
        map("n", "<Leader>hS", gitsigns.stage_buffer)
        map("n", "<Leader>hR", gitsigns.reset_buffer)
        map("n", "<Leader>hb", gitsigns.blame_line)
        map("n", "<Leader>hd", gitsigns.preview_hunk_inline)
        map("n", "<Leader>hD", function()
            vim.cmd("tab split")
            gitsigns.diffthis()
        end)
        map("n", "<Leader>hQ", function() gitsigns.setqflist("all") end)
        map("n", "<Leader>hq", gitsigns.setqflist)
        map("n", "]h", function() gitsigns.nav_hunk("next") end)
        map("n", "[h", function() gitsigns.nav_hunk("prev") end)
    end,
})
