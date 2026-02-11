# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

**Global Context**: See `~/.config/CLAUDE_CONTEXT.md` for i3, tmux, and neovim system configuration details.

## Overview

This is a personal Neovim configuration focused on scientific computing, Quarto documents, and multi-language REPL workflows. It supports Python (ipython), R, and bash code execution via vim-slime integration.

## Key Architecture

### Entry Point and Loading Order

`init.lua` sets leaders (`<space>`) then loads config modules in order:
1. `config.options` - editor settings (4-space tabs, relative numbers, undo files)
2. `config.global` - UI settings (2-space tabs override, diagnostics, custom commands)
3. `config.lazy` - lazy.nvim plugin manager bootstrap
4. `config.autocommands` - terminal keymaps, yank highlight
5. `config.keymaps` - extensive keybindings (~840 lines) with which-key integration
6. `config.redir` - custom `:Redir` command

### Plugin Management

Uses **lazy.nvim** with plugin specs in `lua/plugins/`. Local development plugins load from `~/projects` with fallback enabled.

Key plugin groups:
- **LSP**: lspconfig + mason (pyright, r_language_server, lua_ls, html, yaml, typescript)
- **Completion**: blink-cmp with LuaSnip
- **Quarto/Notebooks**: quarto-nvim, jupytext.nvim, vim-slime, img-clip.nvim, nabla.nvim
- **Navigation**: telescope.nvim, oil.nvim, harpoon, snacks.nvim pickers
- **UI**: snacks.nvim (toggles, git, diagnostics), catppuccin/kanagawa-paper colorscheme

### Terminal/REPL Integration

`lua/utils/term.lua` manages terminal connections:
- Tracks terminal buffers by type (ipython, R, bash)
- `send_lines()` sends code with special ipython cpaste handling
- `<leader>ct` connects buffer to terminal, `<CR>` in visual mode sends selection

### Filetype Configurations

`ftplugin/` contains per-filetype settings:
- `quarto.lua` / `markdown.lua`: Cell delimiters for vim-slime, text wrapping
- `markdown.lua`: Auto git sync for `~/notes/*.md` files (pull on enter, push on save)

### TreeSitter Customizations

`after/queries/` contains custom TreeSitter queries for markdown, quarto, python, r, rust, and norg syntax highlighting and textobjects.

## Important Keybinding Patterns

Keymaps are defined in `lua/config/keymaps.lua` with which-key descriptions. Key patterns:
- `<leader>s*` - search/picker operations (files, grep, buffers)
- `<leader>c*` - code operations (cells, terminals, formatting)
- `<leader>g*` - git operations (blame, branches, lazygit)
- `<leader>q*` - Quarto-specific (preview, run cells)
- `Alt+hjkl` - window navigation
- `Ctrl+hjkl` - harpoon file slots 1-4

## Dependencies

External tools required:
- Nerd Font in terminal
- ripgrep, fd (search)
- npm (LSP servers)
- lazygit (git UI)
- Python: ipython for REPL, jupytext for notebooks
- R: R language server

## File Patterns

- Plugin configs: `lua/plugins/*.lua` (one file per plugin group)
- Core config: `lua/config/*.lua`
- Utilities: `lua/utils/*.lua`
- Snippets: `snippets/*.json` (CSS, JSON, Markdown, Quarto, TeX)
