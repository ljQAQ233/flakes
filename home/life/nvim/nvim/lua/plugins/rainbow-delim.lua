local highlight

if vim.fn.hlexists('csvCol1') then
  highlight = {
    'RainbowDelimiterCyan',
    'csvCol0',
    'csvCol1',
    'csvCol2',
    'csvCol3',
    'csvCol4',
  }
else
  highlight = {
    'RainbowDelimiterBlue',
    'RainbowDelimiterOrange',
    'RainbowDelimiterGreen',
    'RainbowDelimiterViolet',
    'RainbowDelimiterCyan',
  }
end

return {
  'hiphish/rainbow-delimiters.nvim',
  lazy = false,
  config = function()
    require('rainbow-delimiters.setup').setup({
      highlight = highlight,
    })
  end,
}
