local treesitter = require('nvim-treesitter')
treesitter.setup()

local parsers = {
  'lua', 'vim', 'vimdoc', 'query', 'caddy', 'markdown', 'markdown_inline',
  'bash', 'yaml', 'python', 'json', 'css', 'html', 'toml', 'ini',
}

-- Reuse YAML for Ansible files and preserve the legacy INI filetype aliases.
vim.treesitter.language.register('yaml', 'yaml.ansible')
vim.treesitter.language.register('ini', { 'dosini', 'confini' })

local filetypes = {
  'lua', 'vim', 'help', 'query', 'caddy', 'markdown', 'bash', 'yaml',
  'yaml.ansible', 'python', 'json', 'css', 'html', 'toml', 'ini', 'dosini', 'confini',
}

local function start_treesitter(bufnr)
  if not vim.api.nvim_buf_is_valid(bufnr) or not vim.api.nvim_buf_is_loaded(bufnr) then
    return
  end

  local ok = pcall(vim.treesitter.start, bufnr)
  if ok then
    vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter_start', { clear = true }),
  pattern = filetypes,
  callback = function(event)
    start_treesitter(event.buf)
  end,
})

-- Only trigger async install when at least one configured parser is missing.
local installed = {}
for _, lang in ipairs(treesitter.get_installed()) do
  installed[lang] = true
end

local missing = vim.tbl_filter(function(lang)
  return not installed[lang]
end, parsers)

if #missing > 0 then
  treesitter.install(missing):await(function(err, ok)
    if err then
      vim.notify(tostring(err), vim.log.levels.ERROR, { title = 'nvim-treesitter' })
    elseif not ok then
      vim.notify('One or more Tree-sitter parsers failed to install', vim.log.levels.WARN,
        { title = 'nvim-treesitter' })
    end

    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      start_treesitter(bufnr)
    end
  end)
end
