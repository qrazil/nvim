return {
	"saghen/blink.cmp",
	version = "*", -- use v1.* for the latest stable version
	enabled = false,
	dependencies = {
		"giuxtaposition/blink-cmp-copilot",
		-- Optional: add snippet engine integration (e.g., LuaSnip)
		-- { 'L3MON4D3/LuaSnip' },
	},
	config = function()
		--         -- Returns a table with each colorscheme and the palette associated with it
		-- local palettes = require('nightfox.palette').load()
		--
		-- Returns the palette of the specified colorscheme

		-- local colors = require("nightfox.colors").load("nightfox")
		require("blink.cmp").setup({
			completion = {
				ghost_text = { enabled = true },
				menu = {
					enabled = true,
					winblend = 10,
					winhighlight = "Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
				},
				documentation = {
					winblend = 10,
				},
			},
			sources = {
				-- Add 'copilot' to your default sources list
				default = { "lsp", "path", "snippets", "buffer", "copilot", "codecompanion" },
				providers = {
					copilot = {
						name = "copilot",
						module = "blink-cmp-copilot",
						score_offset = 100, -- Adjust priority as needed
						async = true,
					},
				},
			},
		})
	end,
}
