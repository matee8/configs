return {
    cmd = { "haskell-language-server-wrapper", "--lsp" },
    filetypes = { "haskell", "lhaskell" },
    root_dir = function(bufnr, on_dir)
        on_dir(
            vim.fs.root(
                bufnr,
                function(name)
                    return name == "hie.yaml"
                        or name == "cabal.project"
                        or name:match("%.cabal$") ~= nil
                end
            )
        )
    end,
}
