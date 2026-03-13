return {
  {
    "williamboman/mason.nvim",
    config = true,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    config = function()
      local lspconfig = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      require("mason-lspconfig").setup({
        ensure_installed = {
          "clangd", "jdtls", "texlab", "ts_ls", "pylsp"
        },
        handlers = {
          function(server)
            lspconfig[server].setup({ capabilities = capabilities })
          end,

          clangd = function()
            lspconfig.clangd.setup({
              cmd = { "clangd", "--header-insertion=never" },
              capabilities = capabilities,
            })
          end,

          lua_ls = function()
            lspconfig.lua_ls.setup({
              capabilities = capabilities,
              settings = {
                Lua = {
                  diagnostics = { globals = { "vim" } },
                  workspace = { checkThirdParty = false },
                },
              },
            })
          end,
        },
      })
    end,
  },
}

