-- VS Code feel: file tabs always shown, and clickable "Files" / "Changes" buttons in the status bar.
local function toggle_changes()
  if next(require("diffview.lib").views) then return vim.cmd("DiffviewClose") end
  -- use the open file's repo, so it works when Neovim was started outside the project folder
  local root = vim.fs.root(0, ".git")
  vim.cmd("DiffviewOpen" .. (root and (" -C" .. vim.fn.fnameescape(root)) or ""))
end

return {
  { "akinsho/bufferline.nvim", opts = { options = { always_show_bufferline = true } } },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.sections.lualine_b, {
        { function() return "󰉋 Files" end, on_click = function() Snacks.explorer() end },
        { function() return " Changes" end, on_click = toggle_changes },
      })
    end,
  },
}
