# Agent Guidelines for Dotfiles Repository

## Build/Lint/Test Commands
- **Format Lua**: `stylua --config-path stylua.toml .config/nvim/lua/`
- **Lint Lua**: `luacheck .config/nvim/lua/ --config .luarc.json`
- **Lint JS/TS**: `eslint_d --format json --stdin` (via nvim-lint plugin)
- **No build/test commands** - this is a configuration repository

## Keymap Documentation
All custom keymaps are documented in the "Keymaps" section of `README.md`. The config files are the source of truth.
- **Keep in sync**: When adding, changing, or removing a keymap, update `README.md` in the same change
- **Sources**: `.config/nvim/lua/{keymaps,plugins}.lua`, `.config/herdr/config.toml`, `.config/aerospace/aerospace.toml`, `.zshrc`, `.tmux.conf`, `.config/hypr/hyprland.conf`
- **Scope**: Document only keymaps set in this repo, not tool or plugin defaults
- **Format**: Add a table row under the matching tool and group; include the mode for Neovim keymaps
- **New tools**: Add a section to `README.md` and the config file to the sources above
- **Conflicts**: Check `README.md` before picking a key; AeroSpace and herdr capture keys before Neovim sees them
- **Neovim**: Always set `desc`, and keep the README description consistent with it

## Code Style Guidelines
- **Language**: Lua (Neovim config), Shell scripts, TOML/JSON configs
- **Formatting**: 2-space indentation, 120 column width, spaces not tabs
- **Naming**: snake_case for Lua variables/functions, kebab-case for config files
- **Imports**: Use `require()` for Lua modules, relative paths preferred
- **Types**: No static typing, rely on Lua LSP diagnostics
- **Error Handling**: Use `assert()` for critical errors, `pcall()` for optional operations
- **Comments**: Minimal comments, descriptive variable names preferred
- **Structure**: Neovim plugins are managed with `vim.pack`; add them to `vim.pack.add()` at the top of `.config/nvim/lua/plugins.lua` and configure them below in the same file