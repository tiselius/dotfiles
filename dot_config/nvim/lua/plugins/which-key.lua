return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy", -- lazy-load on first usage
    config = function()
      local wk = require("which-key")

      wk.setup({
        icons = {
          breadcrumb = "»", -- symbol used in the command line area
          separator = "➜",  -- symbol used between a key and its label
          group = "+",      -- symbol prepended to a group
        },
        win = {
          border = "rounded", -- none, single, double, shadow
        },
      })

      -- 🟣 Main Groups
      wk.add({
        { "<leader>g", group = "Git", icon = { icon = "", color = "orange" } },
        { "<leader>p", group = "Find", icon = { icon = "", color = "purple" } },
        { "<leader>b", group = "Buffers", icon = { icon = "", color = "blue" } },
      })

      -- 🔧 Specific key descriptions
      wk.add({
        { "<leader>7", desc = "Comment line", icon = { icon = "󰅺", color = "purple" } },
        { "<leader>c", desc = "Comment + mov", icon = { icon = "󰅺", color = "red" } },
        { "<leader>pv", desc = "File explorer", icon = { icon = "", color = "purple" } },
        { "<leader>pV", desc = "Vim RC", icon = { icon = "", color = "azure" } },
        { "<leader>pp", desc = "Projects", icon = { icon = "", color = "purple" } },
      })

      -- 🧠 LSP group
      wk.add({
        { "<leader>l", group = "LSP", icon = { icon = "", color = "red" } },
        { "<leader>la", group = "Code action", icon = { icon = "", color = "yellow" } },
        { "<leader>ld", group = "Go to definition", icon = { icon = "", color = "azure" } },
        { "<leader>lf", group = "Format document", icon = { icon = "󰉢", color = "azure" } },
        { "<leader>lh", group = "Hover information", icon = { icon = "", color = "red" } },
        { "<leader>lr", group = "Rename symbol", icon = { icon = "", color = "red" } },
        { "<leader>ls", group = "Signature help", icon = { icon = "", color = "blue" } },
        { "<leader>ln", group = "Next problem", icon = { icon = "", color = "red" } },
        { "<leader>lp", group = "Previous problem", icon = { icon = "", color = "red" } },
      })

      -- 🔖 Registers (if you want to label them, otherwise you can remove this)
      wk.add({
        { "\"%", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"#", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"=", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"a", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"b", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"g", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"i", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"j", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"k", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"o", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"q", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"t", desc = "idk", icon = { icon = "", color = "orange" } },
        { "\"w", desc = "idk", icon = { icon = "", color = "orange" } },
      })

      -- 📑 Buffer management
      wk.add({
        { "<leader>bn", desc = "Next buffer", icon = { icon = "", color = "green" } },
        { "<leader>bp", desc = "Previous buffer", icon = { icon = "", color = "green" } },
        { "<leader>bd", desc = "Delete buffer", icon = { icon = "󰆴", color = "red" } },
        { "<leader>bb", desc = "Pick buffer", icon = { icon = "", color = "blue" } },
      })
    end,
  },
}

