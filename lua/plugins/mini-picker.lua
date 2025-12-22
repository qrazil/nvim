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
			{ window = { config = win_config } },
			require("mini.extra").setup({}),
		})
		-- MiniPick
		local pick = require("mini.pick")

		vim.keymap.set("n", "<leader>ff", function()
			pick.builtin.files()
		end, { desc = "Find files" })
		vim.keymap.set("n", "<leader>fr", function()
			pick.builtin.resume()
		end, { desc = "Resume picker" })
		vim.keymap.set("n", "<leader>fd", function()
			pick.builtin.grep_live({ scope = "current" })
		end, { desc = "Live Grep current buffer" })
		vim.keymap.set("n", "<leader>fg", function()
			pick.builtin.grep_live()
		end, { desc = "Live Grep" })
		vim.keymap.set("n", "<leader>fv", function()
			pick.builtin.grep_live({
				-- You may need to customize this for buffer list grep
				source = function()
					local bufs = vim.tbl_filter(function(buf)
						return vim.api.nvim_buf_is_loaded(buf)
					end, vim.api.nvim_list_bufs())
					return vim.tbl_map(function(buf)
						return vim.api.nvim_buf_get_name(buf)
					end, bufs)
				end,
			})
		end, { desc = "Live Buffer Grep" })
		vim.keymap.set("n", "<leader>fq", function()
			pick.builtin.quickfix()
		end, { desc = "Fuzzy find in quickfix list" })
		vim.keymap.set("n", "<leader>fb", function()
			pick.builtin.buffers()
		end, { desc = "Find buffers" })
		vim.keymap.set("n", "<leader>fh", function()
			pick.builtin.git_files()
		end, { desc = "Git Files" })
	end,
}
