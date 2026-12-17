return {
  'mfussenegger/nvim-lint',
  opts = {
    linters_by_ft = {
      fish = { 'fish' },
      python = { 'ruff' },
    },
  },
  config = function(_, opts)
    local lint = require 'lint'
    lint.linters_by_ft = opts.linters_by_ft
    local group = vim.api.nvim_create_augroup('nvim-lint', { clear = true })

    -- Keep the Ruff CLI as a fallback when the language server is unavailable.
    local function using_ruff_lsp(buf)
      return vim.bo[buf].filetype == 'python' and #vim.lsp.get_clients { name = 'ruff', bufnr = buf } > 0
    end

    -- A CLI process started at BufReadPost can finish after the LSP attaches.
    lint.linters.ruff = require('lint.util').wrap(lint.linters.ruff, function(diagnostic)
      if not using_ruff_lsp(0) then
        return diagnostic
      end
    end)
    vim.api.nvim_create_autocmd('LspAttach', {
      group = group,
      callback = function(event)
        if using_ruff_lsp(event.buf) then
          vim.diagnostic.reset(lint.get_namespace 'ruff', event.buf)
        end
      end,
    })

    vim.api.nvim_create_autocmd({ 'BufWritePost', 'BufReadPost', 'InsertLeave' }, {
      group = group,
      callback = function(event)
        local buf = event.buf
        if vim.bo[buf].buftype ~= '' or not lint.linters_by_ft[vim.bo[buf].filetype] or using_ruff_lsp(buf) then
          return
        end
        vim.api.nvim_buf_call(buf, lint.try_lint)
      end,
    })
  end,
}
