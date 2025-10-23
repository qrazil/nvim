return{
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require("lualine").setup({
        options = {
         	theme = "auto", -- Can also be "auto" to detect automatically.
		tabline = nil,
        }
	
      })
   end,
}
