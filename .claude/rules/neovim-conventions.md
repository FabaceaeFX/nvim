---
description: Neovim Lua configuration conventions and patterns
globs:
  - "**/*.lua"
  - "init.lua"
  - "lazy-lock.json"
alwaysApply: false
---

# Neovim Configuration Conventions

## Code Style

- Use 4 spaces for indentation (set in `lua/config/options.lua`)
- Prefer explicit returns over implicit ones
- Use descriptive variable names, avoid abbreviations unless standard (e.g., `opts`, `buf`, `win`)

## Plugin Configuration Patterns

### Adding New Plugins

1. Create new spec in `lua/plugins/` directory
2. Use lazy.nvim spec format:
   ```lua
   return {
     "author/plugin-name",
     dependencies = { ... },
     opts = { ... },
     config = function(_, opts)
       require("plugin-name").setup(opts)
     end,
   }
   ```
3. For local development, use:
   ```lua
   dir = "~/projects/plugin-name",
   dev = true,
   ```

### Keymap Conventions

- Define keymaps in `lua/config/keymaps.lua` with which-key descriptions
- Use leader patterns:
  - `<leader>s*` - search/picker operations
  - `<leader>c*` - code operations (cells, terminals, formatting)
  - `<leader>g*` - git operations
  - `<leader>q*` - Quarto-specific operations
  - `Alt+hjkl` - window navigation
  - `Ctrl+hjkl` - harpoon file slots

### Filetype-Specific Settings

- Place in `ftplugin/{filetype}.lua`
- Use `vim.bo` for buffer-local options
- Use `vim.opt_local` for window-local options

## Module Organization

- `lua/config/` - Core Neovim configuration
- `lua/plugins/` - Plugin specifications (lazy.nvim)
- `lua/utils/` - Utility functions (e.g., terminal management)
- `ftplugin/` - Filetype-specific settings
- `after/queries/` - TreeSitter query customizations

## Common Patterns

### Safe Require
```lua
local ok, module = pcall(require, "module-name")
if not ok then
  vim.notify("Failed to load module-name", vim.log.levels.ERROR)
  return
end
```

### Autocommands
```lua
vim.api.nvim_create_autocmd("Event", {
  group = vim.api.nvim_create_augroup("GroupName", { clear = true }),
  pattern = "*.ext",
  callback = function()
    -- action
  end,
})
```

## Dependencies

This configuration assumes:
- Neovim >= 0.9.0
- Nerd Font in terminal
- ripgrep, fd (for telescope)
- npm (for LSP servers via mason)
- lazygit (for git UI)
- Python: ipython, jupytext
- R language server
