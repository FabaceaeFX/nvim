--return {
--  { -- Highlight, edit, and navigate code
--    'nvim-treesitter/nvim-treesitter',
--    build = ':TSUpdate',
--    main = 'nvim-treesitter.configs', -- Sets main module to use for opts
--    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
--    opts = {
--      ensure_installed = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' },
--      -- Autoinstall languages that are not installed
--      auto_install = true,
--      highlight = {
--        enable = true,
--        -- Some languages depend on vim's regex highlighting system (such as Ruby) for indent rules.
--        --  If you are experiencing weird indenting issues, add the language to
--        --  the list of additional_vim_regex_highlighting and disabled languages for indent.
--        additional_vim_regex_highlighting = { 'ruby' },
--      },
--      indent = { enable = true, disable = { 'ruby' } },
--    },
--    -- There are additional nvim-treesitter modules that you can use to interact
--    -- with nvim-treesitter. You should go explore a few and see what interests you:
--    --
--    --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
--    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
--    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
--  },
--}
-- vim: ts=2 sts=2 sw=2 et
-- return {
--   {
--     'nvim-treesitter/nvim-treesitter',
--     build = ':TSUpdate',
--     opts = {
--       highlight = {
--         enable = true,
--         additional_vim_regex_highlighting = { 'markdown', 'r' },
--       },
--       indent = { enable = true },
--       textobjects = {
--         move = {
--           enable = true,
--           set_jumps = false, -- you can change this if you want.
--           goto_next_start = {
--             --- ... other keymaps
--             [']b'] = { query = '@code_cell.inner', desc = 'next code block' },
--           },
--           goto_previous_start = {
--             --- ... other keymaps
--             ['[b'] = { query = '@code_cell.inner', desc = 'previous code block' },
--           },
--         },
--         select = {
--           enable = true,
--           lookahead = true, -- you can change this if you want
--           keymaps = {
--             --- ... other keymaps
--             ['ib'] = { query = '@code_cell.inner', desc = 'in block' },
--             ['ab'] = { query = '@code_cell.outer', desc = 'around block' },
--           },
--         },
--         swap = { -- Swap only works with code blocks that are under the same
--           -- markdown header
--           enable = true,
--           swap_next = {
--             --- ... other keymap
--             ['<leader>sbl'] = '@code_cell.outer',
--           },
--           swap_previous = {
--             --- ... other keymap
--             ['<leader>sbh'] = '@code_cell.outer',
--           },
--         },
--       },
--     },
--   },
-- }
return {
  {
    'nvim-treesitter/nvim-treesitter',
    dev = false,
    branch = 'main',
    dependencies = {
      {
        'nvim-treesitter/nvim-treesitter-textobjects',
        branch = 'main',
        init = function()
          -- Disable entire built-in ftplugin mappings to avoid conflicts.
          -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
          vim.g.no_plugin_maps = true

          -- Or, disable per filetype (add as you like)
          -- vim.g.no_python_maps = true
          -- vim.g.no_ruby_maps = true
          -- vim.g.no_rust_maps = true
          -- vim.g.no_go_maps = true
        end,
        config = function()
          require('nvim-treesitter-textobjects').setup {
            select = {
              -- Automatically jump forward to textobj, similar to targets.vim
              lookahead = true,
            },
          }

          -- select
          vim.keymap.set({ 'x', 'o' }, 'am', function()
            require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects')
          end)
          vim.keymap.set({ 'x', 'o' }, 'im', function()
            require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects')
          end)
          vim.keymap.set({ 'x', 'o' }, 'ac', function()
            require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects')
          end)
          vim.keymap.set({ 'x', 'o' }, 'ic', function()
            require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects')
          end)
          -- You can also use captures from other query groups like `locals.scm`
          vim.keymap.set({ 'x', 'o' }, 'as', function()
            require('nvim-treesitter-textobjects.select').select_textobject('@local.scope', 'locals')
          end)

          -- move
          vim.keymap.set({ 'n', 'x', 'o' }, ']m', function()
            require('nvim-treesitter-textobjects.move').goto_next_start('@function.outer', 'textobjects')
          end)
          vim.keymap.set({ 'n', 'x', 'o' }, ']]', function()
            require('nvim-treesitter-textobjects.move').goto_next_start('@class.inner', 'textobjects')
          end)
          -- You can also pass a list to group multiple queries.
          vim.keymap.set({ 'n', 'x', 'o' }, ']o', function()
            require('nvim-treesitter-textobjects.move').goto_next_start({ '@loop.inner', '@loop.outer' }, 'textobjects')
          end)
          -- You can also use captures from other query groups like `locals.scm` or `folds.scm`
          vim.keymap.set({ 'n', 'x', 'o' }, ']s', function()
            require('nvim-treesitter-textobjects.move').goto_next_start('@local.scope', 'locals')
          end)
          vim.keymap.set({ 'n', 'x', 'o' }, ']z', function()
            require('nvim-treesitter-textobjects.move').goto_next_start('@fold', 'folds')
          end)

          vim.keymap.set({ 'n', 'x', 'o' }, ']M', function()
            require('nvim-treesitter-textobjects.move').goto_next_end('@function.outer', 'textobjects')
          end)
          vim.keymap.set({ 'n', 'x', 'o' }, '][', function()
            require('nvim-treesitter-textobjects.move').goto_next_end('@class.inner', 'textobjects')
          end)

          vim.keymap.set({ 'n', 'x', 'o' }, '[m', function()
            require('nvim-treesitter-textobjects.move').goto_previous_start('@function.outer', 'textobjects')
          end)
          vim.keymap.set({ 'n', 'x', 'o' }, '[[', function()
            require('nvim-treesitter-textobjects.move').goto_previous_start('@class.inner', 'textobjects')
          end)

          vim.keymap.set({ 'n', 'x', 'o' }, '[M', function()
            require('nvim-treesitter-textobjects.move').goto_previous_end('@function.outer', 'textobjects')
          end)
          vim.keymap.set({ 'n', 'x', 'o' }, '[]', function()
            require('nvim-treesitter-textobjects.move').goto_previous_end('@class.inner', 'textobjects')
          end)
        end,
      },
    },

    run = ':TSUpdate',
    config = function()
      -- Map quarto filetype to markdown parser
      vim.treesitter.language.register('markdown', 'quarto')

      require('nvim-treesitter.config').setup {
        highlight = {
          enable = true,
          disable = {},  -- don't disable any languages
        },
        indent = { enable = true },
        ensure_installed = {
          'r',
          'python',
          'markdown',
          'markdown_inline',
          'bash',
          'yaml',
          'lua',
          'vim',
          'query',
          'vimdoc',
          'html',
          'mermaid',
          'typescript',
        },
        auto_install = true,
      }

      -- Auto-start treesitter for quarto/markdown files
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'quarto', 'markdown', 'r', 'python'},
        callback = function()
          vim.treesitter.start()
        end,
      })
    end,
  },
}
