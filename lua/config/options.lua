-- Options are automatically loaded before lazy.nvim startup.
-- LazyVim's own defaults are loaded first (lua/lazyvim/config/options.lua),
-- so everything in this file wins over them.
-- Ported from the old `lua/zekkos/init.lua` + `lua/zekkos/remap.lua`.

-- Keep the tools this config used before the conversion:
-- telescope instead of the Snacks picker, nvim-cmp instead of blink.cmp.
vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_cmp = "nvim-cmp"

-- The old setup never formatted on save: formatting was manual
-- (`<leader>f` / `<leader>F` from formatter.nvim), so keep that behaviour.
vim.g.autoformat = false

-- Indentation (LazyVim defaults these to 2)
vim.o.tabstop = 4 -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 4 -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 4 -- Number of spaces inserted when indenting

vim.wo.number = true
vim.wo.relativenumber = true

-- Setting up spelling
vim.opt.spell = true
vim.opt.spelllang = "en_nz"

-- Configuring nvim-tree.lua
-- NOTE: kept verbatim from the old config, including the typo in the second
-- variable (`loaded_netrmPlugin` instead of `loaded_netrwPlugin`).
-- netrw's guard checks `loaded_netrw` too, so netrw is fully disabled here and
-- `<leader>pv` (`:Ex`) does not work - it did not work before this conversion
-- either (verified against the old packer setup).
vim.g.loaded_netrw = 1
vim.g.loaded_netrmPlugin = 1

vim.opt.termguicolors = true

-- `after/plugin/colours.lua` set this before loading gruvbox
vim.o.background = "dark"
