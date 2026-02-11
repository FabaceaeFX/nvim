---
description: Guidelines for adding or modifying plugins in this Neovim config
globs:
  - "lua/plugins/*.lua"
alwaysApply: false
---

# Plugin Development Guidelines

## Before Adding a New Plugin

1. Check if existing plugins can handle the use case
2. Verify the plugin is actively maintained (recent commits)
3. Check compatibility with Neovim version (>= 0.9.0)
4. Review plugin dependencies and conflicts

## Plugin Specification Structure

Place new plugin specs in `lua/plugins/` directory. Use this template:

```lua
return {
  "author/plugin-name",

  -- Lazy loading options (choose appropriate ones)
  lazy = true,                    -- Don't load at startup
  event = "VeryLazy",            -- Load on VeryLazy event
  cmd = "CommandName",           -- Load on command
  ft = "filetype",               -- Load for filetype
  keys = {                       -- Load on keymap
    { "<leader>x", "<cmd>Command<cr>", desc = "Description" },
  },

  -- Dependencies
  dependencies = {
    "other/required-plugin",
  },

  -- Configuration options (if plugin supports opts)
  opts = {
    option1 = value1,
    option2 = value2,
  },

  -- Custom configuration function
  config = function(_, opts)
    local plugin = require("plugin-name")
    plugin.setup(opts)

    -- Additional setup if needed
  end,

  -- Initialization before loading (rarely needed)
  init = function()
    -- Set vim options or globals before plugin loads
  end,
}
```

## Local Plugin Development

For testing local plugins before publishing:

```lua
return {
  "username/plugin-name",
  dir = "~/projects/plugin-name",
  dev = true,
  -- ... rest of spec
}
```

Lazy.nvim will use the local directory instead of cloning from GitHub.

## Plugin Categories in This Config

- **Core editing**: mini.nvim, treesitter, blink-cmp
- **LSP/Completion**: lspconfig, mason, LuaSnip
- **Navigation**: telescope, oil.nvim, harpoon
- **Scientific computing**: quarto-nvim, vim-slime, jupytext, otter.nvim
- **UI/UX**: snacks.nvim, which-key, catppuccin/kanagawa
- **Git**: gitsigns, snacks.nvim git features
- **Utilities**: img-clip, nabla.nvim, comment-box

## Integration Points

### Keymaps
- Add keymaps in `lua/config/keymaps.lua`, not in plugin config
- Use which-key descriptions for discoverability
- Follow existing leader key patterns

### Autocommands
- Put in `lua/config/autocommands.lua` if general
- Put in `ftplugin/{filetype}.lua` if filetype-specific
- Always create augroup for autocommands

### Utility Functions
- Place shared utilities in `lua/utils/`
- Keep plugin-specific utilities in plugin config

## Testing New Plugins

1. Add plugin spec to appropriate file in `lua/plugins/`
2. Run `:Lazy sync` to install
3. Restart Neovim or run `:Lazy reload {plugin-name}`
4. Check `:Lazy log` for errors
5. Test functionality thoroughly
6. Check startup time impact with `:Lazy profile`

## Removing Plugins

1. Delete or comment out plugin spec
2. Run `:Lazy clean` to remove plugin
3. Check for orphaned configuration in:
   - `lua/config/keymaps.lua`
   - `lua/config/autocommands.lua`
   - `ftplugin/` files

## Common Plugin Patterns

### Telescope Extension
```lua
return {
  "telescope.nvim",
  dependencies = {
    "new-telescope-extension",
  },
  config = function()
    require("telescope").load_extension("extension_name")
  end,
}
```

### LSP Server Configuration
```lua
-- In lua/plugins/lspconfig.lua
servers = {
  new_server = {
    settings = {
      -- server-specific settings
    },
  },
}
```

### TreeSitter Parser
```lua
-- In lua/plugins/treesitter.lua
ensure_installed = {
  "existing_parsers",
  "new_parser",
}
```

## Performance Considerations

- Lazy load plugins that aren't needed at startup
- Use `event = "VeryLazy"` for non-critical plugins
- Avoid expensive operations in `init` functions
- Profile startup time regularly: `nvim --startuptime startup.log`
