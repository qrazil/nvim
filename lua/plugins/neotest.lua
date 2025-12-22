return {
	"nvim-neotest/neotest",
	lazy = true,
	enabled = false,
	event = "BufReadPost",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"antoinemadec/FixCursorHold.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
}
