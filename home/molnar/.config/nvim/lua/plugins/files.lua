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

vim.api.nvim_create_autocmd("User", {
    pattern = "MiniFilesWindowOpen",
    callback = function(args)
        local win = args.data.win_id
        vim.wo[win].scrolloff = 0
        vim.wo[win].scrolloffpad = 0
    end,
})
