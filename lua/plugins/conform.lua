return{
  'stevearc/conform.nvim',
  lazy = true,
  event = "VeryLazy",
  opts = {},
  config = function()
        require("conform").setup({
            format_on_save = {
    -- The following options will be passed to conform.format()
    timeout_ms = 500, -- Maximum time to wait for a formatter to finish
    lsp_format = "fallback", -- Use the LSP formatter as a fallback
  },
      formatters_by_ft = {
        lua = { "stylua" },
        -- Conform will run multiple formatters sequentially
        python = { "isort", "black" },
        -- You can customize some of the format options for the filetype (:help conform.format)
        rust = { "rustfmt", lsp_format = "fallback" },
        -- Conform will run the first available formatter
        javascript = { "prettierd", "prettier", stop_after_first = true },
      },
    })
  end
}
