vim.lsp.config('basedpyright', require 'config.lsp.basedpyright')
vim.filetype.add { extension = { blood = 'blood' } }
vim.lsp.config('blood', {
  cmd = { vim.fn.exepath('blood') ~= '' and 'blood' or vim.fn.expand('~/.local/bin/blood'), 'lsp' },
  filetypes = { 'blood' },
  root_markers = { 'package.blood', '.git' },
})
vim.lsp.enable { 'basedpyright', 'blood', 'ruff', 'ty', 'zls', 'gopls', 'lua_ls', 'rust_analyzer' }
