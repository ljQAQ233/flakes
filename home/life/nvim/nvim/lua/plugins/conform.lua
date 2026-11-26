return {
  'stevearc/conform.nvim',
  lazy = false,
  keys = {
    {
      -- format selected code
      '<leader>f',
      function()
        require('conform').format(
          { async = true, timeout_ms = 5000000 },
          function(err)
            if not err then
              local mode = vim.api.nvim_get_mode().mode
              if vim.startswith(string.lower(mode), 'v') then
                vim.api.nvim_feedkeys(
                  vim.api.nvim_replace_termcodes(
                    '<Esc>',
                    true,
                    false,
                    true
                  ),
                  'n',
                  true
                )
              end
            end
          end
        )
      end,
      mode = 'v',
      desc = 'Format selected code',
    },
  },
  config = function()
    require('conform').setup({
      formatters = {
        prettier_json_reloaded = {
          inherit = 'prettier',
          append_args = function(_, ctx)
            -- 没有文件名 (比如未命名 buffer) 时不做探测
            if ctx.filename == '' then
              return {}
            end
            local prettier = vim.fn.exepath('prettier')
            if prettier == '' then
              return {}
            end
            -- 找到项目的 prettier 配置就交给配置, 找不到才关闭尾逗号
            local found = vim
              .system(
                { prettier, '--find-config-path', ctx.filename },
                { text = true }
              )
              :wait()
            if found.code ~= 0 then
              return { '--trailing-comma=none' }
            end
            return {}
          end,
        },
      },
      formatters_by_ft = {
        ['lua'] = { 'stylua' },
        ['json'] = { 'prettier' },
        ['jsonc'] = { 'prettier_json_reloaded' },
        ['json5'] = { 'prettier' },
        ['yaml'] = { 'yamlfmt' },
        ['nix'] = { 'nixfmt' },
        ['rust'] = { 'rustfmt' },
        ['c'] = { 'clang-format' },
        ['cpp'] = { 'clang-format' },
      },
      format_on_save = function(bufnr)
        local filetype = vim.bo[bufnr].filetype
        local allowed = {
          'lua',
          'json',
          'jsonc',
          'json5',
          'yaml',
          'nix',
          'rust',
        }
        if vim.tbl_contains(allowed, filetype) then
          return {
            timeout_ms = 500,
            lsp_fallback = false,
          }
        end
      end,
    })
  end,
}
