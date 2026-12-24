require('oil').setup({
  view_options = {
    show_hidden = true,
  },
  keymaps = {
    ['<BS>'] = { 'actions.parent', mode = 'n' },
    ['q'] = 'actions.close',
  },
})

vim.keymap.set('n', '<leader>cd', vim.cmd.Oil, { desc = 'Open Oil file manager' })
