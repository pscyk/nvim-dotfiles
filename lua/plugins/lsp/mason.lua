return {
  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      'neovim/nvim-lspconfig',
    },
    -- lua/config/lsp.lua selects the active servers, including tools installed outside Mason.
    opts = { automatic_enable = false },
  },
  { 'j-hui/fidget.nvim', opts = {} },
}
