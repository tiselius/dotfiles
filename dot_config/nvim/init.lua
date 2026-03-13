require("config.lazy")
require("config.settings")
require("config.keymaps")
vim.filetype.add({
  extension = { asm = "asm" },
})
vim.filetype.add({
  extension = {
    lus = "lustre",
  },
})


