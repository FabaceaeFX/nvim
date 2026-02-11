-- return {
--   {
--     'catppuccin/nvim',
--     name = 'catppuccin',
--     lazy = false, -- load immediately
--     priority = 1000, -- load before other themes
--     config = function()
--       require('catppuccin').setup {
--         flavour = 'mocha',
--         term_colors = true,
--         transparent_background = false,
--         styles = { floats = 'transparent' },
--         integrations = {
--           treesitter = true,
--           telescope = true,
--           cmp = true,
--           native_lasp = { enable = true },
--         },
--       }
--       vim.cmd.colorscheme 'catppuccin'
--     end,
--   },
-- }
return {
  {
    'thesimonho/kanagawa-paper.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      require('kanagawa-paper').setup {
        transparent = false,
      }
      vim.cmd.colorscheme 'kanagawa-paper'
      local bg = '#202020'
      local fg = '#c8c8c8'

      local groups = {
        'Normal',
        'NormalNC',
        'NormalFloat',
        'SignColumn',
        'FoldColumn',
        'EndOfBuffer',
        'MsgArea',

        -- UI
        'Pmenu',
        'PmenuSel',
        'FloatBorder',
        'WinSeparator',

        -- Telescope / fuzzy finders
        'TelescopeNormal',
        'TelescopeBorder',
        'TelescopePromptNormal',
        'TelescopeResultsNormal',
        'TelescopePreviewNormal',
      }

      for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = bg, fg = fg })
      end

      -- Custom syntax highlighting for R and Python
      -- Matches terminal (kitty) color palette for consistency
      local syntax_colors = {
        variable = '#9fbad8',      -- yellow from terminal (color3)
        string = '#9fbf8f',        -- bright green from terminal (color10)
        parameter = '#c0a070',     -- bright magenta from terminal (color13)
        member = '#8fbfbf',        -- bright cyan from terminal (color14)
        func = '#b89fb8' ,          -- bright blue from terminal (color12)
      }

      -- Apply to general treesitter groups
      vim.api.nvim_set_hl(0, '@variable', { fg = syntax_colors.variable })
      vim.api.nvim_set_hl(0, '@variable.parameter', { fg = syntax_colors.parameter })
      vim.api.nvim_set_hl(0, '@variable.member', { fg = syntax_colors.member })
      vim.api.nvim_set_hl(0, '@string', { fg = syntax_colors.string })
      vim.api.nvim_set_hl(0, '@function.call', { fg = syntax_colors.func })
      vim.api.nvim_set_hl(0, '@function.builtin', { fg = syntax_colors.func })

      -- Python-specific
      vim.api.nvim_set_hl(0, '@variable.python', { fg = syntax_colors.variable })
      vim.api.nvim_set_hl(0, '@variable.parameter.python', { fg = syntax_colors.parameter })
      vim.api.nvim_set_hl(0, '@variable.member.python', { fg = syntax_colors.member })
      vim.api.nvim_set_hl(0, '@string.python', { fg = syntax_colors.string })
      vim.api.nvim_set_hl(0, '@function.call.python', { fg = syntax_colors.func })
      vim.api.nvim_set_hl(0, '@function.builtin.python', { fg = syntax_colors.func })

      -- R-specific
      vim.api.nvim_set_hl(0, '@variable.r', { fg = syntax_colors.variable })
      vim.api.nvim_set_hl(0, '@variable.parameter.r', { fg = syntax_colors.parameter })
      vim.api.nvim_set_hl(0, '@variable.member.r', { fg = syntax_colors.member })
      vim.api.nvim_set_hl(0, '@string.r', { fg = syntax_colors.string })
      vim.api.nvim_set_hl(0, '@function.call.r', { fg = syntax_colors.func })
      vim.api.nvim_set_hl(0, '@function.builtin.r', { fg = syntax_colors.func })

    end,
  },
}
