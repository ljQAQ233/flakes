return {
  {
    'smit4k/shale.nvim',
    lazy = false,
    enabled = vim.g.mytheme == 'shale',
    priority = 1000,
    config = function()
      vim.cmd.colorscheme('shale')
    end,
  },
}
