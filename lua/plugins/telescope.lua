return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "0.1.x",
        event = "VeryLazy",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "stevearc/aerial.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
            "nvim-telescope/telescope-live-grep-args.nvim",
        },
        config = function()
            local actions = require('telescope.actions')
            require('telescope').setup({
                extensions = {
                    fzf = {
                        fuzzy = true,
                        override_generic_sorter = true,
                        override_file_sorter = true,
                        case_mode = "smart_case",
                    },
                    live_grep_args = {
                        -- Customize ripgrep arguments here if needed
                    },
                    aerial = {
                        -- Set the width of the first two columns (the second
                        -- is relevant only when show_columns is set to 'both')
                        col1_width = 4,
                        col2_width = 30,
                        -- How to format the symbols
                        format_symbol = function(symbol_path, filetype)
                            if filetype == "json" or filetype == "yaml" then
                                return table.concat(symbol_path, ".")
                            else
                                return symbol_path[#symbol_path]
                            end
                        end,
                        -- Available modes: symbols, lines, both
                        show_columns = "both",
                    },
                defaults = {
                    mappings = {
                        i = {
                            -- Mouse mappings in insert mode
                            ["<LeftMouse>"] = actions.select_default,
                            ["<ScrollWheelUp>"] = actions.move_selection_previous,
                            ["<ScrollWheelDown>"] = actions.move_selection_next,
                            ["<C-ScrollWheelUp>"] = actions.preview_scrolling_up,
                            ["<C-ScrollWheelDown>"] = actions.preview_scrolling_down,
                        },
                        n = {
                            -- Mouse mappings in normal mode
                            ["<LeftMouse>"] = actions.select_default,
                            ["<ScrollWheelUp>"] = actions.move_selection_previous,
                            ["<ScrollWheelDown>"] = actions.move_selection_next,
                            ["<C-ScrollWheelUp>"] = actions.preview_scrolling_up,
                            ["<C-ScrollWheelDown>"] = actions.preview_scrolling_down,
                        },
                    },
               },
           },
            })

            require('telescope').load_extension('fzf')
            require('telescope').load_extension('live_grep_args')
            require('telescope').load_extension('aerial')
        end,
    },
}
