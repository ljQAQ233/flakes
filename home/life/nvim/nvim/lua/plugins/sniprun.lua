return {
  'michaelb/sniprun',
  build = 'sh install.sh',
  keys = {
    { '<leader>rr', '<Plug>SnipRun', mode = 'v', desc = 'SnipRun' },
    { '<leader>rr', '<Plug>SnipRun', mode = 'n', desc = 'SnipRun' },
    {
      '<leader>rf',
      '<Plug>SnipRunOperator',
      mode = 'n',
      desc = 'SnipRunOperator',
    },
  },
  config = function()
    require('sniprun').setup({
      interpreter_options = {
        GFM_original = {
          default_filetype = 'bash',
        },
        Generic = {
          error_truncate = 'long',
          Nim_original = {
            supported_filetypes = { 'nim' },
            extension = '.nim',
            interpreter = 'nim r --hints:off --verbosity:0',
            compiler = '',
            exe_name = 'main',
          },
        },
      },
    })
  end,
}
