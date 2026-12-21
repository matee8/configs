local set_keymap = vim.keymap.set

set_keymap(
    {
        "i",
    },
    "<C-c>",
    "<Esc>",
    {
        silent = true,
    }
)

set_keymap("i", "<C-h>", "<Left>", {
    silent = true,
})
set_keymap("i", "<C-j>", "<Down>", {
    silent = true,
})
set_keymap("i", "<C-k>", "<Up>", {
    silent = true,
})
set_keymap("i", "<C-l>", "<Right>", {
    silent = true,
})

set_keymap("n", ";", ":", {
    silent = true,
})

set_keymap("x", "<leader>p", [["_dP]], { desc = "Paste without yank" })

set_keymap("n", "<leader>d", '"_dd', {
    silent = true,
    desc = "Delete without yank",
})

set_keymap("i", "<C-Space>", "<Nop>", {
    silent = true,
})

set_keymap("n", "<leader>tt", "<cmd>tab term<cr>", {
    silent = true,
})

set_keymap("t", "<Esc>", "<C-\\><C-n>")

set_keymap("n", "<leader>ee", "<cmd>e %:p:h<cr>", { desc = "Open file's directory" })
