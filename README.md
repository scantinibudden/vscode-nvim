# vscode-nvim

A [Claude Code](https://claude.com/claude-code) skill that sets up Neovim (LazyVim) to feel like VS Code with the mouse, optionally as a [herdr](https://github.com/herdrdev/herdr) tab next to a Claude pane.

- Click-to-open file explorer and clickable file tabs
- A **Changes** button: VS Code-style source control with a side-by-side before/after diff
- Files open ready to type; Ctrl+C / X / V / Z / S; autosave
- No wrapping, sideways scrolling (trackpad or Shift+wheel), plain line numbers, no scrolling past the end

## Install

```bash
git clone https://github.com/scantinibudden/vscode-nvim ~/.claude/skills/vscode-nvim
```

Then ask Claude Code: "set up vscode-nvim". It installs what is missing (it asks you to run the sudo command), copies the configs and, if you use herdr, opens a tab with the editor and Claude side by side.

To do it by hand, follow [SKILL.md](SKILL.md). The config files are in [`config/`](config), laid out as they go under `~/.config/nvim/`.
