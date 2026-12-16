return {
  "nvim-telescope/telescope.nvim",
  branch = "master",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = function() return vim.fn.executable("make") == 1 end,
    },
  },
  keys = {
    { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find files" },
    { "<leader>fw", function() require("telescope.builtin").live_grep() end, desc = "Live grep" },
    { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
    { "<leader>fc", function() require("telescope.builtin").grep_string() end, desc = "Word under cursor" },
    { "<leader>fC", function() require("telescope.builtin").commands() end, desc = "Commands" },
    { "<leader>f'", function() require("telescope.builtin").marks() end, desc = "Marks" },
    { "<leader>f<CR>", function() require("telescope.builtin").resume() end, desc = "Resume last search" },
    { "<leader>fk", function() require("telescope.builtin").keymaps() end, desc = "Keymaps" },
    { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
    { "<leader>fo", function() require("telescope.builtin").oldfiles() end, desc = "Recent files" },
    { "<leader>fr", function() require("telescope.builtin").registers() end, desc = "Registers" },
    { "<leader>ft", function() require("telescope.builtin").colorscheme({ enable_preview = true }) end, desc = "Colorschemes" },
    {
      "<leader>fa",
      function()
        require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
      end,
      desc = "Config files",
    },
  },
  config = function()
    local actions = require("telescope.actions")
    require("telescope").setup({
      defaults = {
        mappings = {
          i = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
          },
        },
      },
      pickers = {
        find_files = { follow = true },
      },
    })
    pcall(require("telescope").load_extension, "fzf")
  end,
}
