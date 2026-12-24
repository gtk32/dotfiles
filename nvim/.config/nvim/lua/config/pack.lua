-- Native plugin management via Neovim 0.12/0.13 vim.pack.
-- Manage plugins with :packupdate, :packdel, and :checkhealth vim.pack.

local function gh(repo)
  return 'https://github.com/' .. repo
end

-- Build/update hooks must be registered before vim.pack.add().
vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('pack_hooks', { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then
        vim.cmd.packadd('nvim-treesitter')
      end
      vim.cmd('TSUpdate')
    end
  end,
})

vim.pack.add({
  { src = gh('bluz71/vim-moonfly-colors'), name = 'moonfly' },
  gh('nvim-tree/nvim-web-devicons'),
  gh('nvim-lualine/lualine.nvim'),
  { src = gh('akinsho/bufferline.nvim'), version = vim.version.range('*') },
  gh('lewis6991/gitsigns.nvim'),
  gh('stevearc/oil.nvim'),
  gh('nvim-mini/mini.pairs'),
  gh('nvim-mini/mini.pick'),
  gh('catgoose/nvim-colorizer.lua'),
  { src = gh('nvim-treesitter/nvim-treesitter'), version = 'main' },
  gh('mason-org/mason.nvim'),
  gh('neovim/nvim-lspconfig'),
  gh('mason-org/mason-lspconfig.nvim'),
  gh('mfussenegger/nvim-lint'),
}, { confirm = false })

require('plugins.colors')
require('plugins.bufferline')
require('plugins.gitsigns')
require('plugins.oil')
require('plugins.mini-pairs')
require('plugins.mini-pick')
require('plugins.colorizer')
require('plugins.treesitter')
require('plugins.lsp')
