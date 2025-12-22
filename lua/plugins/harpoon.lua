return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2", -- Important: use the harpoon2 branch for modern Nvim config
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {
		menu = {
			-- Optional: customize the width of the quick menu
			width = vim.api.nvim_win_get_width(0) - 4,
		},
		settings = {
			save_on_toggle = true, -- Optional: save the list automatically when opening/closing the menu
		},
	},
	keys = function()
		local keys = {
			{
				"<leader>ha",
				function()
					require("harpoon"):list():add()
				end,
				desc = "Harpoon File",
			},
			{
				"<leader>he",
				function()
					local harpoon = require("harpoon")
					harpoon.ui:toggle_quick_menu(harpoon:list())
				end,
				desc = "Harpoon Quick Menu",
			},
			{
				"<leader>hp", -- Example of cycling prev
				function()
					require("harpoon"):list():prev()
				end,
				desc = "Harpoon Prev",
			},
			{
				"<leader>hn", -- Example of cycling next
				function()
					require("harpoon"):list():next()
				end,
				desc = "Harpoon Next",
			},
		}

		-- Add keymaps for direct navigation to files 1-9 dynamically
		for i = 1, 9 do
			table.insert(keys, {
				("<leader>%d"):format(i),
				function()
					require("harpoon"):list():select(i)
				end,
				desc = ("Harpoon to File %d"):format(i),
			})
		end

		return keys
	end,
	config = function(_, opts)
		require("harpoon"):setup(opts) -- Pass the options defined above to the setup function
	end,
}
