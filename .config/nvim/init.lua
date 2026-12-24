vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.clipboard = "unnamedplus"

-- Options already set by mini.basics (see plugins.lua) are not repeated here

-- UI =========================================================================
vim.opt.list = true -- Show helpful text indicators
vim.opt.listchars = { extends = "…", nbsp = "␣", precedes = "…", tab = "→ " }
vim.opt.pumheight = 10 -- Make popup menu smaller
vim.opt.winborder = "single" -- Use border in floating windows
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.scrolloffpad = 1 -- Keep cursor centered at end of file too
vim.opt.inccommand = "split"
vim.opt.wrap = true -- mini.basics turns this off

-- Editing ====================================================================
vim.opt.expandtab = true -- Convert tabs to spaces
vim.opt.shiftwidth = 2 -- Use this number of spaces for indentation
vim.opt.spelloptions = "camel" -- Treat camelCase word parts as separate words
vim.opt.tabstop = 2 -- Show tab as this number of spaces
vim.opt.cursorlineopt = "screenline,number" -- Show cursor line per screen line

-- Folding ====================================================================
-- Folds (see `:h fold-commands`, `:h zM`, `:h zR`, `:h zA`, `:h zj`)
vim.opt.foldlevel = 10 -- Fold nothing by default; set to 0 or 1 to fold
vim.opt.foldmethod = "indent" -- Fallback; tree-sitter buffers use foldexpr (see plugins.lua)
vim.opt.foldnestmax = 10 -- Limit number of fold levels
vim.opt.foldtext = "" -- Show text under fold with its highlighting

--- testing ui2
vim.opt.messagesopt = "hit-enter,history:500,progress:c,maxheight:50,timeout:4000,pager:<CR>"
require("vim._core.ui2").enable({
  enable = true, -- Whether to enable or disable the UI.
  msg = { -- Options related to the message module.
    ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
    ---or table mapping |ui-messages| kinds, triggers and IDs to a target.
    targets = { default = "cmd", progress = "msg" },
    dialog = { -- Options related to dialog window.
      height = 0.5, -- Maximum height.
    },
    msg = { -- Options related to msg window.
      height = 0.5, -- Maximum height.
    },
    pager = { -- Options related to message window.
      height = 1, -- Maximum height.
    },
  },
})

require("theme")
require("lsp")
require("plugins")
require("diagnostics")
require("keymaps")
