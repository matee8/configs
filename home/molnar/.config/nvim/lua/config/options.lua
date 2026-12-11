local opt = vim.o

-- Appearance
opt.cursorline = true
opt.number = true
opt.relativenumber = true
opt.scrolloff = 99
opt.scrolloffpad = 1
opt.signcolumn = "yes"
opt.colorcolumn = "100"
opt.pumheight = 10
opt.pumwidth = 30
opt.pumblend = 20
opt.pumborder = "single"
opt.list = true
opt.splitright = true
opt.splitbelow = true
vim.opt.shortmess:append("I")
opt.wrap = false
opt.statusline = "%=%t"
opt.winborder = "single"
vim.g.loaded_nvim_dir_plugin = 1

-- Indentation
opt.autoindent = true
opt.smartindent = true
opt.shiftround = true
opt.expandtab = true
opt.shiftwidth = 0
opt.tabstop = 4

-- Time
opt.updatetime = 200
opt.timeoutlen = 500

-- Fold
opt.foldenable = true
opt.foldlevel = 99
opt.foldmethod = "expr"
opt.foldexpr = vim.treesitter.foldexpr

-- Diff
vim.opt.diffopt:append({ "iwhite", "linematch:60" })
vim.opt.clipboard:append(vim.env.SSH_TTY and "" or "unnamedplus")

-- Saving
opt.confirm = true
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.undolevels = 10000

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Input / output
opt.mouse = ""
opt.visualbell = true
vim.opt.clipboard:append(vim.env.SSH_TTY and "" or "unnamedplus")
