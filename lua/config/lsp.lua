vim.lsp.config('basedpyright', require 'config.lsp.basedpyright')
vim.lsp.enable { 'basedpyright', 'ruff', 'ty', 'zls', 'gopls', 'lua_ls', 'rust_analyzer' }
