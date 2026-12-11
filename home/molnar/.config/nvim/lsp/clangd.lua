return {
    cmd = { "clangd", "--background-index", "--header-insertion=never" },
    root_markers = {
        ".clangd",
        ".clang-format",
        "compile_commands.json",
        "compile_flags.txt",
    },
    filetypes = { "c", "cpp" },
    flags = {
        debounce_text_changes = 20,
    },
    capabilities = {
        textDocument = {
            completion = {
                editsNearCursor = true,
            },
        },
    },
}
