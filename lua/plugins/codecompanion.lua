return {
	"olimorris/codecompanion.nvim",
	-- version = "v17.33.0",
	-- enabled = false,
	opts = {},
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	config = function()
		require("codecompanion").setup({
			strategies = {
				chat = {
					adapter = {
						name = "copilot",
						-- model = "claude-sonnet-4",
						model = "gpt-4.1",
					},
				},
			},
			display = {
				chat = {
					separator = "─", -- The separator between the different messages in the chat buffer
					show_context = true, -- Show context (from slash commands and variables) in the chat buffer?
					show_header_separator = false, -- Show header separators in the chat buffer? Set this to false if you're using an external markdown formatting plugin
					show_settings = false, -- Show LLM settings at the top of the chat buffer?
					show_token_count = true, -- Show the token count for each response?
					show_tools_processing = true, -- Show the loading message when tools are being executed?
					start_in_insert_mode = false, -- Open the chat buffer in insert mode?
					icons = {
						buffer_pin = " ",
						buffer_watch = "👀 ",
					},
					opts = {
						completion_provider = "cmp", -- blink|cmp|coc|default
					},

					-- Alter the sizing of the debug window
					debug_window = {
						---@return number|fun(): number
						width = vim.o.columns - 5,
						---@return number|fun(): number
						height = vim.o.lines - 2,
					},

					-- Options to customize the UI of the chat buffer
					window = {
						layout = "float", -- float|vertical|horizontal|buffer
						position = nil, -- left|right|top|bottom (nil will default depending on vim.opt.splitright|vim.opt.splitbelow)
						border = "single",
						height = 0.8,
						width = 0.45,
						relative = "editor",
						full_height = false, -- when set to false, vsplit will be used to open the chat buffer vs. botright/topleft vsplit
						sticky = false, -- when set to true and `layout` is not `"buffer"`, the chat buffer will remain opened when switching tabs
						opts = {
							breakindent = true,
							cursorcolumn = false,
							cursorline = false,
							foldcolumn = "0",
							linebreak = true,
							list = false,
							numberwidth = 1,
							signcolumn = "no",
							spell = false,
							wrap = true,
						},
					},
				},
				action_palette = {
					width = 95,
					height = 10,
					prompt = "Prompt ", -- Prompt used for interactive LLM calls
					provider = "mini_pick", -- Can be "default", "telescope", "fzf_lua", "mini_pick" or "snacks". If not specified, the plugin will autodetect installed providers.
					opts = {
						show_default_actions = true, -- Show the default actions in the action palette?
						show_default_prompt_library = true, -- Show the default prompt library in the action palette?
						title = "CodeCompanion actions", -- The title of the action palette
					},
				},
			},
			memory = {
				default = {
					description = "Collection of common files for all projects",
					files = {
						".clinerules",
						".cursorrules",
						".goosehints",
						".rules",
						".windsurfrules",
						".github/copilot-instructions.md",
						"AGENT.md",
						"AGENTS.md",
						{ path = "CLAUDE.md", parser = "claude" },
						{ path = "CLAUDE.local.md", parser = "claude" },
						{ path = "~/.claude/CLAUDE.md", parser = "claude" },
					},
				},
			},
		})
	end,
}
