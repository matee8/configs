vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

require("nvim-treesitter").install({
    "bash",
    "c",
    "css",
    "html",
    "javascript",
    "lua",
    "markdown",
    "markdown_inline",
    "printf",
    "python",
    "query",
    "rust",
    "sql",
    "vimdoc",
    "ocaml",
    "ocaml_interface",
})

vim.api.nvim_create_autocmd("FileType", {
    callback = function(ev)
        if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = require("nvim-treesitter").indentexpr
        end
    end,
})
