return {
  {
    "ahmedkhalf/project.nvim",
    event = "VeryLazy", -- load lazily, no need on startup
    config = function()
      require("project_nvim").setup({
        detection_methods = { "pattern", "lsp" },
        -- You can add other config options here, like:
        -- patterns = { ".git", "Makefile", "package.json" },
      })

      -- Load telescope extension so :Telescope projects works
      pcall(require("telescope").load_extension, "projects")
    end,
  },
}

