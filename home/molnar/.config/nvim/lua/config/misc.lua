vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
    group = vim.api.nvim_create_augroup("UserHighlightOp", { clear = true }),
    callback = function() vim.hl.hl_op({ timeout = 500 }) end,
})
