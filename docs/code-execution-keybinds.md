# Code Execution Keybindings

## Quick Reference

### Primary Execution (Ctrl-based)

| Key | Mode | Action |
|-----|------|--------|
| `<C-cr>` | Normal/Insert | Execute function/class under cursor (stay in place) |
| `<C-S-cr>` | Normal/Insert | Execute function AND jump to next function |
| `<CR>` | Visual | Execute selected code |

### Secondary Execution (Leader-based)

| Key | Action |
|-----|--------|
| `<leader><cr>` | Execute cell (`# %%` delimited) |
| `<leader>cc` | Execute [c]ell (`# %%` delimited) |
| `<leader>cf` | Execute [f]unction/class |
| `<leader>cj` | Execute function and [j]ump to next |

### Navigation (TreeSitter textobjects)

| Key | Action |
|-----|--------|
| `]]` | Jump to next cell/class |
| `[[` | Jump to previous cell/class |
| `]m` | Jump to next function |
| `[m` | Jump to previous function |

### Selection (TreeSitter textobjects)

| Key | Action |
|-----|--------|
| `ic` / `ac` | Select inner/around cell |
| `im` / `am` | Select inner/around function |

### Terminal Management

| Key | Action |
|-----|--------|
| `<leader>cm` | [m]ark terminal for slime |
| `<leader>cs` | [s]et terminal for slime |
| `<leader>ct` | [t]erminal connect |

### R-Specific (in R/Quarto files)

| Key | Action |
|-----|--------|
| `<C-->` | Insert ` <- ` (assignment) |
| `<C-p>` | Insert ` \|> ` (pipe) |

## Terminal Configuration

For `<C-S-cr>` (Ctrl+Shift+Enter) to work, you need terminal escape code support.

### Kitty

Add to `~/.config/kitty/kitty.conf`:

```conf
map ctrl+enter send_text all \x1b[13;5u
map shift+enter send_text all \x1b[13;2u
map ctrl+shift+enter send_text all \x1b[13;6u
```

### WezTerm

Add to `~/.config/wezterm/wezterm.lua`:

```lua
local wezterm = require 'wezterm'

return {
  keys = {
    { key = 'Enter', mods = 'CTRL', action = wezterm.action.SendString '\x1b[13;5u' },
    { key = 'Enter', mods = 'SHIFT', action = wezterm.action.SendString '\x1b[13;2u' },
    { key = 'Enter', mods = 'CTRL|SHIFT', action = wezterm.action.SendString '\x1b[13;6u' },
  },
}
```

### Alacritty

Add to `~/.config/alacritty/alacritty.yml`:

```yaml
key_bindings:
  - { key: Return, mods: Control, chars: "\x1b[13;5u" }
  - { key: Return, mods: Shift, chars: "\x1b[13;2u" }
  - { key: Return, mods: Control|Shift, chars: "\x1b[13;6u" }
```

## How It Works

The keybindings use **TreeSitter textobjects** to intelligently detect code boundaries:

1. **Function detection**: Recognizes Python `def`, R `function()`, etc.
2. **Class detection**: Recognizes Python `class`, R S3/R6 classes
3. **Block detection**: Recognizes `if`, `for`, `while` blocks
4. **Cell detection**: Recognizes `# %%` comment delimiters

The execution priority tries:
1. Function under cursor (`@function.outer`)
2. Class under cursor (`@class.outer`)
3. Block under cursor (`@block.outer`)

This means if your cursor is anywhere inside a function, pressing `<C-cr>` will execute the entire function!

## Workflow Examples

### Running through functions sequentially
1. Put cursor in first function
2. Press `<C-S-cr>` repeatedly to execute each function and jump to the next

### Testing a single function repeatedly
1. Put cursor in function
2. Press `<C-cr>` to execute (cursor stays in place)
3. Edit the function
4. Press `<C-cr>` again

### Executing cells in notebooks/quarto
1. Add `# %%` cell delimiters in your `.py` or `.qmd` file
2. Use `<leader><cr>` or `<leader>cc` to execute the cell
3. Use `]]` / `[[` to navigate between cells

## Changes from Previous Setup

- **`<C-cr>` now executes functions** (previously executed cells)
- **Cell execution moved to `<leader><cr>`** (less frequent operation)
- **Added `<C-S-cr>`** for execute-and-jump workflow
- **Fixed R pipe conflict**: Changed from `<C-m>` to `<C-p>` (Ctrl+m = Enter in terminals)
