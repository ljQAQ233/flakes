return {
  'DanielEliasib/sweet-fusion',
  name = 'sweet-fusion',
  priority = 1000,
  enabled = vim.g.mytheme == 'sweet-fusion',
  opts = {
    -- Set transparent background
    transparency = false,
    dim_inactive = false,
  },
  config = function()
    vim.cmd.colorscheme('sweet-fusion')
  end,
}
