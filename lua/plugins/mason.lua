return {
  -- Mason: Package manager for LSPs, linters, formatters, etc.
  {
    "williamboman/mason.nvim",
    event = 'BufReadPost',
    cmd = "Mason",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
    config = function(_, opts)
      require("mason").setup(opts)
    end,
  },

  -- Mason-LSPConfig: Bridge between Mason and nvim-lspconfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      -- A list of language servers to install automatically
      ensure_installed = {
        "lua_ls",
        "pyright", -- Python
        "rust_analyzer", -- Rust
        "eslint", -- JavaScript/TypeScript linter
      },
    },
  },
}

