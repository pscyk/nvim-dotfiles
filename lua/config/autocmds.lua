vim.api.nvim_create_autocmd('TextYankPost', {
  group = vim.api.nvim_create_augroup('YankHighlight', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspActions', { clear = true }),
  desc = 'LSP actions',
  callback = function(event)
    local function map(keys, action, desc, mode)
      vim.keymap.set(mode or 'n', keys, action, { buffer = event.buf, desc = 'LSP: ' .. desc })
    end

    map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
    map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'v' })

    -- gd and gD use the global Snacks mappings in plugins/tools/snacks.lua.
    map('<leader>D', function()
      Snacks.picker.lsp_type_definitions()
    end, 'Type [D]efinition')
    map('<leader>li', function()
      Snacks.picker.lsp_incoming_calls()
    end, '[L]ist [I]ncoming calls')
    map('<leader>lo', function()
      Snacks.picker.lsp_outgoing_calls()
    end, '[L]ist [O]utgoing calls')

    map('K', vim.lsp.buf.hover, 'Hover Documentation')
    map('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')
    map('<leader>wa', vim.lsp.buf.add_workspace_folder, '[W]orkspace [A]dd Folder')
    map('<leader>wr', vim.lsp.buf.remove_workspace_folder, '[W]orkspace [R]emove Folder')
    map('<leader>wl', function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, '[W]orkspace [L]ist Folders')
  end,
})
