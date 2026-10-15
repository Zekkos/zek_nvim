-- Treesitter: LazyVim configures nvim-treesitter (main branch) in
-- lua/lazyvim/plugins/treesitter.lua. `opts_extend` appends to its
-- ensure_installed list, so this adds the parsers from the old
-- `after/plugin/treesitter.lua` that LazyVim's list does not already cover.
--
-- Already covered by LazyVim: c, lua, vim, vimdoc, query, markdown, markdown_inline
-- Two things from the old config could not be carried over - see the notes in
-- the conversion report: `auto_install` and `additional_vim_regex_highlighting`
-- no longer exist on the nvim-treesitter main branch.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "zig", "latex" },
    },
  },
}
