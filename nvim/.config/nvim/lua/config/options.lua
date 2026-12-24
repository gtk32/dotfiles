-- OPTIONS

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indenting and tabs
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- Search settings and highlighting
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false

-- Appearance
vim.opt.termguicolors = true
vim.opt.signcolumn = 'yes'
vim.opt.winborder = 'rounded'
vim.opt.pumborder = 'rounded'

-- Clipboard: use Wayland/X11 locally; fall back to OSC 52 in containers/SSH
-- so yanks reach the host terminal clipboard (e.g. Kitty) without triggering
-- terminal read-clipboard prompts on `p` (use Ctrl+Shift+V to paste from host).
if not vim.env.WAYLAND_DISPLAY and not vim.env.DISPLAY then
  local osc52 = require('vim.ui.clipboard.osc52')
  local cache = { {}, 'v' }
  local function copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
      cache = { lines, regtype }
      send(lines, regtype)
    end
  end
  local function paste()
    return cache
  end
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = { ['+'] = copy('+'), ['*'] = copy('*') },
    paste = { ['+'] = paste, ['*'] = paste },
  }
end
vim.opt.clipboard = 'unnamedplus'

-- Cursor behaviour while scrolling
vim.opt.scrolloff = 8
vim.opt.smoothscroll = true

-- Swap / backup / persistent undo (pairs with built-in :Undotree)
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true

-- Mouse options
vim.opt.mouse = 'a'

-- Native autocompletion (Neovim 0.12+)
vim.opt.autocomplete = true
vim.opt.completeopt = { 'menu', 'menuone', 'noselect', 'popup' }

-- Miscellaneous
vim.opt.updatetime = 250
