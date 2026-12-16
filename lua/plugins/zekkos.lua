-- Plugins from the old lua/zekkos/packer.lua + their configs from after/plugin/*.lua
return {
  -- File explorer. Was configured (setup()) in lua/zekkos/init.lua; toggled with <leader>T
  -- lazy = false keeps the old packer behaviour: nvim-tree is set up during
  -- startup, so its `:NvimTree*` commands exist in every session.
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false,
    opts = {
      -- Explorer on the right-hand side of the window (default is "left").
      view = { side = "right" },
    },
    keys = {
      { "<leader>T", "<cmd>NvimTreeToggle<cr>", desc = "File Explorer (nvim-tree)" },
    },
  },

  -- LazyVim's Snacks explorer replaces netrw by default, which would steal
  -- `nvim .` / `:edit {dir}` from nvim-tree (this config's explorer).
  -- Turning that off keeps the old behaviour; <leader>e and <leader>fe still
  -- open the Snacks explorer on demand.
  {
    "folke/snacks.nvim",
    opts = {
      explorer = { replace_netrw = false },
    },
  },

  -- noice.nvim renders LSP progress ("Pyright: ...", sent as `$/progress` on
  -- every edit) in a spinner in the bottom-right corner. Neovim's own default
  -- handler only records it in `client.progress`; noice is what displays it.
  -- Disabled here for all servers, not just pyright.
  -- (Re-enable with `lsp = { progress = { enabled = true } }`.)
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        progress = { enabled = false },
      },
    },
  },

  -- Harpoon (v1 API: harpoon.mark / harpoon.ui). Was after/plugin/harpoon.lua
  {
    "theprimeagen/harpoon",
    branch = "master",
    keys = {
      { "<leader>a", function() require("harpoon.mark").add_file() end, desc = "Harpoon: add file" },
      { "<C-e>", function() require("harpoon.ui").toggle_quick_menu() end, desc = "Harpoon: quick menu" },
      { "<C-q>", function() require("harpoon.ui").nav_file(1) end, desc = "Harpoon: file 1" },
      { "<C-a>", function() require("harpoon.ui").nav_file(2) end, desc = "Harpoon: file 2" },
      { "<C-z>", function() require("harpoon.ui").nav_file(3) end, desc = "Harpoon: file 3" },
      { "<C-x>", function() require("harpoon.ui").nav_file(4) end, desc = "Harpoon: file 4" },
    },
  },

  -- Undo tree. Was after/plugin/undotree.lua
  {
    "mbbill/undotree",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Undo Tree" },
    },
  },

  -- Fugitive. Was after/plugin/fugitive.lua
  {
    "tpope/vim-fugitive",
    keys = {
      { "<leader>gs", vim.cmd.Git, desc = "Git (fugitive)" },
    },
  },

  -- Telescope keymaps from after/plugin/telescope.lua.
  -- The plugin itself comes from LazyVim's telescope extra (it is the picker).
  -- `<leader>gs` is freed up because LazyVim's telescope extra binds it to
  -- `Telescope git_status`; this config uses it for fugitive instead
  -- (without this, lazy picks one of the two claims at random).
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      { "<leader>gs", false },
      { "<leader>pf", function() require("telescope.builtin").find_files() end, desc = "Find Files (telescope)" },
      { "<C-p>", function() require("telescope.builtin").git_files() end, desc = "Find Git Files (telescope)" },
      {
        "<leader>ps",
        function() require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") }) end,
        desc = "Grep String (telescope)",
      },
    },
  },

  -- Todo list. Was after/plugin/todo.lua
  {
    "NycRat/todo.nvim",
    opts = {
      default_file_extension = ".txt",
    },
    keys = {
      { "<Leader>t", "<cmd>TodoOpen global_todo.txt<cr>", nowait = true, desc = "Todo: open global_todo.txt" },
    },
  },

  -- Docstring generator. Was after/plugin/neogen.lua
  {
    "danymat/neogen",
    opts = {},
    keys = {
      { "<Leader>c", "<cmd>lua require('neogen').generate()<cr>", desc = "Neogen: generate docstring" },
    },
  },

  -- Soft wrapping for markdown/typst. Config was inline in packer.lua
  {
    "andrewferrier/wrapping.nvim",
    opts = {},
  },

  -- Markdown rendering. Config was inline in packer.lua
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      { "nvim-tree/nvim-web-devicons", optional = true },
    },
    opts = {},
  },

  -- Pairs. This config used nvim-autopairs (via lsp-zero's deps), so keep it
  -- and turn off LazyVim's mini.pairs to avoid double bracket insertion.
  { "nvim-mini/mini.pairs", enabled = false },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" },
    opts = {},
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
      -- was at the bottom of after/plugin/lsp.lua
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      local cmp = require("cmp")
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },
}
