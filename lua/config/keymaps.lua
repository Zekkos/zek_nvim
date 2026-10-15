-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
-- Plugin specific keymaps live in the `keys = {}` of their plugin spec
-- (lua/plugins/zekkos.lua), so they keep working with lazy-loading.

-- From the old `lua/zekkos/remap.lua`
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "File Explorer (netrw :Ex)" })
