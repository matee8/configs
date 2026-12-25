local servers = {
    "clangd",
    "pyright",
    "rust-analyzer",
    "texlab",
    "hls",
    "ocamllsp",
}

vim.lsp.enable(vim.tbl_filter(
    function(name)
        return vim.fn.executable(vim.lsp.config[name].cmd[1]) == 1
    end,
    servers
))
