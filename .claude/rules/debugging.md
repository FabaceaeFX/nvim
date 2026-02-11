---
description: Debugging Neovim configuration issues and plugin problems
alwaysApply: true
---

# Debugging Neovim Issues

## Automatic Runbook Checking

When the user says any of these phrases, search `docs/runbook/` for matching issues:
- "debug mode" / "check config"
- "plugin not working" / "LSP failing"
- "investigate" / "fix error"
- "why is X broken" / "X not working"

Check error signatures in runbook files and follow documented resolution steps.

## Common Debugging Commands

### Check Neovim Health
```vim
:checkhealth
:checkhealth lazy
:checkhealth lsp
```

### View Lazy.nvim Status
```vim
:Lazy
:Lazy log
:Lazy profile
```

### LSP Debugging
```vim
:LspInfo                    " Show LSP client status
:LspLog                     " View LSP logs
:lua vim.lsp.buf_get_clients()  " List attached clients
```

### View Error Messages
```vim
:messages                   " Show all messages
:lua vim.notify(vim.inspect(value))  " Inspect Lua values
```

### Reload Configuration
```vim
:source %                   " Reload current file
:Lazy reload {plugin}       " Reload specific plugin
:lua package.loaded['module'] = nil  " Unload module from cache
```

## Common Issues

### Plugins Not Loading
1. Check `:Lazy` for errors
2. Look at `lazy-lock.json` for version issues
3. Run `:Lazy sync` to update
4. Check for conflicting plugin specs

### LSP Not Attaching
1. Run `:LspInfo` to see client status
2. Check `:Mason` for installed servers
3. Verify filetype is correct: `:set filetype?`
4. Check server configuration in `lua/plugins/lspconfig.lua`

### Keymaps Not Working
1. Check which-key conflicts: `:WhichKey`
2. Verify leader key is set correctly
3. Use `:map <key>` to see what's mapped
4. Check loading order in `init.lua`

### Performance Issues
1. Run `:Lazy profile` to find slow plugins
2. Check startup time with `nvim --startuptime startup.log`
3. Review autocommands with `:au`
4. Consider lazy-loading more plugins

## Useful Lua Commands

```lua
-- Reload a module
package.loaded['module.name'] = nil
require('module.name')

-- Check if plugin is loaded
require('lazy.core.config').plugins['plugin-name']

-- Get buffer/window info
vim.api.nvim_buf_get_name(0)
vim.api.nvim_get_current_win()

-- Inspect table
vim.print(table)
```

## Log Files

- Neovim log: `~/.local/state/nvim/log`
- LSP logs: `:lua vim.cmd('edit ' .. vim.lsp.get_log_path())`
- Lazy.nvim: `:Lazy log`

## Read-Only Access Principles

When debugging:
- NEVER modify user configuration without explicit permission
- Read files to understand current state
- Suggest changes, don't make them automatically
- Explain what each change would do and why
