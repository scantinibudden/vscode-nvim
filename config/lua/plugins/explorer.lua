-- File explorer (<leader>e): one click opens a folder or file, not a double click.
-- Explorer and file/grep pickers show everything: hidden (dot) files and git-ignored files.
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      hidden = true,
      ignored = true,
      sources = {
        explorer = {
          hidden = true,
          ignored = true,
          win = { list = { keys = { ["<LeftRelease>"] = "confirm" } } },
        },
        files = { hidden = true, ignored = true },
        grep = { hidden = true, ignored = true },
      },
    },
  },
}
