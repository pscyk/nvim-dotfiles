return {
  'tpope/vim-fugitive',
  {
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
      on_attach = function(bufnr)
        vim.keymap.set('n', '<leader>ghp', require('gitsigns').preview_hunk, { buffer = bufnr, desc = 'git hunk' })

        local function map_hunk(key, direction, diff_key)
          vim.keymap.set({ 'n', 'v' }, key, function()
            if vim.wo.diff then
              vim.cmd.normal { vim.v.count1 .. diff_key, bang = true }
            else
              require('gitsigns').nav_hunk(direction)
            end
          end, { buffer = bufnr, desc = 'Jump to ' .. direction .. ' hunk' })
        end
        map_hunk(']g', 'next', ']c')
        map_hunk('[g', 'prev', '[c')
      end,
    },
  },
}
