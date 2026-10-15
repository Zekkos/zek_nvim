-- Colorscheme: gruvbox, as in the old `after/plugin/colours.lua`
return {
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },

  -- Tell LazyVim to load gruvbox instead of its default (tokyonight).
  -- `vim.o.background = "dark"` is set in lua/config/options.lua, like the
  -- old ColorMyPencils() did.
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
}
