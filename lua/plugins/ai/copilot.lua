return {
  'github/copilot.vim',
  -- Set before plugin/copilot.vim installs its insert-mode mappings.
  init = function()
    vim.g.copilot_no_tab_map = true
    -- Use <C-I> to accept suggestions while leaving <Tab> unmapped.
    vim.keymap.set('i', '<C-I>', 'copilot#Accept("\\<CR>")', {
      expr = true,
      replace_keycodes = false,
    })
  end,
}
