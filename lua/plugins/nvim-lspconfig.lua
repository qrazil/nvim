return {
  "neovim/nvim-lspconfig",
  dependencies = {
    -- Auto-install LSPs and other tools
    { "williamboman/mason.nvim", opts = {} },
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    -- `mason-lspconfig` sets up the servers that `mason` installs
    require("mason-lspconfig").setup({
    })

    -- Attach keymaps and other behaviors once an LSP client is active
    local on_attach = function(client, bufnr)
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition", buffer = bufnr })
      -- Add other keymaps here
    end

    -- Get LSP capabilities for completion integration
    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    
  end,
}

