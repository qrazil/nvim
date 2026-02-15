return {
	"lewis6991/gitsigns.nvim",
	event = "BufReadPre",
	-- enabled = false,
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		require("gitsigns").setup({
			-- Customize signs with Unicode characters
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "-" },
				topdelete = { text = "^" },
				changedelete = { text = "*" },
				untracked = { text = "!" },
			},
			signcolumn = true,
			numhl = true,
			linehl = false,
			word_diff = false, -- Enable intra-line word diff
			current_line_blame = true, -- Show blame on current line
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol", -- Show blame on the far right
			},
			on_attach = function(bufnr)
				local gs = package.loaded.gitsigns

				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
				end

				-- Suggested keymaps for navigation, actions, previews, and toggles
				map("n", "]c", gs.next_hunk, "Next Hunk")
				map("n", "[c", gs.prev_hunk, "Prev Hunk")
				map("n", "<leader>hs", gs.stage_hunk, "Stage Hunk")
				map("v", "<leader>hs", function()
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Stage Hunk")
				map("n", "<leader>hr", gs.reset_hunk, "Reset Hunk")
				map("v", "<leader>hr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Reset Hunk")
				map("n", "<leader>hS", gs.stage_buffer, "Stage Buffer")
				map("n", "<leader>hu", gs.undo_stage_hunk, "Undo Last Stage")
				map("n", "<leader>hR", gs.reset_buffer, "Reset Buffer")
				map("n", "<leader>hp", gs.preview_hunk, "Preview Hunk")
				map("n", "<leader>hd", gs.diffthis, "Diff This")
				map("n", "<leader>hD", function()
					gs.diffthis("~")
				end, "Diff Against Base")
				map("n", "<leader>hb", gs.blame_line, "View Blame")
				map("n", "<leader>tg", gs.toggle_signs, "Toggle Signs")
				map("n", "<leader>tw", gs.toggle_word_diff, "Toggle Word Diff")
				map("n", "<leader>tl", gs.toggle_linehl, "Toggle Line Highlight")
				map("n", "<leader>tb", gs.toggle_current_line_blame, "Toggle Line Blame")
				map("n", "<leader>td", gs.toggle_deleted, "Toggle Deleted")
				map("n", "<leader>ta", function()
					gs.toggle_word_diff()
					gs.toggle_linehl()
					gs.toggle_deleted()
				end, "Toggle All")
				map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select Hunk")
			end,
		})
	end,
}
