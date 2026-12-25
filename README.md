# vscode-nvim

A [Claude Code](https://claude.com/claude-code) skill that sets up Neovim (LazyVim) to feel like VS Code with the mouse, optionally as a [herdr](https://github.com/herdrdev/herdr) tab next to a Claude pane.

- Click-to-open file explorer and clickable file tabs
- A **Changes** button: VS Code-style source control with a side-by-side before/after diff
- Files open ready to type; Ctrl+C / X / V / Z / S; autosave
- No wrapping, sideways scrolling (trackpad or Shift+wheel), plain line numbers, no scrolling past the end

![Files: explorer on the left, file tabs on top, Files and Changes buttons in the status bar](images/files.png)

*Browsing [asciiquarium-ai](https://github.com/scantinibudden/asciiquarium-ai): click a file in the explorer and it opens in a tab. Changed files are marked in the tree.*

![Changes: changed files on the left, before and after side by side](images/changes.png)

*Clicking **Changes**: every changed file on the left, the file before and after side by side. Here, a bigger castle flag.*

## Why

In this era, herdr is king and agents are its subjects. For big projects that works well: you hand out the work, watch the agents and step in when one needs you.

Small personal projects are different. The code is small enough to keep in your head, and it's easier to look at it the VS Code way: a file tree, the file you're on, and a view of what just changed. Leaving the terminal for a separate editor breaks the flow, and a bare terminal editor that wants a shortcut for everything adds friction.

This skill brings that VS Code view into herdr: one tab with the editor on the left and Claude on the right. You click a file to open it, click **Changes** to see what the agent did before and after, and type a line or two when you need to. There are no shortcuts to learn.

## Install

```bash
git clone https://github.com/scantinibudden/vscode-nvim ~/.claude/skills/vscode-nvim
```

Then ask Claude Code: "set up vscode-nvim". It installs what is missing (it asks you to run the sudo command), copies the configs and, if you use herdr, opens a tab with the editor and Claude side by side.

To do it by hand, follow [SKILL.md](SKILL.md). The config files are in [`config/`](config), laid out as they go under `~/.config/nvim/`.

## Licence

[MIT](LICENSE)
