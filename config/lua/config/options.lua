-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- VS Code feel: dragging the mouse or Shift+arrows selects text, and typing replaces the selection.
vim.opt.selectmode = "mouse,key"
vim.opt.keymodel = "startsel,stopsel"

-- Plain line numbers (LazyVim counts from the cursor line), and long lines run off to the side instead of wrapping.
vim.opt.relativenumber = false
vim.opt.wrap = false
vim.opt.scrollopt:append("hor") -- both sides of a diff scroll sideways together
-- One line per wheel/trackpad step (default 3 looks jumpy); terminals can't scroll by less than a line.
vim.opt.mousescroll = "ver:1,hor:1"
