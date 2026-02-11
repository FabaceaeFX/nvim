# Plugin Load Failure

## Error Signature
```
Failed to load plugin: {plugin-name}
Error in plugin config
lazy.nvim: Error while loading plugin
```

## Impact
- Plugin features unavailable
- Potential cascading failures in dependent plugins
- Keymaps may be undefined

## Root Cause
Common causes:
1. Plugin spec has syntax errors
2. Missing dependencies
3. Plugin requires external tools not installed
4. Version incompatibility with Neovim
5. Conflicting plugin specifications

## Resolution Steps

### Quick Fix
1. Check Lazy status:
   ```vim
   :Lazy
   ```
2. Look for red error indicators next to plugin name
3. Try syncing:
   ```vim
   :Lazy sync
   ```
4. If that fails, reload Neovim

### Detailed Investigation

1. **Check error messages**
   ```vim
   :Lazy log
   :messages
   ```
   - Look for stack traces
   - Note which file has the error

2. **Verify plugin spec syntax**
   - Open the plugin file in `lua/plugins/`
   - Check for:
     - Missing commas
     - Unclosed brackets/braces
     - Typos in plugin names
     - Invalid configuration keys

3. **Check dependencies**
   ```vim
   :Lazy
   ```
   - Look at `dependencies` field in plugin spec
   - Verify all dependencies are loaded (green checkmark)
   - Install missing dependencies

4. **Verify external requirements**
   ```bash
   # For telescope dependencies
   which rg fd

   # For LSP servers
   npm list -g | grep language-server

   # For Python plugins
   pip list | grep pynvim
   ```

5. **Test with minimal spec**
   - Comment out all plugin options except the repo URL
   - Run `:Lazy reload {plugin-name}`
   - Gradually add back options to find the culprit

6. **Check for conflicts**
   - Look for duplicate plugin specs in different files
   - Check for conflicting keymaps
   - Use `:map` to see all mappings

### Common Issues

**Lazy loading problems**
```lua
-- Bad: circular dependency
{
  "plugin-a",
  dependencies = { "plugin-b" },
  event = "VeryLazy",
}
{
  "plugin-b",
  dependencies = { "plugin-a" },  -- circular!
  event = "VeryLazy",
}
```

**Missing required setup**
```lua
-- Bad: forgot to call setup
{
  "plugin-name",
  config = function()
    -- Missing: require("plugin-name").setup()
  end,
}

-- Good
{
  "plugin-name",
  config = function()
    require("plugin-name").setup({})
  end,
}
```

**Wrong lazy loading trigger**
```lua
-- Bad: plugin needs to load earlier
{
  "nvim-treesitter",
  event = "VeryLazy",  -- Too late!
}

-- Good
{
  "nvim-treesitter",
  event = { "BufReadPre", "BufNewFile" },
}
```

## Prevention
1. Always test new plugins in isolation first
2. Use `:Lazy profile` to check load times and order
3. Run `:checkhealth lazy` after adding plugins
4. Keep a backup of `lazy-lock.json` before major updates
5. Follow plugin-development.md guidelines

## Related Issues
- LSP not attaching (if LSP-related plugin fails)
- Keymap conflicts

## Last Updated
2026-01-23 by System
