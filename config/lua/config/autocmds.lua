-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Autosave: write a modified file when leaving insert mode, after a normal-mode change, when typing pauses,
-- when switching buffers and when Neovim loses focus.
vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged", "CursorHoldI", "BufLeave", "FocusLost" }, {
  group = vim.api.nvim_create_augroup("autosave", { clear = true }),
  callback = function(ev)
    local buf = ev.buf
    if vim.bo[buf].modified and vim.bo[buf].buftype == "" and vim.bo[buf].modifiable
      and not vim.bo[buf].readonly and vim.api.nvim_buf_get_name(buf) ~= "" then
      vim.api.nvim_buf_call(buf, function() vim.cmd("silent! update") end)
    end
  end,
})

-- VS Code feel: a file is always ready to type in; leaving it (e.g. clicking the explorer) stops typing.
local typing = vim.api.nvim_create_augroup("always_typing", { clear = true })
local function is_file(buf)
  return vim.bo[buf].buftype == "" and vim.bo[buf].modifiable and vim.api.nvim_buf_get_name(buf) ~= ""
end
vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
  group = typing,
  -- scheduled so it runs after whatever opened the file (e.g. the start screen closing) has finished
  callback = function()
    vim.schedule(function() if is_file(0) then vim.cmd("startinsert") end end)
  end,
})
vim.api.nvim_create_autocmd("WinLeave", {
  group = typing,
  callback = function(ev) if is_file(ev.buf) then vim.cmd("stopinsert") end end,
})

-- No wrapping anywhere: LazyVim turns it on for markdown/text/gitcommit files.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("no_wrap", { clear = true }),
  callback = function() vim.opt_local.wrap = false end,
})

-- Don't scroll past the end of a file: stop once the last line reaches the bottom of the window.
-- Counts diff filler lines and wraps, so both sides of a diff stay level.
local function clamp_scroll(win)
  local height = vim.api.nvim_win_get_height(win)
  local function rows_from(top) return vim.api.nvim_win_text_height(win, { start_row = top - 1 }).all end
  local top = vim.fn.line("w0", win)
  if rows_from(top) >= height then return end
  while top > 1 and rows_from(top - 1) <= height do top = top - 1 end
  vim.api.nvim_win_call(win, function() vim.fn.winrestview({ topline = top }) end)
end
vim.api.nvim_create_autocmd("WinScrolled", {
  group = vim.api.nvim_create_augroup("no_scroll_past_end", { clear = true }),
  callback = function()
    for id in pairs(vim.v.event) do
      local win = tonumber(id)
      if win and vim.api.nvim_win_is_valid(win) then clamp_scroll(win) end
    end
  end,
})
