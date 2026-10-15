-- formatter.nvim, ported from `after/plugin/formatter.lua`.
-- LazyVim's own formatter is conform.nvim (`<leader>cf`); this config kept
-- formatter.nvim, so the old manual `<leader>f` / `<leader>F` bindings are
-- preserved and format-on-save is disabled in lua/config/options.lua.
--
-- opts is a function so the `require(...)` calls below only run once the
-- plugin is actually on the runtimepath (a plain table would be evaluated
-- while the spec is still being read, before formatter.nvim is installed).
return {
  {
    "mhartington/formatter.nvim",
    -- lazy = false: the old packer setup loaded formatter.nvim eagerly, so
    -- `:Format`/`:FormatWrite` were always available and not only via keys.
    lazy = false,
    keys = {
      { "<leader>f", "<cmd>Format<cr>", desc = "Format (formatter.nvim)" },
      { "<leader>F", "<cmd>FormatWrite<cr>", desc = "Format + Write (formatter.nvim)" },
    },
    opts = function()
      return {
        -- Enable or disable logging
        logging = true,
        -- Set the log level
        log_level = vim.log.levels.WARN,
        -- All formatter configurations are opt-in
        filetype = {
          cpp = {
            require("formatter.filetypes.cpp").clangformat,
          },
          c = {
            require("formatter.filetypes.c").clangformat,
          },
          lua = {
            require("formatter.filetypes.lua").stylua,
          },
          rust = {
            require("formatter.filetypes.rust").rustfmt,
          },
          -- Use the special "*" filetype for defining formatter configurations on
          -- any filetype
          ["*"] = {
            -- "formatter.filetypes.any" defines default configurations for any
            -- filetype
            require("formatter.filetypes.any").remove_trailing_whitespace,
            -- Remove trailing whitespace without 'sed'
            -- require("formatter.filetypes.any").substitute_trailing_whitespace,
          },
        },
      }
    end,
  },
}
