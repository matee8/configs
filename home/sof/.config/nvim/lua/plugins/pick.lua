vim.pack.add({ "https://github.com/nvim-mini/mini.pick" })

require("mini.pick").setup({
    mappings = {
        choose = "<C-f>",
        move_down = "<C-j>",
        move_up = "<C-k>",
        scroll_down = "",
    },
})

vim.keymap.set("n", "<leader>ff", function() MiniPick.builtin.files() end, {
    silent = true,
    desc = "Find files",
})

vim.keymap.set("n", "<leader>fs", function() MiniPick.builtin.grep_live() end, {
    silent = true,
    desc = "Search text in files (live grep)",
})
