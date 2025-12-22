return {
    'stevearc/conform.nvim',
    lazy = true,
    event = "VeryLazy",
    opts = {},
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                -- Rust
                -- Use `rustfmt` directly. Set lsp_format = "fallback" if you also use rust-analyzer.
                rust = { "rustfmt", lsp_format = "fallback" },

                -- Python
                -- Use a fast formatter like `ruff`.
                -- For multiple formatters, list them in order of precedence.
                -- For example: python = { "isort", "black" }.
                python = { "ruff" },

                -- Lua
                lua = { "stylua" },

                -- Node.js (JavaScript/TypeScript)
                -- `prettierd` is a daemonized version of prettier that is much faster.
                -- Fallback to regular `prettier` if `prettierd` is not available.
                javascript = { "prettierd", "prettier" },
                typescript = { "prettierd", "prettier" },
                javascriptreact = { "prettierd", "prettier" },
                typescriptreact = { "prettierd", "prettier" },

                -- JSON
                -- `prettier` is a great choice for JSON. You can also use `jq`.
                json = { "prettier" },
                jsonc = { "prettier" },

                -- Java
                -- Formatting is usually provided by the Language Server (jdtls).
                -- Setting lsp_format = "fallback" is the most robust way to handle it.
                java = { "google-java-format", lsp_format = "fallback" },
            },

            -- Configure format-on-save
            format_on_save = {
                -- Run conform when saving a file
                timeout_ms = 500,
                -- Fallback to the LSP's built-in formatting command if no specific conform formatter is found.
                lsp_format = "fallback",
            },
        })
    end
}
