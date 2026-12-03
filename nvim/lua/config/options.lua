-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

vim.opt.relativenumber = false
vim.g.autoformat = false

-- dev-setup: ergänzt, was LazyVim nicht schon so setzt
vim.opt.termguicolors = true
vim.opt.colorcolumn = "100"
vim.opt.scrolloff = 8
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.guicursor = "a:block-blinkon0"
vim.opt.swapfile = false

-- Sprach-Extras
vim.g.lazyvim_prettier_needs_config = true
vim.g.lazyvim_php_lsp = "intelephense"
