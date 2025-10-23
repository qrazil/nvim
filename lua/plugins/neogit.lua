return {
    "NeogitOrg/neogit",
    lazy = true,
    event = 'BufReadPost',
    dependencies = {
        "nvim-lua/plenary.nvim",    -- required
        "sindrets/diffview.nvim",   -- optional - Diff integration
        "nvim-telescope/telescope.nvim" -- optional - Telescope integration
    },
}
