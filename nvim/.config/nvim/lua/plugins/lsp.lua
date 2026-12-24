-- Mason installs language servers into stdpath('data')/mason (cross-platform).
require('mason').setup()

-- Configure servers via Neovim's native LSP API before mason-lspconfig enables them.
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      diagnostics = { globals = { 'vim' } },
    },
  },
})

-- mason-lspconfig v2 automatically calls vim.lsp.enable() for installed servers.
require('mason-lspconfig').setup({
  ensure_installed = {
    'ansiblels',
    'lua_ls',
    'bashls',
  },
})

-- Buffer-local LSP setup: native autocompletion & go-to-definition.
-- Built-in LSP defaults stay active: K, grn, gra, grr, gri, grt, grx, gO.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user_lsp_attach', { clear = true }),
  callback = function(ev)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buf = ev.buf, desc = 'Go to definition' })

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

-- Diagnostics: use built-in [d / ]d jumps with floating detail on jump.
vim.keymap.set('n', '<leader>k', vim.diagnostic.setloclist, { desc = 'Open diagnostic list' })

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '',
      [vim.diagnostic.severity.HINT] = '󰌵',
    },
  },
  jump = {
    on_jump = function(diagnostic, bufnr)
      if diagnostic then
        vim.diagnostic.open_float({ buf = bufnr, scope = 'cursor', focus = false })
      end
    end,
  },
})

-- Linter for Ansible (runs only on yaml.ansible buffers via linters_by_ft).
local lint = require('lint')
lint.linters_by_ft = {
  ['yaml.ansible'] = { 'ansible_lint' },
}

vim.api.nvim_create_autocmd('BufWritePost', {
  group = vim.api.nvim_create_augroup('user_nvim_lint', { clear = true }),
  callback = function()
    lint.try_lint()
  end,
})
