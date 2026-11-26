return {
  'nickjvandyke/opencode.nvim',
  commit = '4851ae503585dc5142ad66a98e8952a74e1f7b3a',
  version = '*',
  keys = {
    {
      '<leader>oa',
      function()
        require('opencode').ask('@this: ')
      end,
      desc = 'Ask OpenCode…',
      mode = 'x',
    },
    {
      '<leader>os',
      function()
        require('opencode').select()
      end,
      desc = 'Select OpenCode…',
      mode = 'x',
    },
    {
      '<leader>oS',
      function()
        require('mylib.opencode_session').select()
      end,
      desc = 'Select OpenCode session…',
    },
    {
      'go',
      function()
        return require('opencode').operator('@this ')
      end,
      desc = 'Append range to OpenCode',
      expr = true,
      mode = 'x',
    },
    {
      'goo',
      function()
        return require('opencode').operator('@this ') .. '_'
      end,
      desc = 'Append line to OpenCode',
      expr = true,
      mode = 'x',
    },
  },
  config = function()
    ---@type opencode.Opts
    vim.g.opencode_opts = {
      server = {
        start = function()
          vim.fn.jobstart({
            'kitty',
            '--detach',
            '--title',
            'OpenCode',
            'opencode',
          }, { detach = true })
        end,
      },
    }

    vim.o.autoread = true -- Required for `vim.g.opencode_opts.events.reload`

    require('mylib.opencode_session').setup()
  end,
}
