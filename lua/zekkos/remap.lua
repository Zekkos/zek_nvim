vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set("n", "<leader>f", vim.cmd.Format)
vim.keymap.set("n", "<leader>F", vim.cmd.FormatWrite)

-- File Explorer keymaps
vim.keymap.set("n", "<leader>T", ":NvimTreeToggle<CR>", {
    desc = 'Toggle nvim-tree',
    silent = true,
    noremap = true
})
