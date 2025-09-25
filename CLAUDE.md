# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Neovim configuration using Lazy.nvim as the plugin manager. The configuration is structured using Lua and follows a modular approach with plugins organized in separate files.

## Architecture

- **Entry Point**: `init.lua` - Bootstraps Lazy.nvim and loads core configuration
- **Core Configuration**: `lua/vim-options.lua` - Basic Neovim settings (tabs, line numbers, leader key)
- **Plugin Management**: Uses Lazy.nvim for plugin management with lock file (`lazy-lock.json`)
- **Plugin Configuration**: Individual plugin configurations in `lua/plugins/` directory

## Key Plugin Structure

### Core Components
- **LSP Configuration** (`lua/plugins/lsp-config.lua`): Mason + nvim-lspconfig setup with TypeScript, Lua, HTML, CSS, and Vue support
- **File Navigation** (`lua/plugins/telescope.lua`): Telescope for fuzzy finding with UI-select extension
- **Syntax Highlighting** (`lua/plugins/treesitter.lua`): Tree-sitter with auto-install enabled
- **File Explorer** (`lua/plugins/neo-tree.lua`): Neo-tree for sidebar file browsing
- **Formatting/Linting** (`lua/plugins/none-ls.lua`): null-ls with Prettier, Stylua, and ESLint integration

### UI/Theme
- **Colorscheme** (`lua/plugins/catppuccin.lua`): Catppuccin theme
- **Status Line** (`lua/plugins/lualine.lua`): Lualine with Dracula theme

## Key Keybindings

- `<Space>` - Leader key
- `<C-p>` - Telescope find files
- `<leader>b` - Toggle Neo-tree file explorer
- `<leader>gf` - Format code using LSP
- `<leader>ca` - Code actions
- `K` - LSP hover documentation
- `gd` - Go to definition

## Development Workflow

1. **Plugin Management**: Use `:Lazy` to manage plugins (install, update, clean)
2. **Language Support**: Mason automatically installs LSP servers for configured languages
3. **Formatting**: Use `<leader>gf` to format code with configured formatters (Prettier for JS/TS, Stylua for Lua)
4. **File Navigation**: Use `<C-p>` for fuzzy file finding, `<leader>b` for file tree
5. **LSP Features**: Hover with `K`, go to definition with `gd`, code actions with `<leader>ca`

## Configuration Files

- `.luarc.json` - Lua language server configuration (defines `vim` global)
- `lazy-lock.json` - Plugin version lock file (similar to package-lock.json)

## Language Support

Currently configured for:
- Lua (lua_ls)
- TypeScript/JavaScript (ts_ls with Vue support)
- HTML (with EJS support)
- CSS (cssls)
- Vue.js (via TypeScript plugin)

## Adding New Plugins

Create a new file in `lua/plugins/` returning a Lazy.nvim plugin specification table. The plugin will be automatically loaded by the `require("lazy").setup('plugins')` call in `init.lua`.