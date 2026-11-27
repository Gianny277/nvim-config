-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt
-- ── UI ──────────────────────────────────────────────────
opt.scrolloff = 4 -- Distance from Cursor to Screen Edge
opt.sidescrolloff = 8 -- Distance from Cursor to Screen Edge
opt.pumheight = 10 -- Max Height of Popup Menu
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- ── Input/Timing ────────────────────────────────────
opt.timeoutlen = 300 -- wait time for mapped Sequences to complete
-- ── Clipboard ───────────────────────────────────────────
opt.clipboard = "unnamedplus" -- Change Clipbboard to Sys
-- ── Files ────────────────────────────────────────────
opt.swapfile = false -- No Swap Files

-- ── Spelling Check ─────────────────────────────────────
opt.spelllang = { "de", "en" }
