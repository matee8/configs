vim.pack.add({'https://github.com/nvim-mini/mini.pick'})

require("mini.pick").setup({
    mappings = {
        choose = "<C-f>",
        move_down = "<C-j>",
        move_up = "<C-k>",
        scroll_down = "",
    },
})
