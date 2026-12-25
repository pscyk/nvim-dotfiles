return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main', -- `master` is frozen and does not support Neovim 0.12
  lazy = false, -- load on startup so highlighting attaches to the first buffer
  build = ':TSUpdate',
  dependencies = {
    { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'main' },
  },
  config = function()
    -- [[ Configure Treesitter ]]
    -- The `main` branch is a thin wrapper: it installs parsers/queries, and the
    -- actual features (highlight, indent, fold) are provided by Neovim itself.
    -- See `:help nvim-treesitter` and `:help treesitter`.
    local TS = require 'nvim-treesitter'

    TS.setup {
      -- Parsers and queries are installed here (prepended to runtimepath).
      install_dir = vim.fn.stdpath 'data' .. '/site',
    }

    -- Keep the grammar in sync with queries/blood/highlights.scm.
    vim.api.nvim_create_autocmd('User', {
      pattern = 'TSUpdate',
      callback = function()
        require('nvim-treesitter.parsers').blood = {
          install_info = {
            url = 'https://github.com/anomalyco/tree-sitter-blood',
            revision = '53868306130cb4039580b2d12bf9d57684f93ab8',
          },
        }
      end,
    })

    local ensure_installed = {
      'bash', -- Noice command-line highlighting
      'blood',
      'c',
      'cpp',
      'go',
      'lua',
      'python',
      'rust',
      'tsx',
      'javascript',
      'typescript',
      'vimdoc',
      'vim',
      -- required by render-markdown.nvim
      'markdown',
      'markdown_inline',
    }
    local initial = TS.install(ensure_installed)
    initial:await(vim.schedule_wrap(function()
      initial = nil
    end))
    local available = TS.get_available()
    local installing = {}

    -- Enable treesitter highlighting + indentation per buffer, auto-installing
    -- missing parsers on the fly (replaces the old `auto_install = true`).
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
      callback = function(args)
        local buf = args.buf
        local ft = vim.bo[buf].filetype
        local lang = vim.treesitter.language.get_lang(ft)
        if not lang or not vim.list_contains(available, lang) then
          return
        end

        local function enable()
          if not vim.api.nvim_buf_is_loaded(buf) or vim.bo[buf].filetype ~= ft then
            return
          end
          if not vim.treesitter.language.add(lang) then
            return
          end
          vim.treesitter.start(buf, lang)
          if vim.treesitter.query.get(lang, 'indents') then
            vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end

        if vim.list_contains(TS.get_installed 'parsers', lang) then
          return enable()
        end
        -- Reuse a pending install if multiple buffers need the same parser.
        local task = installing[lang] or (vim.list_contains(ensure_installed, lang) and initial) or TS.install { lang }
        installing[lang] = task
        task:await(vim.schedule_wrap(function(err, ok)
          installing[lang] = nil
          if not err and (ok or vim.list_contains(TS.get_installed 'parsers', lang)) then
            enable()
          end
        end))
      end,
    })

    -- [[ Text objects ]] -- nvim-treesitter-textobjects `main` API
    require('nvim-treesitter-textobjects').setup {
      select = {
        lookahead = true, -- jump forward to textobj, like targets.vim
      },
      move = {
        set_jumps = true, -- record moves in the jumplist
      },
    }

    local select = require 'nvim-treesitter-textobjects.select'
    local move = require 'nvim-treesitter-textobjects.move'

    -- select
    for lhs, capture in pairs {
      ['aa'] = '@parameter.outer',
      ['ia'] = '@parameter.inner',
      ['af'] = '@function.outer',
      ['if'] = '@function.inner',
      ['ac'] = '@class.outer',
      ['ic'] = '@class.inner',
    } do
      vim.keymap.set({ 'x', 'o' }, lhs, function()
        select.select_textobject(capture, 'textobjects')
      end, { desc = 'TS select ' .. capture })
    end

    -- move
    local function map_move(fn, maps)
      for lhs, capture in pairs(maps) do
        vim.keymap.set({ 'n', 'x', 'o' }, lhs, function()
          fn(capture, 'textobjects')
        end, { desc = 'TS move ' .. capture })
      end
    end
    map_move(move.goto_next_start, { [']f'] = '@function.outer', [']m'] = '@function.outer', [']c'] = '@class.outer', [']k'] = '@class.outer' })
    map_move(move.goto_next_end, { [']F'] = '@function.outer', [']M'] = '@function.outer', [']C'] = '@class.outer' })
    map_move(move.goto_previous_start, { ['[f'] = '@function.outer', ['[m'] = '@function.outer', ['[k'] = '@class.outer' })
    map_move(move.goto_previous_end, { ['[F'] = '@function.outer', ['[M'] = '@function.outer', ['[C'] = '@class.outer' })

    -- Normal [c is Go to context. Preserve the original visual/operator motion.
    vim.keymap.set({ 'x', 'o' }, '[c', '[k', { remap = true, desc = 'TS previous class' })

    -- Neovim 0.12 tracks the selection per buffer and falls back to the LSP.
    vim.keymap.set('n', '<C-Space>', 'van', { remap = true, desc = 'TS init selection' })
    vim.keymap.set('x', '<C-Space>', 'an', { remap = true, desc = 'TS increment node' })
    vim.keymap.set('x', '<M-Space>', 'in', { remap = true, desc = 'TS decrement node' })
  end,
}
