return {
  {
    "backdround/improved-ft.nvim",
    event = "VeryLazy", -- load when things are idle (since it maps f/t keys)
    config = function()
      require("improved-ft").setup({
        use_default_mappings = true,
        ignore_char_case = true,
        use_relative_repetition = true,
        use_relative_repetition_offsets = true,
      })
    end,
  },
}

