return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make", -- compile the native fzf sorter
        config = function()
          -- Load fzf extension after telescope is available
          pcall(require("telescope").load_extension, "fzf")
        end,
      },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        -- you can add telescope defaults here if you want
        extensions = {
          fzf = {
            fuzzy = true,                    -- true will do fuzzy matching
            override_generic_sorter = true,  -- override the generic sorter
            override_file_sorter = true,     -- override the file sorter
            case_mode = "smart_case",        -- "smart_case" | "ignore_case" | "respect_case"
          },
        },
      })

      -- 🔑 Keymaps close to plugin setup
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Telescope find files" })
      vim.keymap.set("n", "<leader>ps", builtin.live_grep, { desc = "Telescope live grep" })
      vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Telescope buffers" })
    end,
  },
}

