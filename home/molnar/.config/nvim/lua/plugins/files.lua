vim.pack.add({ "https://github.com/nvim-mini/mini.files" })

require("mini.files").setup({
    mappings = {
        close = "<C-c>",
    },
})

vim.keymap.set("n", "<leader>ee", function() MiniFiles.open() end, {
    silent = true,
    desc = "Open file browser",
})
