vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- GUI launches may omit Homebrew, which breaks the Node-based formatters.
if vim.fn.has 'mac' == 1 then
  local paths = vim.split(vim.env.PATH, ':', { plain = true })
  for _, dir in ipairs { '/opt/homebrew/bin', '/usr/local/bin' } do
    if vim.fn.isdirectory(dir) == 1 and not vim.list_contains(paths, dir) then
      vim.env.PATH = vim.env.PATH .. ':' .. dir
    end
  end
end

require 'config.lazy'
require('lazy').setup {
  spec = {
    { import = 'plugins.ui' },
    { import = 'plugins.editor' },
    { import = 'plugins.lsp' },
    { import = 'plugins.ai' },
    { import = 'plugins.tools' },
    { import = 'plugins.lang' },
  },
  checker = { enabled = true },
}

require 'config.options'
require 'config.keymaps'
require 'config.autocmds'
require 'config.lsp'
require 'config.theme'
