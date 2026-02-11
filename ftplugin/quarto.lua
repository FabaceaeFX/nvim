local api = vim.api
local ts = vim.treesitter

vim.b.slime_cell_delimiter = '```'
vim.b['quarto_is_r_mode'] = nil
vim.b['reticulate_running'] = false

vim.bo.commentstring = '<!-- %s -->'

-- wrap text, but by word no character
-- indent the wrappped line
vim.wo.wrap = true
vim.wo.linebreak = true
vim.wo.breakindent = true
vim.wo.showbreak = '|'

-- don't run vim ftplugin on top
vim.api.nvim_buf_set_var(0, 'did_ftplugin', true)

-- markdown vs. quarto hacks
local ns = vim.api.nvim_create_namespace 'QuartoHighlight'
vim.api.nvim_set_hl(ns, '@markup.strikethrough', { strikethrough = false })
vim.api.nvim_set_hl(ns, '@markup.doublestrikethrough', { strikethrough = true })
vim.api.nvim_win_set_hl_ns(0, ns)

-- vim.api.nvim_set_hl(0, '@markup.codecell', { bg = '#000055' })
vim.api.nvim_set_hl(0, '@markup.codecell', {
  link = 'CursorLine',
})

-- Cell navigation
local function goto_next_cell()
  vim.cmd('normal! /^```{\\|^```$\\r')
end

local function goto_prev_cell()
  vim.cmd('normal! ?^```{\\|^```$\\r')
end

vim.keymap.set('n', '<leader>cn', goto_next_cell, { buffer = true, desc = '[c]ell [n]ext', silent = true })
vim.keymap.set('n', '<leader>cp', goto_prev_cell, { buffer = true, desc = '[c]ell [p]revious', silent = true })

-- Disable MiniPairs Enter mapping in Quarto files (causes R pipe insertion)
vim.keymap.set('i', '<CR>', '<CR>', { buffer = true, desc = 'Normal Enter key' })

