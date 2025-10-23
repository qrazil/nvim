-- lua/config/keymaps.lua

local map = vim.api.nvim_set_keymap

-- Basic functions
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })
map("i", "jk<cr>", "<Esc>", { desc = "Exit insert mode" })

-- Window management
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })
map("n", "<leader>se", "<C-w>=", { desc = "Balance splits" })
map("n", "<leader>sc", "<cmd>close<cr>", { desc = "Close split" })

-- Buffer navigation
map("n", "<leader><Tab>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader><S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bd<cr>", { desc = "Delete buffer" })

-- Visual mode
-- Move selected text up and down
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move text down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move text up" })

-- Toggle features
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file tree" })

-- Plugin manager
map("n", "<leader>ps", "<cmd>Lazy sync<cr>", { desc = "Sync plugins" })
map("n", "<leader>ms", "<cmd>Mason<cr>", { desc = "Open Mason" })

-- Telescope

map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live Grep" })
map("n", "<leader>fv", "<cmd>lua require('telescope.builtin').live_grep({ grep_open_files = true })<cr>",
	{ desc = "Live Buffer Grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Find recent files" })

-- Copilot Chat
map("n", "<leader>cc", "<cmd>CopilotChatToggle<cr>", { desc = "Copilot Chat Toggle" })
map("n", "<leader>cr", "<cmd>CopilotChatReset<cr>", { desc = "Copilot Chat Reset" })
map("n", "<leader>cm", "<cmd>CopilotChatModels<cr>", { desc = "Copilot Chat Models" })



-- Fzf-lua mappings
-- with the plugin
