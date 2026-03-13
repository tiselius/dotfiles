return {
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true, -- loads on demand when another plugin needs it
    config = function()
      require("nvim-web-devicons").setup({
        override = {
          zsh = {
            icon = "",
            color = "#428850",
            cterm_color = "65",
            name = "Zsh",
          },
        },
        color_icons = true,
        default = true,
        strict = true,
        variant = "dark", -- use "dark" since you're on Fedora (with dark backgrounds)
        override_by_filename = {
          [".gitignore"] = {
            icon = "",
            color = "#f1502f",
            name = "Gitignore",
          },
        },
        override_by_extension = {
          ["log"] = {
            icon = "",
            color = "#81e043",
            name = "Log",
          },
        },
        -- ❌ Dropping `override_by_operating_system` since you're on Fedora.
        -- If you ever need it, you can add it back here.
      })
    end,
  },
}

