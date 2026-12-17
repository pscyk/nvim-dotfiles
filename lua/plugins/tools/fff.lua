return {
  'dmtrKovalenko/fff',
  name = 'fff.nvim', -- Keep the existing lockfile and install directory after the upstream rename.
  build = function()
    -- downloads a prebuilt binary, falls back to building with cargo
    require('fff.download').download_or_build_binary()
  end,
  opts = { lazy_sync = true, enable_home_dir_scanning = false },
  -- <leader>fF so it sits alongside snacks pickers (<leader>ff / <leader>sf)
  -- without clobbering them. fff is the fast Rust-based frecency picker.
  keys = {
    {
      '<leader>fF',
      function()
        -- Avoid indexing the entire home directory, including application data.
        if vim.uv.fs_realpath(vim.fn.getcwd()) == vim.uv.fs_realpath(vim.fn.expand '~') then
          return Snacks.picker.files()
        end
        require('fff').find_files()
      end,
      desc = 'FFF Find Files (fast)',
    },
  },
}
