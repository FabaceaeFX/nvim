# LSP Not Attaching to Buffer

## Error Signature
```
No LSP client found
:LspInfo shows "0 clients attached to this buffer"
```

## Impact
- No code completion
- No diagnostics
- No hover documentation
- Go-to-definition not working

## Root Cause
Several possible causes:
1. LSP server not installed via Mason
2. Filetype not detected correctly
3. LSP server configuration error
4. Server crashed or failed to start

## Resolution Steps

### Quick Fix
1. Check if server is running:
   ```vim
   :LspInfo
   ```
2. Verify filetype is correct:
   ```vim
   :set filetype?
   ```
3. Restart LSP:
   ```vim
   :LspRestart
   ```

### Detailed Investigation

1. **Check Mason installation**
   ```vim
   :Mason
   ```
   - Verify the server for your filetype is installed (e.g., `pyright` for Python)
   - If not installed, select it and press `i`

2. **Check LSP logs**
   ```vim
   :LspLog
   ```
   - Look for error messages or stack traces
   - Common errors: missing dependencies, incorrect configuration

3. **Verify server configuration**
   - Check `lua/plugins/lspconfig.lua`
   - Ensure the server is in the `servers` table
   - Check for any custom `on_attach` or `capabilities` issues

4. **Test with minimal config**
   ```bash
   nvim --clean -c "lua vim.cmd('edit test.py')"
   ```
   - If it works, issue is in your config
   - Binary search through your config to find the culprit

5. **Check for conflicting plugins**
   - Run `:Lazy profile` to see load order
   - Disable plugins one by one to isolate conflict

### Common Fixes by Language

**Python (pyright)**
```vim
:Mason
" Install pyright if missing
" Check Python path is correct
:lua print(vim.fn.exepath('python'))
```

**Lua (lua_ls)**
```vim
:Mason
" Install lua-language-server
" Check workspace library settings in lspconfig.lua
```

**R (r_language_server)**
```bash
# In R console
install.packages("languageserver")
```

## Prevention
1. Always install LSP servers via Mason when possible
2. Run `:checkhealth lsp` after adding new servers
3. Keep Mason and lspconfig updated: `:Lazy sync`
4. Document any custom server configurations

## Related Issues
- Plugin load failure
- Mason installation errors

## Last Updated
2026-01-23 by System
