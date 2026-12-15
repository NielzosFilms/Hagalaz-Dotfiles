-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

vim.opt.relativenumber = false
vim.g.autoformat = false

-- Square borders on floating windows (LSP hover/diagnostics, snacks pickers,
-- notifications and inputs, blink completion, mason all follow this).
vim.o.winborder = "single"

vim.g.python_recommended_style = 0
vim.g.rust_recommended_style = 0
