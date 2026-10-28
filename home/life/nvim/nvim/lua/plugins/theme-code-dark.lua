return {
  'tomasiser/vim-code-dark',
  enabled = vim.g.mytheme == 'code-dark',
  config = function()
    vim.g.codedark_modern = 1
    vim.g.codedark_italics = 1
    vim.cmd.colorscheme('codedark')
  end,
}
