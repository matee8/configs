vim.pack.add({'https://github.com/nvim-treesitter/nvim-treesitter'})

require("nvim-treesitter").install(
    {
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
    }
)

vim.api.nvim_create_autocmd('FileType', {
    pattern = {
        'bash',
        'c',
        'css',
        'html',
        'javascript',
        'typescript',
        'jsx',
        'lua',
        'markdown',
        'python',
        'rust',
        'sql'
    },
    callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})
