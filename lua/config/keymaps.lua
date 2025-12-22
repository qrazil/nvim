-- lua/config/keymaps.lua

local map = vim.api.nvim_set_keymap

-- Basic functions
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })
map("n", "<leader>ll", ":lua vim.diagnostic.open_float()<Enter>", { desc = "diagnostics" })
map("n", "<leader>]]", ":lua vim.diagnostic.goto_next()<Enter>", { desc = "diagnostics" })
map("n", "<leader>[[", ":lua vim.diagnostic.goto_prev()<Enter>", { desc = "diagnostics" })

-- Window management
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })
map("n", "<leader>se", "<C-w>=", { desc = "Balance splits" })
map("n", "<leader>sc", "<cmd>close<cr>", { desc = "Close split" })

-- Toggle features
-- map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file tree" })

-- Plugin manager
map("n", "<leader>ps", "<cmd>Lazy sync<cr>", { desc = "Sync plugins" })
map("n", "<leader>ms", "<cmd>Mason<cr>", { desc = "Open Mason" })

-- Fzf-lua
-- map("n", "<leader>ff", ":lua require('fzf-lua').files()<Enter>", { desc = "Find files" })
-- map("n", "<leader>fd", "<cmd>FzfLua lgrep_curbuf<CR>", { silent = true, desc = "Live Grep current buffer" })
-- map("n", "<leader>fg", ":lua require('fzf-lua').live_grep()<Enter>", { desc = "Live Grep" })
-- map(
-- 	"n",
-- 	"<leader>fv",
-- 	":lua require('fzf-lua').live_grep({cmd = 'rg --no-heading --line-number --color=always --smart-case --',files = ('fzf-lua.buffers').get_buffer_list()})<cr>",
-- 	{ desc = "Live Buffer Grep" }
-- )
-- map("n", "<leader>fq", "<cmd>FzfLua quickfix<CR>", { silent = true, desc = "Fuzzy find in quickfix list" })
-- map("n", "<leader>fb", ":lua require('fzf-lua').buffers()<cr>", { desc = "Find buffers" })
-- map("n", "<leader>fh", ":lua require('fzf-lua').git_files()<cr>", { desc = "Git Files" })
-- map("n", "<leader>fr", ":lua require('fzf-lua').oldfiles({cwd_only=true})<cr>", { desc = "Find recent files" })

--CopilotChat
-- map("n", "<leader>cc", "<cmd>CopilotChatToggle<cr>", { desc = "AI Chat Toggle" })
-- map("n", "<leader>ca", "<cmd>CopilotChatModels<cr>", { desc = "AI Chat Actions" })

-- CodeCompanionChat Chat
-- map("n", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "AI Chat Toggle" })
-- map("n", "<leader>ca", "<cmd>CodeCompanionActions<cr>", { desc = "AI Chat Actions" })

-- Avante Chat
map("n", "<leader>cc", "<cmd>AvanteToggle<cr>", { desc = "AI Chat Toggle" })
map("n", "<leader>ca", "<cmd>AvanteModels<cr>", { desc = "AI Models Select" })

-- Vim fugitive
map("n", "<leader>gg", ":G<cr>", { desc = "Open VIM fugitive" })

--Buffer Manager
map(
	"n",
	"<leader>b",
	"<cmd>lua require('buffer_manager.ui').toggle_quick_menu()<cr>",
	{ desc = " Toggle Buffer Manager" }
)
