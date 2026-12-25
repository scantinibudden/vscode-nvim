-- VS Code-style source control, opened from the "Changes" button in the status bar (plugins/vscode.lua):
-- changed files on the left, side-by-side before/after diff. A single click on a file shows its diff.
return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
  opts = function()
    local select = require("diffview.actions").select_entry
    return {
      keymaps = {
        file_panel = { { "n", "<LeftRelease>", select, { desc = "Open the diff for the clicked file" } } },
        file_history_panel = { { "n", "<LeftRelease>", select, { desc = "Open the diff for the clicked entry" } } },
      },
    }
  end,
}
