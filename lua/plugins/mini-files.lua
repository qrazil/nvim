return {
	"nvim-mini/mini.files",
	version = false, -- use main branch
	-- enabled = false,
	config = function()
		require("mini.files").setup({
			windows = {
				-- Adjust winblend value (0-100) for transparency
				winblend = 100,
			},
			width = 35,
		})
		-- Updated configuration to clearly define the toggle behavior
		local toggle_mini_files = function()
			if not MiniFiles.close() then
				-- Determine the directory to open
				local current_dir = vim.fn.expand("%:p:h")
				-- If unnamed buffer, use current working directory, otherwise use file directory
				local dir_to_open = (vim.api.nvim_buf_get_name(0) == "") and vim.fn.getcwd() or current_dir

				-- Open mini.files at the calculated directory
				-- The second argument 'false' prevents changing Neovim's global CWD
				MiniFiles.open(dir_to_open, false)
			end
		end

		-- Use the new toggle function
		vim.keymap.set("n", "<Leader>e", toggle_mini_files, { desc = "Toggle Mini Files explorer" })
	end,
}
