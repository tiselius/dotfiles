return {
  "scalameta/nvim-metals",
  dependencies = { "nvim-lua/plenary.nvim" },
  ft = { "scala", "sbt" }, -- lazy-load only for Scala/SBT files
  config = function()
    local metals = require("metals")
    local metals_config = metals.bare_config()

    metals_config.init_options.statusBarProvider = "on"

    -- (Optional) Add capabilities from nvim-cmp, if you're using it:
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
    if ok then
      metals_config.capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
    end

    -- Autocmd that starts Metals when opening Scala/SBT files
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "scala", "sbt" },
      callback = function()
        metals.initialize_or_attach(metals_config)
      end,
    })
  end,
}

