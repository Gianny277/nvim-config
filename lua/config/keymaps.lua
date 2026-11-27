-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "<M-BS>", "<C-w>")

-- Go commands, kept here for easy restoration if needed:
-- vim.keymap.set("n", "<leader>r", function()
--   vim.cmd("write")
--   vim.cmd("!go run .")
-- end, { desc = "Run Go project" })
--
-- vim.api.nvim_create_user_command("GoRun", function()
--   vim.cmd("write")
--   vim.cmd("!go run .")
-- end, { desc = "Run current Go module" })

local opts = { noremap = true, silent = true }
vim.api.nvim_set_keymap("n", "<Leader>nf", ":lua require('neogen').generate()<CR>", opts)
