return {
	"ibhagwan/fzf-lua",
	enabled = false,
	-- optional for icon support
	dependencies = { "nvim-tree/nvim-web-devicons" },
	-- or if using mini.icons/mini.nvim
	-- dependencies = { "nvim-mini/mini.icons" },
	config = function()
		local force_no_ignore = function(selected, inst)
			local rg_opts = inst.opts.rg_opts or ""
			local find_opts = inst.opts.find_opts or ""
			local message = "Ignoring .gitignore: Enabled"
			local updated = false

			-- Check and update rg_opts
			if not string.find(rg_opts, "--no%-ignore") then
				rg_opts = rg_opts .. " --no-ignore"
				inst.opts.rg_opts = rg_opts
				updated = true
			end

			-- Check and update find_opts (used by 'files' picker default source)
			if not string.find(find_opts, "--no%-ignore") then
				find_opts = find_opts .. " --no-ignore"
				inst.opts.find_opts = find_opts
				updated = true
			end

			if updated then
				vim.notify(message)
				-- Reload the picker to apply the changes
				inst:reload()
			else
				vim.notify(message .. " (already active)")
			end
		end
		local switch_to_grep = function(selected, inst)
			local input = inst:get_input()
			require("fzf-lua").live_grep({ query = input })
		end
		local toggle_invert_match = function(selected, inst)
			-- 'inst.opts' contains the current options passed to fzf/rg
			local rg_opts = inst.opts.rg_opts or ""

			if string.find(rg_opts, "--invert-match") or string.find(rg_opts, "-v") then
				-- If already inverted, remove the flags to go back to normal search
				rg_opts = string.gsub(rg_opts, "%s*%-v", "")
				rg_opts = string.gsub(rg_opts, "%s*%-%-invert%-match", "")
				vim.notify("Exclusion mode disabled (normal search)")
			else
				-- If not inverted, add the flag
				rg_opts = rg_opts .. " --invert-match"
				vim.notify("Exclusion mode enabled (-v)")
			end

			-- Update the picker instance with the new rg_opts and resume the search
			inst.opts.rg_opts = rg_opts
			-- The 'reload' action tells fzf to re-run the source command with new options
			inst:reload()
		end
		require("fzf-lua").setup({
			actions = {
				-- Apply the custom action to the 'files' picker
				files = {
					["ctrl-x"] = switch_to_grep,
					["ctrl-i"] = force_no_ignore,
				},
				-- Apply the same custom action to the 'buffers' picker
				buffers = {
					["ctrl-x"] = switch_to_grep,
				},
				live_grep = {
					["ctrl-v"] = toggle_invert_match,
					["ctrl-i"] = force_no_ignore,
				},
			},
			keymap = {
				fzf = {
					-- use ctrl-q to select all items and convert to quickfix list
					["ctrl-q"] = "select-all+accept",
					["ctrl-a"] = "toggle-all",
					-- ["ctrl-g"] = "toggle-ignore",
				},
			},
		})
	end,
}
