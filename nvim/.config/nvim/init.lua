require('config.options')
require('config.keybinds')
require('config.autocmd')
require('config.pack')

-- Built-in optional plugins (Neovim 0.12+)
vim.cmd.packadd('nvim.undotree')
vim.cmd.packadd('nvim.difftool')

-- Experimental redesigned message/cmdline UI (eliminates "Press ENTER" prompts)
require('vim._core.ui2').enable()
