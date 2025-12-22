return {
	"j-morano/buffer_manager.nvim",
	event = "BufReadPre",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		require("buffer_manager").setup({})
	end,
}
