return {
	"nvim-mini/mini.diff",
	version = "*",
	enabled = false,
	config = function()
		require("mini.diff").setup()
		-- Example: Define global keymaps to use mini.diff functions
		-- vim.keymap.set("n", "<leader>dn", function()
		-- 	require("mini.diff").goto_next_hunk()
		-- end, { desc = "Go to next diff hunk" })
		-- vim.keymap.set("n", "<leader>dp", function()
		-- 	require("mini.diff").goto_prev_hunk()
		-- end, { desc = "Go to previous diff hunk" })
		vim.keymap.set("n", "<leader>dd", function()
			require("mini.diff").toggle_overlay()
		end, { desc = "Toggle mini.diff overlay" })
	end,
}
