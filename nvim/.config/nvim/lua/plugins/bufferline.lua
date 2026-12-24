require('bufferline').setup({
  options = {
    -- indicator style: "underline", "none", or a custom string
    indicator = {
      icon = '▎',
      style = 'icon',
    },
  },
})

-- Keybinds
vim.keymap.set('n', '\x1b[9;5u', '<C-Tab>', { remap = true }) -- Matches kitty.conf ctrl+tab send_text
vim.keymap.set('n', '<C-Tab>', '<Cmd>BufferLineCycleNext<CR>', { silent = true, desc = 'Next buffer' })
vim.keymap.set('n', '<C-q>', '<Cmd>bdelete<CR>', { silent = true, desc = 'Close current buffer' })
