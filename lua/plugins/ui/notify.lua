return {
  'rcarriga/nvim-notify',
  keys = {
    {
      '<leader>dm',
      function()
        require('notify').dismiss { silent = true, pending = true }
      end,
      desc = 'Dismiss all Notifications',
    },
  },
  opts = {
    -- Normal is transparent. Fade notifications to the terminal background.
    background_colour = '#10171c',
    timeout = 20,
    max_height = function()
      return math.floor(vim.o.lines * 0.75)
    end,
    max_width = function()
      return math.floor(vim.o.columns * 0.75)
    end,
    on_open = function(win)
      vim.api.nvim_win_set_config(win, { zindex = 100 })
    end,
  },
}
