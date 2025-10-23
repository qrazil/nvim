return {
    "karb94/neoscroll.nvim",
    event = 'BufReadPost',
    config = function()
        require("neoscroll").setup({
            mappings = { -- Keys to be mapped to their corresponding default scrolling animation
                '<C-u>', '<C-d>',
                '<C-b>', '<C-f>',
                '<C-y>', '<C-e>',
                'zt', 'zz', 'zb',
            },
            hide_cursor = true,    -- Hide cursor while scrolling
            stop_eof = true,       -- Stop at <EOF> when scrolling downwards
            respect_scrolloff = false, -- Stop scrolling when the cursor reaches the scrolloff margin of the file
            cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
            duration_multiplier = 1.0, -- Global duration multiplier
            easing = 'sine',       -- Default easing function
            pre_hook = nil,        -- Function to run before the scrolling animation starts
            post_hook = nil,       -- Function to run after the scrolling animation ends
            performance_mode = false, -- Disable "Performance Mode" on all buffers.
            ignored_events = {     -- Events ignored while scrolling
                'WinScrolled', 'CursorMoved'
            },
        })

        -- Remap mouse wheel to animated scroll
        -- The keymaps can be set directly inside the config function
        vim.keymap.set({ "n", "i" }, "<ScrollWheelUp>",
            function() require("neoscroll").scroll(-10, { move_cursor = false, duration = 100, easing = 'cubic' }) end,
            { silent = true })
        vim.keymap.set({ "n", "i" }, "<ScrollWheelDown>",
            function() require("neoscroll").scroll(10, { move_cursor = false, duration = 100, easing = 'cubic' }) end,
            { silent = true })
    end
}
