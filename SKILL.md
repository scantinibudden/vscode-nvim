---
name: vscode-nvim
description: Set up Neovim (LazyVim) to feel like VS Code with the mouse, optionally as a herdr tab next to a Claude Code pane. Click-to-open file explorer, clickable file tabs, a clickable "Changes" button for a VS Code-style side-by-side git diff, always-ready typing, Ctrl+C/X/V/Z/S, autosave, no wrapping, sideways scrolling, plain line numbers. Use when the user wants Neovim, LazyVim or a terminal editor to "feel like VS Code", work with the mouse, or wants an editor pane inside herdr.
---

# VS Code-feel Neovim

Turns LazyVim into a mouse-first, VS Code-like editor: click, view, type, with no shortcuts to learn.
All config files are in `config/` next to this file, laid out exactly as they go under `~/.config/nvim/`.

## 1. Install

Needs Neovim 0.11+ (uses `nvim_win_text_height` and `vim.fs.root`).

| Tool | Why | Arch | Debian/Ubuntu | macOS |
|---|---|---|---|---|
| neovim | the editor | `neovim` | `neovim` (check ≥ 0.11, else use the AppImage) | `neovim` |
| git | LazyVim and the Changes view | `git` | `git` | `git` |
| ripgrep | text search across files | `ripgrep` | `ripgrep` | `ripgrep` |
| fd | find files by name | `fd` | `fd-find` | `fd` |
| lazygit | optional, stage and commit | `lazygit` | see lazygit README | `lazygit` |
| clipboard | Ctrl+C/V with the system clipboard | `wl-clipboard` (Wayland) or `xclip` (X11) | same | built in |
| Nerd Font | icons in explorer, tabs, status bar | `ttf-jetbrains-mono-nerd` | from nerdfonts.com | `font-jetbrains-mono-nerd-font` (brew cask) |

Installing packages needs sudo: give the user the command to run (e.g. `! sudo pacman -S neovim git ripgrep fd lazygit wl-clipboard ttf-jetbrains-mono-nerd`) rather than running it yourself. The terminal must be set to use the Nerd Font, otherwise icons show as boxes.

## 2. Config

Check `~/.config/nvim` first:

- **Missing:** `git clone https://github.com/LazyVim/starter ~/.config/nvim && rm -rf ~/.config/nvim/.git`, then copy everything from `config/` over it (`cp -r config/lua ~/.config/nvim/`).
- **Already a LazyVim config:** copy `config/lua/plugins/*.lua` in (check for same-named files first). For `lua/config/{options,keymaps,autocmds}.lua`, the user's files may have their own additions: append the sections from this skill's copies below the LazyVim header comment instead of overwriting, and skip any block the user already has.
- **Some other Neovim config:** back it up (`mv ~/.config/nvim ~/.config/nvim.bak`), tell the user, then treat it as missing.

Then install the plugins once: `nvim --headless "+Lazy! sync" +qa`.

What each file does:

| File | What it does |
|---|---|
| `lua/config/options.lua` | mouse-drag/Shift+arrow selects and typing replaces it; plain line numbers; no wrap; diff sides scroll sideways together; 1 line/column per scroll step |
| `lua/config/keymaps.lua` | Ctrl+C/X copy/cut, Ctrl+V paste, Ctrl+Z undo, Ctrl+S save (stays typing); Shift+scroll wheel scrolls sideways |
| `lua/config/autocmds.lua` | autosave (on typing pause, leaving the file, switching file, focus lost); files open ready to type and leaving them stops typing; no wrap even for markdown; can't scroll past the last line |
| `lua/plugins/explorer.lua` | single click opens in the explorer; explorer and search show hidden and git-ignored files |
| `lua/plugins/vscode.lua` | file tabs always shown; clickable **Files** and **Changes** buttons in the status bar |
| `lua/plugins/diffview.lua` | the Changes view (diffview.nvim): changed files left, before/after side by side, single click opens a file's diff |

## 3. Optional: herdr tab

If the user uses herdr (`command -v herdr`), make a tab for a project, editor left and Claude right. Do it with herdr commands, not a script:

```bash
ed=$(herdr tab create --cwd <project> --label <name> --focus | jq -r .result.root_pane.pane_id)
ag=$(herdr pane split "$ed" --direction right --ratio 0.7 --cwd <project> --right-click pane | jq -r .result.pane.pane_id)
herdr pane run "$ed" "nvim ."
herdr pane run "$ag" claude
```

`--ratio` is the share the split pane keeps (editor gets 70%). `--right-click pane` sends right-clicks to the app instead of herdr. Pick a git repo as `<project>` so Changes has something to show.

## 4. Verify

- `nvim --headless "+doautocmd User VeryLazy" "+lua print(#vim.api.nvim_get_autocmds({group='autosave'}))" +qa` prints a number above 0.
- Open `nvim .` in a git repo: explorer on the left, **Files** and **Changes** at the bottom left of the status bar.
- To inspect a running instance without touching its keys: `nvim --server $XDG_RUNTIME_DIR/nvim.<pid>.0 --remote-expr 'mode()'`. With several instances, identify yours first (e.g. by `getcwd()` and `tabpagenr("$")`): `--remote-send` goes to whichever socket you name.

## 5. Tell the user how to use it

| VS Code | Here |
|---|---|
| Explorer | open on start; single click opens; **Files** button reopens it |
| Tabs | top bar, click to switch, ✕ to close |
| Source Control | **Changes** button: changed files left, before/after side by side; click again to close |
| Typing | click into a file and type; Ctrl+S saves, autosave does the rest |
| Copy/paste/undo | Ctrl+C / Ctrl+X / Ctrl+V / Ctrl+Z |
| Horizontal scroll | trackpad sideways swipe or Shift+scroll wheel |

## Known limits

- Scrolling moves whole lines: terminals can't scroll by pixels, so it is never as smooth as VS Code. Speeds are `mousescroll` in `options.lua` (`ver:1,hor:1`; raise for faster).
- Files open in typing mode, so vim keys like `j`/`k` type letters; press Esc first for vim commands.
- When herdr restarts it restores the tab and the Claude session but not Neovim: run `nvim .` again.
- Changes uses the open file's git repo (or Neovim's folder); outside a repo it shows nothing.
- LazyVim keeps spell-check on for markdown (red squiggles). To turn it off, add `vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")` to `autocmds.lua`.
