# Neovim IDE configuration

This is a personal Neovim configuration, written in Lua, that turns Neovim into a full IDE. It is mainly for PHP and JavaScript/TypeScript work, and also covers Lua, Python, HTML, CSS, JSON and Docker.

## Layout

- `init.lua`: entry point, loads everything in `lua/config/`
- `lua/config/`: options, keymaps, globals and the lazy.nvim setup
- `lua/plugins/`: one file per plugin, loaded automatically by lazy.nvim
- `lua/customizations/`: custom code that extends plugins
- `after/lsp/`: one file per language server with its custom settings, named after the server. Neovim loads them itself
- `after/ftplugin/`: settings for specific filetypes
- `formatters/`: fallback formatter configs
- `mason/`: local Mason registry with our own package recipes
- `disabled/`: old configs kept for reference, never loaded

## Main parts

- **Plugins:** lazy.nvim, with versions locked in `lazy-lock.json`
- **Language servers:** `lua/plugins/lsp.lua` lists the servers and tools, and Mason installs them
- **Completion:** blink.cmp
- **Formatting:** conform.nvim, on save
- **Picker, explorer and dashboard:** snacks.nvim

## Rules

Read and follow these before making changes:

- @.ai/rules/branching.md
