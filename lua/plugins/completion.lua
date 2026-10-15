-- Completion: keep the exact nvim-cmp behaviour from `after/plugin/lsp.lua`.
-- LazyVim's nvim-cmp + luasnip extras are imported in lua/config/lazy.lua, so
-- only the parts this config actually configured are overridden here.
return {
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require("cmp")

      -- old setup() passed a bare mapping table, so replace LazyVim's preset
      opts.mapping = {
        ["<Tab>"] = cmp.mapping.confirm({ select = true }),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<Up>"] = cmp.mapping.select_prev_item({ behavior = "select" }),
        ["<Down>"] = cmp.mapping.select_next_item({ behavior = "select" }),
        ["<C-p>"] = cmp.mapping(function()
          if cmp.visible() then
            cmp.select_prev_item({ behavior = "insert" })
          else
            cmp.complete()
          end
        end),
        ["<C-n>"] = cmp.mapping(function()
          if cmp.visible() then
            cmp.select_next_item({ behavior = "insert" })
          else
            cmp.complete()
          end
        end),
      }

      -- the old config only enabled the LSP source
      opts.sources = { { name = "nvim_lsp" } }

      opts.snippet = {
        expand = function(args)
          require("luasnip").lsp_expand(args.body)
        end,
      }
    end,
  },

  -- kept from the old packer spec (lsp-zero's completion deps).
  -- cmp-nvim-lua is the exception: it was installed but never used as a source,
  -- and LazyVim replaces it with lazydev.nvim.
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
  },
}
