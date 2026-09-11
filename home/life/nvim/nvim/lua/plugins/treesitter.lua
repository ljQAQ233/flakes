return {
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  init = function()
    vim.api.nvim_create_autocmd('FileType', {
      callback = function()
        local ft = vim.bo.filetype
        if ft ~= '' and vim.treesitter.language.add(ft) then
          vim.treesitter.start()
        end
      end,
    })
  end,
  config = function()
    require('nvim-treesitter').install({ 'c', 'markdown', 'nim' })
  end,
}
