-- bootstrap lazy.nvim, LazyVim and your prequire("config.options")
-- ~/.config/nvim/init.lua
require("config.lazy")

vim.diagnostic.config({
  -- virtual_text = true, -- enable inline diagnostics if preferred
  signs = true,
  underline = true,
  update_in_insert = false,
})

vim.cmd("syntax on")
