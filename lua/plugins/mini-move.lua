return {
	"nvim-mini/mini.move",
	version = false,
	config = function()
		require("mini.move").setup({
			mappings = {
				left = "<C-h>",
				right = "<C-l>",
				down = "<C-j>",
				up = "<C-k>",
				line_left = "H",
				line_right = "L",
				line_down = "J",
				line_up = "K",
			},
			options = {
				reindent_linewise = true,
			},
		})
	end,
}
