return {
  'builtbyleo/oc-2.nvim',
  enabled = vim.g.mytheme == 'oc-2',
  config = function()
    vim.cmd.colorscheme('oc-2')
  end,
}
