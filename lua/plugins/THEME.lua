return{
	{
	"EdenEast/nightfox.nvim", -- lazy
	lazy = false,
	name = "nightfox",
	--enabled = false,
	priority = 1000,
	config = function()
	    require("nightfox").setup({ 
		options = {
			transparent = true,
			terminal_colors = true,
		},
		styles = {
	    	  comments = "italic",
	    	  keywords = "bold",
	    	  types = "italic,bold",
		}
	    })
	-- load the colorscheme here
	vim.cmd([[colorscheme nightfox]])
	end,
	},
	{
	  "folke/tokyonight.nvim",
	  lazy = false,
	  enabled = false,
	  priority = 1000,
	  opts = {
		transparent = true,
	  },
	},
	{
	  "rebelot/kanagawa.nvim",
	  lazy = false,
	  enabled = false,
	  priority = 1000,
	  opts = {
	     transparent = true,
	  },
  	},
	{
	  "catppuccin/nvim", 
	  name = "catppuccin", 
	  enabled = false,
	  priority = 1000,
	  opts = {
	  	transparent_background = true,
	  }
	},
	{
	  "loctvl842/monokai-pro.nvim",
	  enabled = false,
	  config = function()
	    require("monokai-pro").setup({
	      transparent_background = true,
	    })
	   vim.cmd([[colorscheme monokai-pro-octagon]])
	  end
	},
        {
	  "neanias/everforest-nvim",
	  version = false,
	  lazy = false,
	  enabled = false,
	  priority = 1000, -- make sure to load this before all the other start plugins
	  -- Optional; default configuration will be used if setup isn't called.
	  config = function()
	    require("everforest").setup({
	      transparent_background_level = 1,
	    })
	  end,
	},
	{
	  "navarasu/onedark.nvim",
	  priority = 1000, -- make sure to load this before all the other start plugins
	  enabled = false,
	  config = function()
	    require('onedark').setup {
	      style = 'darker',
	      transparent = true,
	      term_colors = true,
	    }
	    -- Enable theme
	    require('onedark').load()
	    vim.cmd([[colorscheme onedark]])
	  end
	},
	{
	  'f4z3r/gruvbox-material.nvim',
	  name = 'gruvbox-material',
	  lazy = false,
	  enabled = false,
	  priority = 1000,
	  opts = {
		  background = {
			  transparent = true,
		  },
		  contrast = "hard",        -- set contrast, can be any of "hard", "medium", "soft"
		  comments = {
		    italics = true,           -- enable italic comments
		  },
	  },
	},
	{ 
		"ellisonleao/gruvbox.nvim", 
		priority = 1000,
		Lazy = false,
		enabled = false,
		config = function()
		   require("gruvbox").setup({
			transparent_mode = true,
			terminal_colors = true,
		})
		vim.cmd("colorscheme gruvbox")
		end,
	},
	{
	  'projekt0n/github-nvim-theme',
	  name = 'github-theme',
	  enabled = false,
	  lazy = false, -- make sure we load this during startup if it is your main colorscheme
	  priority = 1000, -- make sure to load this before all the other start plugins
	  config = function()
	    require('github-theme').setup({
	      options = {
		      transparent = true,
	      }
	    })

	    vim.cmd('colorscheme github_dark')
	  end,
	},
	-- Lazy
	{
	  "olimorris/onedarkpro.nvim",
	  priority = 1000, -- Ensure it loads first
	  enabled = false,
	  lazy = false,
	  config = function()
		  require('onedark').setup({
			  filetype = {
				  all = true
			  },
			  plugins = {
				   all = true
			  },
			  options = {
				  transparency = true
			  } 
		  })
		  vim.cmd("colorscheme onedark")
	  end,
	}
}
