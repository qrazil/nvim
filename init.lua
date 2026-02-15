require("config.lazy")
require("config.keymaps")

-- For Lua config (init.lua)
vim.opt.mouse = "a"
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.wo.relativenumber = true
vim.o.ignorecase = true -- Enable case-insensitive matching
vim.o.smartcase = true -- Enable smart case (case-sensitive only if uppercase is used)
vim.o.smoothscroll = true
