return {
  'abhilash26/mapledark.nvim',
  lazy = false,
  enabled = vim.g.mytheme == 'maple-dark',
  priority = 1000,
  config = function()
    vim.cmd.colorscheme('mapledark')
    vim.api.nvim_set_hl(0, '@keyword.import.c', {
      fg = '#c97fa0',
      italic = true,
    })
  end,
}
