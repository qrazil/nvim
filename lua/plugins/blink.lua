return {
	"saghen/blink.cmp",
	version = "*",
	-- enabled = false, -- Set to true to use it!
	dependencies = {
		"milanglacier/minuet-ai.nvim",
		"giuxtaposition/blink-cmp-copilot",
	},
	config = function()
		-- 1. Function to force clear all possible background groups
		local function set_blink_transparency()
			local hl_groups = {
				"BlinkCmpMenu",
				"BlinkCmpMenuBorder",
				"BlinkCmpDoc",
				"BlinkCmpDocBorder",
				"NormalFloat", -- Often the culprit for inherited backgrounds
				"Pmenu", -- Fallback for many completion menus
			}
			for _, group in ipairs(hl_groups) do
				vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
			end
		end

		-- 2. Apply immediately and on colorscheme change
		set_blink_transparency()
		vim.api.nvim_create_autocmd("ColorScheme", {
			callback = set_blink_transparency,
		})

		require("minuet").setup({
			-- Example for OpenAI (change to your preferred provider)
			provider = "claude",
			provider_options = {
				openai = {
					model = "claude-3-7-sonnet-20250224", -- Latest 3.7 Sonnet identifier
					max_tokens = 512,
				},
			},
		})

		require("blink.cmp").setup({
			keymap = {
				preset = "none", -- We'll define them manually for full control
				["<Tab>"] = { "select_and_accept", "fallback" },
				["<S-Tab>"] = { "select_prev", "fallback" },
				["<C-j>"] = { "select_next", "fallback" },
				["<C-k>"] = { "select_prev", "fallback" },
				["<Down>"] = { "select_next", "fallback" },
				["<Up>"] = { "select_prev", "fallback" },
				["<S-k>"] = { "scroll_documentation_up", "fallback" },
				["<S-j>"] = { "scroll_documentation_down", "fallback" },
				["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
				["<CR>"] = { "accept", "fallback" },
				["<C-a"] = require("minuet").make_blink_map(),
			},
			completion = {
				ghost_text = { enabled = true },
				accept = { auto_brackets = { enabled = true } },
				menu = {
					enabled = true,
					border = "rounded", -- You can use 'single', 'double', 'rounded'
					draw = {
						columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
					},
					-- 3. Pointing everything to our cleared groups
					winhighlight = "Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
				},
				documentation = {
					auto_show = true,
					window = {
						winhighlight = "Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
					},
				},
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer", "copilot", "minuet" },
				providers = {
					copilot = {
						name = "copilot",
						module = "blink-cmp-copilot",
						score_offset = 100,
						async = true,
					},
					minuet = {
						name = "minuet",
						module = "minuet.blink",
						async = true,
						-- Should match minuet.config.request_timeout * 1000,
						-- since minuet.config.request_timeout is in seconds
						timeout_ms = 3000,
						score_offset = 50, -- Gives minuet higher priority among suggestions
					},
				},
			},
			signature = { enabled = true, window = { border = "rounded" } },
			fuzzy = { implementation = "prefer_rust_with_warning" },
		})
	end,
}
