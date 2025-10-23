return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
  },
  config = function()
    -- Require the modules
    local cmp = require('cmp')
    local luasnip = require('luasnip')

    -- Recommended: Set completeopt
    vim.opt.completeopt = {'menu', 'menuone', 'noselect', 'preview'}

    cmp.setup({
      -- Specify a snippet engine
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      
      -- Define completion sources
      sources = {
    { name = 'nvim_lsp' },
        { name = 'luasnip' },
        { name = 'copilot' },
        { name = 'nvim_lsp' },
        { name = 'buffer' },
        { name = 'path' },
      },

      -- Set key mappings
      mapping = cmp.mapping.preset.insert({
        ['<Esc>'] = cmp.mapping.abort(),
        ['<C-k>'] = cmp.mapping.select_prev_item(),
        ['<C-j>'] = cmp.mapping.select_next_item(),
        ['<Tab>'] = cmp.mapping.confirm({ select = true }), -- Accept with Enter
        ['<C-e>'] = cmp.mapping.abort(), -- Cancel completion
        ['<C-Space>'] = cmp.mapping.complete(), -- Trigger completion menu
      }),

      -- Enable borders on the completion and documentation windows
      window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
      },

      -- Custom formatting for completion items
      formatting = {
        fields = {'menu', 'abbr', 'kind'},
      },
    })
 
  end,
}

