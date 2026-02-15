return {
	"nvim-mini/mini.nvim",
	version = "*",
	config = function()
		-- Configure mini.pick
		local win_config = function()
			local height = math.floor(0.618 * vim.o.lines)
			local width = math.floor(0.618 * vim.o.columns)
			return {
				anchor = "NW",
				height = height,
				width = width,
				row = math.floor(0.5 * (vim.o.lines - height)),
				col = math.floor(0.5 * (vim.o.columns - width)),
			}
		end
		require("mini.pick").setup({
			mappings = {
				-- These specific keys are recognized by the picker's internal loop
				move_down = "<ScrollWheelDown>",
				move_up = "<ScrollWheelUp>",
				scroll_down = "<S-Down>",
				scroll_up = "<S-Up>",
			},
			{ window = { config = win_config } },
			require("mini.extra").setup({}),
		})
		-- MiniPick
		local pick = require("mini.pick")
		local extra = require("mini.extra")

		vim.keymap.set("n", "<leader>ff", function()
			pick.builtin.files()
		end, { desc = "Find files" })

		vim.keymap.set("n", "<leader>fr", function()
			pick.builtin.resume()
		end, { desc = "Resume picker" })

		vim.keymap.set("n", "<leader>fg", function()
			pick.builtin.grep_live({ scope = "current" })
		end, { desc = "Live Grep current buffer" })

		vim.keymap.set("n", "<leader>gf", function()
			extra.pickers.git_files({ scope = "modified", "deleted" })
		end, { desc = "Find Modified Git Files" })

		vim.keymap.set("n", "<leader>gc", function()
			extra.pickers.git_commits({ path = vim.api.nvim_buf_get_name(0) })
		end, { desc = "Find Git Commits" })

		vim.keymap.set("n", "<leader>gh", function()
			extra.pickers.git_hunks({ path = vim.api.nvim_buf_get_name(0) })
		end, { desc = "Find Current Git Hunks" })

		vim.keymap.set("n", "<leader>gb", function()
			extra.pickers.git_branches()
		end, { desc = "Find Git Branches" })

		vim.keymap.set("n", "<leader>fe", function()
			extra.pickers.explorer()
		end, { desc = "File Explorer" })

		vim.keymap.set("n", "<leader>fq", function()
			extra.pickers.list({ scope = "quickfix" })
		end, { desc = "Find quickfix List" })

		vim.keymap.set("n", "<leader>fb", function()
			pick.builtin.buffers()
		end, { desc = "Find buffers" })
	end,
}
