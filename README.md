# Neovim Config

Personal Neovim configuration with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Structure

```
~/.config/nvim/
├── init.lua                 # Entry point
├── lua/
│   ├── config/              # Core configuration
│   │   ├── options.lua      # Vim options
│   │   ├── keymaps.lua      # Global keybindings
│   │   ├── autocmds.lua     # Autocommands & LSP keymaps
│   │   ├── lazy.lua         # Plugin manager bootstrap
│   │   ├── lsp.lua          # LSP server configuration
│   │   └── theme.lua        # Colorscheme
│   └── plugins/
│       ├── ai/              # AI assistants
│       │   ├── claudecode   # Claude Code integration
│       │   └── copilot      # GitHub Copilot (inline)
│       ├── editor/          # Editor enhancements
│       │   ├── treesitter   # Syntax highlighting
│       │   ├── flash        # Navigation
│       │   ├── harpoon      # File marks
│       │   └── ...
│       ├── lang/            # Language-specific
│       │   ├── render-markdown
│       │   └── img-clip
│       ├── lsp/             # LSP & completion
│       │   ├── mason        # LSP installer
│       │   ├── completion   # blink.cmp
│       │   ├── format       # conform.nvim
│       │   ├── lint         # nvim-lint
│       │   └── trouble      # Diagnostics
│       ├── tools/           # Utilities
│       │   ├── snacks       # Picker, explorer, terminal
│       │   ├── git          # Fugitive & gitsigns
│       │   └── ...
│       └── ui/              # Interface
│           ├── themes       # Tokyonight
│           ├── statusline   # Lualine
│           ├── bufferline   # Barbar
│           ├── noice        # Cmdline/notifications UI
│           └── which-key
├── snippets/                # VSCode-format snippets (loaded by blink.cmp)
└── spell/                   # Spell files
```

[Snacks](https://github.com/folke/snacks.nvim) provides the dashboard, picker,
explorer, terminal and lazygit. Noice and nvim-notify handle notifications.
Open the plugin manager with `:Lazy` or `:lazy`.

## Key Bindings

The leader key is `<Space>`.

| Key | Action |
|-----|--------|
| `<leader>f` | File explorer |
| `<leader>sf` | Find files |
| `<leader>sg` | Grep |
| `<leader>fF` | FFF file picker, with Snacks at the home directory |
| `<leader>sl` / `<leader>sL` | Load the current directory’s session / open the location list |
| `<leader>sp` / `<leader>sP` | Toggle spell checking / find a plugin spec |
| `<leader>ca` / `<leader>cA` | LSP code action in attached buffers / accept a Claude diff |
| `[c` | Jump to context in Normal mode |
| `[k` / `]k` | Previous / next class |
| `Ctrl+Space` / `Alt+Space` | Start or expand / shrink syntax selection |
| `<leader>gg` | Lazygit |
| `<leader>fb` | Format buffer |
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover docs |

## Sessions

Run `:SessionSave` once to create a session for the current directory.
`:SessionLoad` restores it and `:SessionDelete` removes an inactive session.
All three commands also accept a name. MiniSessions updates the active session
on exit. Save modified files before loading another session.

## WhatsApp

Run `:WhatsApp login` and scan the QR code from **WhatsApp → Linked devices → Link a device**.
[whatsapp.nvim](https://github.com/dwmkerr/whatsapp.nvim) is an unofficial linked device. It stores messages and media locally.
Use `:WhatsApp` to open the chat list, `Enter` to read, `i` to compose and `g?` for help.
**Writing the compose buffer sends the message.** This includes `:w` and the normal-mode `Ctrl+s` mapping.

Rex uses Kitty graphics for inline images. Other terminals use automatic detection.
Automatic read receipts and message notifications are off. Use `:WhatsApp stop` to close
the view and disconnect the process without unlinking the device.

## LSP Servers

Enabled via Neovim's native `vim.lsp.enable` (see `lua/config/lsp.lua`), with the
binaries provided by Mason: `basedpyright`, `ruff`, `ty`, `lua_ls`, `gopls`,
`rust_analyzer`, `zls`.

## Requirements

- Neovim 0.12+ for native syntax selection and nvim-treesitter
- Tree-sitter CLI 0.26.1+, a C compiler, tar and curl for parser installs
- Git, [lazygit](https://github.com/jesseduffield/lazygit)
- A [Nerd Font](https://www.nerdfonts.com/)
- ripgrep, fd (for snacks pickers)
- node + npm (GitHub Copilot, basedpyright, prettier)
- rust + cargo (rust_analyzer, code_runner)
- Go with toolchain selection, Make and a C compiler for the WhatsApp bridge, plus ImageMagick or macOS sips for inline images
