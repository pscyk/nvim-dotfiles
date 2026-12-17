return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  lazy = true,
  cmd = 'Neotree',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-tree/nvim-web-devicons',
  },
  opts = {
    -- Compos opens its own tree. Leave ordinary directory buffers to Snacks.
    filesystem = {
      hijack_netrw_behavior = 'disabled',
      bind_to_cwd = false,
    },
  },
}
