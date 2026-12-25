-- Enable every config in lsp/ whose server is installed.
local servers = {}
for _, file in ipairs(vim.api.nvim_get_runtime_file("lsp/*.lua", true)) do
    local name = vim.fn.fnamemodify(file, ":t:r")
    if vim.fn.executable(vim.lsp.config[name].cmd[1]) == 1 then
        table.insert(servers, name)
    end
end
vim.lsp.enable(servers)
