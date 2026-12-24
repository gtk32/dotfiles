-- Render color codes (#RGB, #RRGGBB(A), rgb()/hsl()/oklch(), CSS vars) with
-- their actual color as background — highlights live while typing.
require('colorizer').setup({
  filetypes = { '*' },
  options = {
    parsers = {
      css = true, -- hex (#RGB/#RRGGBB/#RRGGBBAA), rgb/hsl/oklch, css vars
      names = { enable = false }, -- css color names off: too noisy in code
    },
    display = {
      mode = 'background',
    },
  },
})
