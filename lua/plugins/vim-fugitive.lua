return {
	"tpope/vim-fugitive",
	-- Load on specific Git commands
	cmd = { "G", "Git", "Gdiffsplit", "Gread", "Gwrite", "Ggrep", "GMove", "GDelete", "GBrowse" },
	-- Optional: Load on specific keybinds
	keys = {
		{ "<leader>gg", ":Git<CR>", desc = "Git Status" },
	},
}
