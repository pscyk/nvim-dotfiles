return {
  'dwmkerr/whatsapp.nvim',
  cmd = 'WhatsApp',
  build = 'make build',
  config = function(plugin)
    -- Chat buffers and unsent drafts should stay out of Copilot completions.
    vim.g.copilot_filetypes = vim.tbl_extend('force', vim.g.copilot_filetypes or {}, {
      whatsapp = false,
      ['whatsapp-chats'] = false,
      ['whatsapp-compose'] = false,
    })

    -- The plugin ships its runtime under dist, outside lazy.nvim's plugin scan.
    vim.opt.runtimepath:append(plugin.dir .. '/dist')
    require('whatsapp').setup {
      images = { mode = (vim.env.TERM_PROGRAM == 'rex' or vim.env.REX_BLOCK) and 'kitty' or 'auto' },
      mark_read_on_view = false,
      notify = false,
    }
    vim.cmd.runtime 'plugin/whatsapp.lua'
  end,
}
