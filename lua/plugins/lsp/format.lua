return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  keys = {
    {
      '<leader>fb',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = '',
      desc = '[F]ormat buffer',
    },
  },
  opts = {
    format_on_save = function(buf)
      -- Node can take more than a second on a cold GUI launch.
      local ft = vim.bo[buf].filetype
      return { timeout_ms = (ft == 'markdown' or ft == 'yaml') and 3000 or 1000, lsp_format = 'fallback' }
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      yaml = { 'prettier' },
      markdown = { 'prettier' },
      python = { 'ruff_fix', 'ruff_format' },
    },
    notify_on_error = false,
  },
}
