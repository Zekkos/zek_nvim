-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
-- Plugin specific keymaps live in the `keys = {}` of their plugin spec
-- (lua/plugins/zekkos.lua), so they keep working with lazy-loading.

-- From the old `lua/zekkos/remap.lua`
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "File Explorer (netrw :Ex)" })

-- Ctrl + Left/Right jump by word instead of resizing windows.
-- (LazyVim defaults these to `vertical resize -/+2`, see
-- lua/lazyvim/config/keymaps.lua. This file is loaded after LazyVim's own
-- defaults, so these mappings win.)
vim.keymap.set("n", "<C-Left>", "b", { desc = "Previous Word" })
vim.keymap.set("n", "<C-Right>", "w", { desc = "Next Word" })

-- Window width resize moved to Ctrl + Shift + Left/Right.
-- Needs a terminal that reports shift + arrow unambiguously: kitty (this
-- config's terminal, TERM=xterm-kitty) and other terminals supporting the
-- "CSI u" / kitty keyboard protocol do; plain xterm-style terminals cannot.
vim.keymap.set("n", "<C-S-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
vim.keymap.set("n", "<C-S-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
