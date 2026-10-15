-- LSP servers: ported from `after/plugin/lsp.lua`
-- The old config used `vim.lsp.enable()` with servers installed on the system
-- (clangd, pyright, texlab, zls), so `mason = false` keeps that behaviour
-- instead of letting Mason download a second copy of each server.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- diagnostics settings from the old after/plugin/lsp.lua.
      -- LazyVim applies these through vim.diagnostic.config().
      diagnostics = {
        virtual_text = true,
        signs = true,
        update_in_insert = false,
        underline = true,
        severity_sort = false,
        float = true,
      },
      servers = {
        clangd = {
          mason = false,
          -- Copied verbatim from the old config. Note: `cmd` inside `settings`
          -- is not what clangd reads, so `--query-driver` currently has no
          -- effect. The working form is a top-level entry:
          --   cmd = { "clangd", "--query-driver=/usr/bin/arm-none-eabi-gcc" },
          settings = {
            cmd = { "clangd", "--query-driver=/usr/bin/arm-none-eabi-gcc" },
          },
        },
        zls = { mason = false },
        pyright = { mason = false },
        texlab = { mason = false },
        rust_analyzer = {
          mason = false,
          settings = {
            ["rust-analyzer"] = {
              diagnostics = {
                enable = false,
              },
            },
          },
        },
      },
    },
  },
}
