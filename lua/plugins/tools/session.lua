local function session_name(name)
  if name == '' then
    local cwd = vim.fn.getcwd()
    name = vim.fs.basename(cwd):gsub('%W', '_') .. '-' .. vim.fn.sha256(cwd):sub(1, 12)
  end
  if name:find '[/\\%c]' then
    return nil
  end
  return vim.endswith(name, '.vim') and name or name .. '.vim'
end

return {
  'nvim-mini/mini.sessions',
  cmd = { 'SessionSave', 'SessionDelete', 'SessionLoad' },
  opts = {
    directory = vim.fn.stdpath 'cache' .. '/session',
    file = '', -- Never source a project's Session.vim.
    autoread = false,
    autowrite = true,
  },
  config = function(_, opts)
    local sessions = require 'mini.sessions'
    sessions.setup(opts)

    local function complete(prefix)
      return vim.tbl_filter(function(name)
        return vim.startswith(name, prefix)
      end, vim.tbl_keys(sessions.detected))
    end

    for command, action in pairs { SessionSave = 'write', SessionLoad = 'read', SessionDelete = 'delete' } do
      vim.api.nvim_create_user_command(command, function(args)
        local name = session_name(args.args)
        if not name then
          return vim.notify('Use a session name without a path.', vim.log.levels.WARN)
        end
        if action ~= 'write' and vim.fn.filereadable(vim.fs.joinpath(opts.directory, name)) == 0 then
          return vim.notify('No saved session for ' .. name, vim.log.levels.INFO)
        end
        if action == 'read' then
          -- Mini checks listed buffers only. Protect hidden drafts as well.
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.bo[buf].modified then
              return vim.notify('Save changes in buffer ' .. buf .. ' before loading a session.', vim.log.levels.WARN)
            end
          end
        end
        sessions[action](name, action == 'delete' and { force = args.bang } or nil)
      end, { nargs = '?', bang = action == 'delete', complete = complete })
    end
  end,
  keys = {
    { '<leader>sl', '<cmd>SessionLoad<CR>', desc = 'Session Load' },
  },
}
