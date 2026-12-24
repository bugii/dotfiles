# My dotfiles :)

## Setup/Usage

To use those dotfiles on a new machine install GNU Stow first. On mac this can be done via brew:

```bash
brew install stow
```

After that, clone this repo into the home dir

Last but not least, run

```bash
stow .
```

to symlink the dotfiles to the parent directory (which is home).
Keep in mind that the structure of this repository has to match the structure the dotfiles are required to have in the home directory.

## Requirements

For all the tools to work properly you may need to install the following:

1. Terminal: ghostty (multiplexed with herdr)
2. Shell: zsh
3. Neovim
4. Utilities: Fzf, zoxide, git, ripgrep (for file picker)
5. Package managers: npm (i would recommend installing nvm), dotnet (via dotnet-sdk)

## Keymaps

Only keymaps set in this repo are listed, not the defaults of the tools and plugins.

- [Neovim](#neovim)
- [herdr](#herdr)
- [AeroSpace (macOS)](#aerospace-macos)
- [zsh](#zsh)
- [tmux](#tmux)
- [Hyprland (Linux)](#hyprland-linux)

### Neovim

Defined in `.config/nvim/lua/keymaps.lua` and `.config/nvim/lua/plugins.lua`. Leader is `Space`.

Modes: `n` normal, `i` insert, `v` visual and select, `x` visual, `o` operator-pending, `t` terminal, `c` command line.

#### General

| Key          | Mode  | Action                                  |
| ------------ | ----- | --------------------------------------- |
| `[t` / `]t`  | n     | Previous / next tab                     |
| `<leader>h`  | n     | Remove highlight after search           |
| `<leader>e`  | n     | Open diagnostic float                   |
| `<leader>cp` | n     | Copy absolute file path                 |
| `<leader>cf` | n, v  | Format file or range                    |
| `<leader>sr` | n     | Search and replace (grug-far)           |
| `<leader>p`  | n     | Toggle live preview in browser          |
| `<leader>b`  | n     | Toggle database UI                      |
| `<leader>.`  | n     | Toggle scratch buffer                   |
| `-`          | n     | Open file explorer at current file      |
| `<Esc>`      | n     | Close file explorer (in the explorer)   |
| `<C-x>`      | n     | Delete buffer                           |
| `<C-\>`      | t     | Exit terminal mode                      |

#### Movement and splits

| Key                | Mode    | Action                                     |
| ------------------ | ------- | ------------------------------------------ |
| `<CR>`             | n, x, o | Flash jump (not in `vim` filetype buffers) |
| `<leader><CR>`     | n, x, o | Flash treesitter selection                 |
| `<C-h/j/k/l>`      | n       | Move to split left / down / up / right     |
| `<S-Arrow>`        | n       | Resize split in the arrow direction        |

#### Text objects

Used after `a` (around) or `i` (inside), e.g. `daf`.

| Key         | Action                                   |
| ----------- | ---------------------------------------- |
| `=`         | Assignment                               |
| `a`         | Parameter                                |
| `l`         | Loop                                     |
| `f`         | Function call                            |
| `m`         | Function definition                      |
| `c`         | Class                                    |
| `aL` / `iL` | Around / inside the last (previous) text object, e.g. `daLf` |

#### LSP

| Key          | Mode | Action                  |
| ------------ | ---- | ----------------------- |
| `gd`         | n    | Go to definition        |
| `gD`         | n    | Go to declaration       |
| `gr`         | n    | References              |
| `gi`         | n    | Go to implementation    |
| `gt`         | n    | Go to type definition   |
| `<C-s>`      | n    | Signature documentation |
| `<leader>rn` | n    | Rename                  |
| `<leader>ca` | n, v | Code action             |
| `<leader>wa` | n    | Add workspace folder    |
| `<leader>wr` | n    | Remove workspace folder |
| `<leader>wl` | n    | List workspace folders  |

#### Completion

| Key     | Mode | Action                                           |
| ------- | ---- | ------------------------------------------------ |
| `<C-l>` | i    | Show completion, then show or hide documentation |
| `<C-k>` | i    | Next snippet position                            |
| `<C-j>` | i    | Previous snippet position                        |
| `<C-l>` | c    | Show or hide completion                          |
| `<C-y>` | c    | Accept completion                                |

#### Find

| Key           | Mode | Action                         |
| ------------- | ---- | ------------------------------ |
| `<leader>ff`  | n    | Files                          |
| `<leader>fg`  | n    | Grep                           |
| `<leader>fw`  | n, x | Word under cursor or selection |
| `<leader>fib` | n    | Lines in buffer                |
| `<leader>fb`  | n    | Buffers                        |
| `<leader>fr`  | n    | Recent files                   |
| `<leader>fR`  | n    | Resume last picker             |
| `<leader>fq`  | n    | Quickfix list                  |
| `<leader>fs`  | n    | LSP symbols                    |
| `<leader>fd`  | n    | Diagnostics                    |
| `<leader>fm`  | n    | Marks                          |
| `<leader>fn`  | n    | Notifications                  |
| `<leader>fh`  | n    | Help pages                     |
| `<leader>fk`  | n    | Keymaps                        |
| `<leader>fc`  | n    | Colorschemes                   |
| `<leader>fH`  | n    | Highlights                     |
| `<leader>f.`  | n    | Scratch buffers                |

Inside a picker:

| Key     | Mode | Action                                       |
| ------- | ---- | -------------------------------------------- |
| `<C-o>` | n, i | Send selection to OpenCode                   |
| `<C-x>` | n, i | Delete scratch buffer (scratch buffers only) |
| `<C-n>` | n, i | Next item (scratch buffers only)             |

#### Git and GitHub

| Key          | Mode | Action                                 |
| ------------ | ---- | -------------------------------------- |
| `<leader>gb` | n    | Branches                               |
| `<leader>gl` | n    | Log                                    |
| `<leader>gf` | n    | Log of current file                    |
| `<leader>gd` | n    | Diff of working tree                   |
| `<leader>gh` | n, x | Diff history of file or selection      |
| `<leader>gx` | n    | Open current file in browser           |
| `<leader>gi` | n    | Open GitHub issues                     |
| `<leader>gI` | n    | All GitHub issues                      |
| `<leader>gp` | n    | Open GitHub pull requests              |
| `<leader>gP` | n    | All GitHub pull requests               |

#### OpenCode

| Key           | Mode | Action                     |
| ------------- | ---- | -------------------------- |
| `<leader>oa`  | n, x | Ask about cursor/selection |
| `<leader>os`  | n, x | Select action              |
| `<leader>ot`  | n    | Toggle terminal            |
| `<leader>og`  | n, x | Send range (operator)      |
| `<leader>ogg` | n    | Send line                  |

Inside the OpenCode terminal:

| Key           | Mode | Action                                 |
| ------------- | ---- | -------------------------------------- |
| `<C-h/j/k/l>` | t    | Move to split left / down / up / right |

#### Tests

| Key          | Mode | Action              |
| ------------ | ---- | ------------------- |
| `<leader>tt` | n    | Run file            |
| `<leader>tr` | n    | Run nearest         |
| `<leader>td` | n    | Debug nearest       |
| `<leader>ts` | n    | Toggle summary      |
| `<leader>to` | n    | Show output         |
| `<leader>tO` | n    | Toggle output panel |
| `<leader>tS` | n    | Stop                |

#### Debugging

| Key         | Mode | Action                                 |
| ----------- | ---- | -------------------------------------- |
| `<leader>d` | n, v | Toggle debug mode                      |
| `de`        | n    | Set exception breakpoints (debug mode) |

Don't add other `<leader>d*` keymaps, they would delay `<leader>d`.

### herdr

Defined in `.config/herdr/config.toml`. Prefix is `ctrl+a`, press it twice to send a literal `ctrl+a`.

| Key                                         | Action                                              |
| ------------------------------------------- | --------------------------------------------------- |
| `ctrl+h/j/k/l`                              | Move to pane or Neovim split left / down / up / right |
| `prefix` `shift+h/j/k/l`                    | Swap pane left / down / up / right                  |
| `prefix` `a`                                | Previously focused pane                             |
| `prefix` `v`, `prefix` `\|`, `prefix` `\`   | Split side by side                                  |
| `prefix` `-`                                | Split stacked                                       |
| `prefix` `[`                                | Copy mode                                           |
| `prefix` `shift+o`                          | Open worktree                                       |
| `prefix` `f`, `ctrl+alt+f`                  | Fuzzy jump to tabs, agents and workspaces           |
| `prefix` `g`                                | lazygit popup                                       |
| `up`, `ctrl+p`                              | Previous workspace (navigate mode, `prefix` `w`)    |
| `down`, `ctrl+n`                            | Next workspace (navigate mode, `prefix` `w`)        |

### AeroSpace (macOS)

Defined in `.config/aerospace/aerospace.toml`.

| Key                       | Action                                    |
| ------------------------- | ----------------------------------------- |
| `alt+h/j/k/l`             | Focus window left / down / up / right     |
| `alt+shift+h/j/k/l`       | Move window left / down / up / right      |
| `ctrl+alt+shift+h/j/k/l`  | Focus monitor left / down / up / right    |
| `alt+shift+-`             | Shrink window                             |
| `alt+shift+=`             | Grow window                               |
| `ctrl+alt+shift+f`        | Fullscreen                                |
| `alt+/`                   | Tiles layout, toggle orientation          |
| `alt+,`                   | Accordion layout, toggle orientation      |
| `alt+<workspace>`         | Go to workspace                           |
| `alt+shift+<workspace>`   | Move window to workspace                  |
| `alt+tab`                 | Previous workspace                        |
| `alt+shift+tab`           | Move workspace to next monitor            |
| `alt+shift+;`             | Enter service mode                        |

Workspaces:

| Key | Workspace |
| --- | --------- |
| `c` | Code      |
| `b` | Browser   |
| `f` | Figma     |
| `t` | Teams     |
| `p` | Private   |
| `m` | Mail      |
| `n` | Notes     |
| `y` | YouTube   |
| `r` | Rider     |
| `d` | Database  |

Service mode (each key returns to the main mode):

| Key                 | Action                                           |
| ------------------- | ------------------------------------------------ |
| `esc`               | Reload config                                    |
| `r`                 | Reset layout                                     |
| `f`                 | Toggle floating / tiling                         |
| `backspace`         | Close all windows but the current one            |
| `alt+shift+h/j/k/l` | Join with window to the left / down / up / right |

### zsh

Defined in `.zshrc`.

| Key      | Action                 |
| -------- | ---------------------- |
| `ctrl+y` | Accept autosuggestion  |
| `ctrl+p` | Previous history entry |
| `ctrl+n` | Next history entry     |

### tmux

Defined in `.tmux.conf`. Prefix is `ctrl+a`, press it twice to send a literal `ctrl+a`.

| Key                | Action                                     |
| ------------------ | ------------------------------------------ |
| `prefix` `\|`      | Split side by side                         |
| `prefix` `-`       | Split stacked                              |
| `prefix` `h/j/k/l` | Resize pane left / down / up / right       |
| `prefix` `m`       | Toggle pane zoom                           |
| `prefix` `x`       | Kill pane without confirmation             |
| `prefix` `r`       | Reload config                              |
| `ctrl+f`           | Pick a mingle entry and connect (no prefix) |

### Hyprland (Linux)

Defined in `.config/hypr/hyprland.conf`.

| Key                          | Action                               |
| ---------------------------- | ------------------------------------ |
| `super+t`                    | Terminal (kitty)                     |
| `super+b`                    | Browser (Chrome)                     |
| `super+f`                    | File manager (thunar)                |
| `super+p`                    | App launcher (rofi)                  |
| `super+v`                    | Clipboard history                    |
| `super+q`                    | Close window                         |
| `super+m`                    | Toggle floating                      |
| `super+left ctrl+l`          | Lock screen                          |
| `super+left ctrl+e`          | Exit Hyprland                        |
| `super+h/j/k/l`              | Focus window left / down / up / right |
| `super+1` … `super+0`        | Go to workspace 1 … 10               |
| `super+shift+1` … `super+shift+0` | Move window to workspace 1 … 10 |
| `super+s`                    | Toggle scratchpad workspace          |
| `super+shift+s`              | Move window to scratchpad workspace  |
| `super+scroll down / up`     | Next / previous workspace            |
| `super+left mouse drag`      | Move window                          |
| `super+right mouse drag`     | Resize window                        |
