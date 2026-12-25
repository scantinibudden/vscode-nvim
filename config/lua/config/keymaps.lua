-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- VS Code shortcuts. The clipboard is the system one (LazyVim sets clipboard=unnamedplus).
vim.keymap.set("v", "<C-c>", '"+y', { desc = "Copy" })
vim.keymap.set("v", "<C-x>", '"+d', { desc = "Cut" })
vim.keymap.set("i", "<C-v>", "<C-r><C-o>+", { desc = "Paste" })
vim.keymap.set("i", "<C-z>", "<C-o>u", { desc = "Undo" })
vim.keymap.set("i", "<C-s>", "<cmd>w<cr>", { desc = "Save (stay typing)" })

-- Shift + scroll wheel scrolls sideways (trackpad sideways swipes already do).
for _, mode in ipairs({ "n", "i", "v" }) do
  vim.keymap.set(mode, "<S-ScrollWheelUp>", "<ScrollWheelLeft>")
  vim.keymap.set(mode, "<S-ScrollWheelDown>", "<ScrollWheelRight>")
end
