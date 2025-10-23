return{
	"nvim-treesitter/nvim-treesitter", 
	-- branch = 'master', 
	event = {"BufReadPost","BufNewFile"}, 
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter.configs").setup({
		  ensure_installed = { "c", "java", "python", "lua", "vim", "vimdoc", "query", "javascript", "typescript", "json", "html", "rust", "tsx" },
		  sync_install = false, -- Install parsers asynchronously
		  auto_install = true,  -- Automatically install missing parsers
		  highlight = {
		    enable = true,      -- Enable Treesitter highlighting
		  },
		  indent = {
		    enable = true,
		  },
		  -- Add other configurations here as needed, e.g., for indents, text objects, etc.
		})
	end,
}
