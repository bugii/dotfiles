vim.pack.add({
  "https://github.com/nvim-neotest/nvim-nio",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  -- only provides the textobjects queries used by mini.ai's treesitter specs
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/nvim-mini/mini.icons",
  "https://github.com/nvim-mini/mini.basics",
  "https://github.com/nvim-mini/mini.bracketed",
  "https://github.com/nvim-mini/mini.surround",
  "https://github.com/nvim-mini/mini.diff",
  "https://github.com/nvim-mini/mini-git",
  "https://github.com/nvim-mini/mini.hipatterns",
  "https://github.com/nvim-mini/mini.files",
  "https://github.com/nvim-mini/mini.bufremove",
  "https://github.com/nvim-mini/mini.ai",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
  "https://github.com/esmuellert/codediff.nvim",
  "https://github.com/nickjvandyke/opencode.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/davidmh/mdx.nvim",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
  "https://github.com/brianhuster/live-preview.nvim",
  "https://github.com/seblyng/roslyn.nvim",
  "https://github.com/tpope/vim-dadbod",
  "https://github.com/kristijanhusak/vim-dadbod-completion",
  "https://github.com/kristijanhusak/vim-dadbod-ui",
  { src = "https://github.com/smart-splits-nvim/smart-splits.nvim", version = vim.version.range("2.*") },
  "https://github.com/folke/snacks.nvim",
  "https://github.com/MagicDuck/grug-far.nvim",
  "https://github.com/marilari88/neotest-vitest",
  "https://github.com/nsidorenco/neotest-vstest",
  "https://github.com/nvim-neotest/neotest",
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/miroshQa/debugmaster.nvim",
  "https://github.com/lucaSartore/nvim-dap-exception-breakpoints",
})

-- Treesitter ---------------------------------------------------------------------------------------
local NvimTreesitter = require("nvim-treesitter")
local languages = {
  "bash",
  "lua",
  "vim",
  "javascript",
  "typescript",
  "jsx",
  "tsx",
  "html",
  "css",
  "json",
  "json5",
  "markdown",
  "markdown_inline",
  "c_sharp",
  "razor",
  "python",
  "regex",
  "sql",
  "yaml",
  "graphql",
  "styled",
}
NvimTreesitter.install(languages):wait(300000) -- wait max. 5 minutes

local filetypes = {
  -- NOTE: no parser exists, but the mdx plugin has captures etc and uses the markdown parser as a default for this filetype
  "mdx",
}
for _, lang in ipairs(languages) do
  for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
    table.insert(filetypes, ft)
  end
end
local ts_start = function(ev)
  vim.treesitter.start(ev.buf)
  vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
  vim.wo[0][0].foldmethod = "expr"
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = filetypes,
  callback = ts_start,
  desc = "Start tree-sitter",
})

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
      vim.cmd("TSUpdate")
    end
  end,
})

-- Mini.ai (a/i textobjects incl. next/last variants, e.g. `cina`, `daLf`)
local ts_spec = require("mini.ai").gen_spec.treesitter
require("mini.ai").setup({
  n_lines = 500,
  -- `al`/`il` are taken by the loop textobject below
  mappings = { around_last = "aL", inside_last = "iL" },
  custom_textobjects = {
    ["="] = ts_spec({ a = "@assignment.outer", i = "@assignment.inner" }),
    a = ts_spec({ a = "@parameter.outer", i = "@parameter.inner" }),
    l = ts_spec({ a = "@loop.outer", i = "@loop.inner" }),
    f = ts_spec({ a = "@call.outer", i = "@call.inner" }),
    m = ts_spec({ a = "@function.outer", i = "@function.inner" }),
    c = ts_spec({ a = "@class.outer", i = "@class.inner" }),
  },
})

-- Lspconfig
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    vim.keymap.set("n", "<C-s>", vim.lsp.buf.signature_help, { buffer = ev.buf, desc = "Signature documentation" })
    vim.keymap.set(
      "n",
      "<leader>wa",
      vim.lsp.buf.add_workspace_folder,
      { buffer = ev.buf, desc = "add workspace folder" }
    )
    vim.keymap.set(
      "n",
      "<leader>wr",
      vim.lsp.buf.remove_workspace_folder,
      { buffer = ev.buf, desc = "remove workspace folder" }
    )
    vim.keymap.set(
      "n",
      "<leader>wl",
      function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end,
      { buffer = ev.buf, desc = "list workspace folders" }
    )
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = ev.buf, desc = "rename" })
    vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "code action" })

    -- Prefer LSP folds over tree-sitter ones when the server provides them
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/foldingRange") then
      for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
        vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
        vim.wo[win][0].foldmethod = "expr"
      end
    end
  end,
})

-- Lualine -------------------------------------------------------------------------------------------
local function debug_mode_active() return require("debugmaster.debug.mode").is_active() end

local function hl_color(name, attr)
  local color = vim.api.nvim_get_hl(0, { name = name, link = false })[attr]
  return color and string.format("#%06x", color)
end

local debug_mode_component = {
  "mode",
  fmt = function(mode) return debug_mode_active() and "DEBUG" or mode end,
  color = function()
    if not debug_mode_active() then return nil end
    return { fg = hl_color("Normal", "bg"), bg = hl_color("DiagnosticError", "fg"), gui = "bold" }
  end,
}

local debug_session_component = {
  function() return "DAP: " .. require("dap").status() end,
  cond = function() return package.loaded["dap"] and require("dap").session() ~= nil end,
  color = function() return { fg = hl_color("DiagnosticError", "fg") } end,
}

vim.api.nvim_create_autocmd("User", {
  pattern = "DebugModeChanged",
  callback = function() require("lualine").refresh() end,
})

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
  },
  sections = {
    lualine_a = { debug_mode_component },
    lualine_b = {
      "branch",
      {
        "diff",
        diff_color = { added = "DiffAdd", modified = "DiffChange", removed = "DiffDelete" },
        source = function()
          local summary = vim.b.minidiff_summary
          return summary and { added = summary.add, modified = summary.change, removed = summary.delete }
        end,
      },
      "diagnostics",
    },
    lualine_c = { { "filename", path = 1 } },
    lualine_x = { debug_session_component, "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})

-- Completion ----------------------------------------------------------------------------------------
require("blink.cmp").setup({
  keymap = {
    preset = "default",
    ["<C-l>"] = { "show", "show_documentation", "hide_documentation" },
    ["<C-k>"] = { "snippet_forward", "fallback" },
    ["<C-j>"] = { "snippet_backward", "fallback" },
  },
  appearance = {
    -- Set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
    -- Adjusts spacing to ensure icons are aligned
    nerd_font_variant = "mono",
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer", "lazydev" },
    per_filetype = {
      sql = { "snippets", "dadbod", "buffer" },
      opencode_ask = { "lsp", "buffer" },
    },
    providers = {
      dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
      lazydev = {
        name = "LazyDev",
        module = "lazydev.integrations.blink",
        score_offset = 100,
      },
    },
  },

  signature = { enabled = true },

  completion = {
    keyword = { range = "full" },
    documentation = { auto_show = true, auto_show_delay_ms = 500 },
  },

  cmdline = {
    keymap = {
      ["<C-l>"] = { "show", "hide" },
      ["<C-y>"] = { "accept" },
    },
    completion = { menu = { auto_show = true } },
  },
})

-- Mini ----------------------------------------------------------------------------------------------
local MiniIcons = require("mini.icons")
MiniIcons.setup()
MiniIcons.mock_nvim_web_devicons()

require("mini.basics").setup()
require("mini.bracketed").setup()
require("mini.surround").setup()
require("mini.diff").setup()
require("mini.git").setup()
require("mini.hipatterns").setup({
  highlighters = {
    -- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
    fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
    hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
    todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
    note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
  },
})

local MiniFiles = require("mini.files")
MiniFiles.setup({ mappings = { close = "<ESC>" } })
vim.keymap.set("n", "-", function() MiniFiles.open(vim.api.nvim_buf_get_name(0)) end, { desc = "Open Files" })

local MiniBufremove = require("mini.bufremove")
MiniBufremove.setup()
vim.keymap.set("n", "<C-x>", function() MiniBufremove.delete() end, { desc = "Delete buffer" })

-- Flash
vim.keymap.set({ "n", "x", "o" }, "<CR>", function()
  if not vim.tbl_contains({ vim.bo.filetype }, "vim") then
    require("flash").jump()
  else
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<CR>", true, false, true), "n", true)
  end
end, { desc = "Flash" })

vim.keymap.set(
  { "n", "x", "o" },
  "<leader><CR>",
  function() require("flash").treesitter() end,
  { desc = "Flash Treesitter" }
)

-- Mason -----------------------------------------------------------------------------------------
require("mason").setup({
  registries = {
    "github:mason-org/mason-registry",
    "github:Crashdummyy/mason-registry",
  },
})

require("mason-lspconfig").setup({
  ensure_installed = {
    "tsc",
    "lua_ls",
    "pyright",
    "ruff",
    "bashls",
    "cssls",
    "emmet_ls",
    "html",
    "jsonls",
    "tailwindcss",
    "rust_analyzer",
    "typos_lsp",
    "yamlls",
    "mdx_analyzer",
    "oxlint",
  },
})

require("mason-tool-installer").setup({
  ensure_installed = {
    "stylua",
    "csharpier",
    -- pin versions from https://github.com/Crashdummyy/roslynLanguageServer if needed
    "roslyn",
    "oxfmt",
  },
})

local function find_project_executable(root, name)
  for _, env_bin in ipairs({ ".pixi/envs/default/bin", ".venv/bin" }) do
    local executable = vim.fs.joinpath(root, env_bin, name)
    if vim.uv.fs_stat(executable) then return executable end
  end
end

vim.lsp.config("pyright", {
  root_markers = {
    { "pyproject.toml", "pyrightconfig.json", "setup.py", "setup.cfg", "requirements.txt", "Pipfile" },
    ".git",
  },
  on_init = function(client)
    local python = find_project_executable(client.root_dir or vim.fn.getcwd(), "python")
    if not python then return end
    client.settings = vim.tbl_deep_extend("force", client.settings or {}, { python = { pythonPath = python } })
    client:notify("workspace/didChangeConfiguration", { settings = client.settings })
  end,
})

vim.lsp.config("ruff", {
  cmd = function(dispatchers, config)
    local ruff = find_project_executable(config.root_dir or vim.fn.getcwd(), "ruff") or "ruff"
    return vim.lsp.rpc.start({ ruff, "server" }, dispatchers)
  end,
})

vim.lsp.config("mdx_analyzer", {
  init_options = {
    typescript = {
      enabled = true,
    },
  },
})

-- Dadbod ---------------------------------------------------------------------------------------------------------

vim.keymap.set("n", "<leader>b", function() vim.cmd("DBUIToggle") end, { desc = "Toggle DBUI" })

-- Conform -----------------------------------------------------------------------------------------------------------
local project_ruff =
  require("conform.util").find_executable({ ".pixi/envs/default/bin/ruff", ".venv/bin/ruff" }, "ruff")

local conform = require("conform")
conform.setup({
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "oxfmt" },
    typescript = { "oxfmt" },
    javascriptreact = { "oxfmt" },
    typescriptreact = { "oxfmt" },
    python = { "ruff_organize_imports", "ruff_format" },
    css = { "oxfmt" },
    html = { "oxfmt" },
    json = { "oxfmt" },
    yaml = { "oxfmt" },
    markdown = { "oxfmt" },
    graphql = { "oxfmt" },
    cs = { "csharpier" },
    rust = { "rustfmt" },
  },
  formatters = {
    csharpier = {
      command = "dotnet",
      args = { "csharpier", "format", "--write-stdout" },
      stdin = true,
      -- in order to respect the locally installed installation (using dotnet tools)
      cwd = require("conform.util").root_file(".config"),
    },
    ruff_format = { command = project_ruff },
    ruff_organize_imports = { command = project_ruff },
  },

  format_after_save = function(bufnr)
    -- Disable with a global or buffer-local variable
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return end
    return { timeout_ms = 500, lsp_format = "fallback" }
  end,
})

vim.keymap.set(
  { "n", "v" },
  "<leader>cf",
  function()
    conform.format({
      lsp_format = "fallback",
      timeout_ms = 1000,
    })
  end,
  { desc = "Format file or range (in visual mode)" }
)

vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    -- FormatDisable! will disable formatting just for this buffer
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, {
  desc = "Disable autoformat-on-save",
  bang = true,
})

vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, {
  desc = "Re-enable autoformat-on-save",
})

-- Splits ---------------------------------------------------------------------------------------
-- smart-splits handles both backends: it auto-detects herdr via HERDR_ENV and falls
-- back to wezterm otherwise, so one set of mappings covers every terminal.
local smartsplits = require("smart-splits")
vim.keymap.set("n", "<C-h>", smartsplits.move_cursor_left, { desc = "Navigate left" })
vim.keymap.set("n", "<C-j>", smartsplits.move_cursor_down, { desc = "Navigate down" })
vim.keymap.set("n", "<C-k>", smartsplits.move_cursor_up, { desc = "Navigate up" })
vim.keymap.set("n", "<C-l>", smartsplits.move_cursor_right, { desc = "Navigate right" })
vim.keymap.set("n", "<S-Left>", smartsplits.resize_left, { desc = "Resize left" })
vim.keymap.set("n", "<S-Down>", smartsplits.resize_down, { desc = "Resize down" })
vim.keymap.set("n", "<S-Up>", smartsplits.resize_up, { desc = "Resize up" })
vim.keymap.set("n", "<S-Right>", smartsplits.resize_right, { desc = "Resize right" })

-- Snacks
require("snacks").setup({
  scratch = {},
  image = {},
  gitbrowse = {},
  picker = {
    win = {
      input = {
        keys = {
          ["<c-o>"] = { "opencode_send", mode = { "n", "i" } },
        },
      },
    },
    actions = {
      opencode_send = function(picker)
        local items = vim.tbl_map(
          function(item)
            return item.file and require("opencode").format({ path = item.file, from = item.pos, to = item.end_pos })
              or item.text
          end,
          picker:selected({ fallback = true })
        )
        require("opencode").prompt(table.concat(items, ", ") .. " ")
      end,
    },
  },
  input = {},
  quickfile = {},
  gh = {},
})

vim.keymap.set("n", "<leader>.", function() Snacks.scratch() end, { desc = "Toggle Scratch Buffer" })
vim.keymap.set(
  "n",
  "<leader>f.",
  function()
    Snacks.picker.scratch({
      win = {
        input = {
          keys = {
            ["<c-x>"] = { "scratch_delete", mode = { "n", "i" } },
            ["<c-n>"] = { "list_down", mode = { "n", "i" } },
          },
        },
      },
    })
  end,
  { desc = "Select Scratch Buffer" }
)

vim.keymap.set(
  "n",
  "<leader>fg",
  function()
    Snacks.picker.grep({
      hidden = true,
      exclude = { "node_modules" },
    })
  end,
  { desc = "Find Grep" }
)

vim.keymap.set(
  "n",
  "<leader>ff",
  function() Snacks.picker.files({ hidden = true, ignored = true, exclude = { "node_modules", ".local" } }) end,
  { desc = "Files" }
)

vim.keymap.set("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
vim.keymap.set("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Recent" })
vim.keymap.set("n", "<leader>fq", function() Snacks.picker.qflist() end, { desc = "Quickfix List" })
vim.keymap.set("n", "<leader>fR", function() Snacks.picker.resume() end, { desc = "Resume" })
vim.keymap.set("n", "<leader>gb", function() Snacks.picker.git_branches() end, { desc = "Git Branches" })
vim.keymap.set("n", "<leader>gl", function() Snacks.picker.git_log() end, { desc = "Git Log" })
vim.keymap.set("n", "<leader>gf", function() Snacks.picker.git_log_file() end, { desc = "Git Log File" })
vim.keymap.set(
  { "n", "x" },
  "<leader>fw",
  function() Snacks.picker.grep_word({ hidden = true }) end,
  { desc = "Find Word" }
)
vim.keymap.set("n", "<leader>fib", function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
vim.keymap.set("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "Help Pages" })
vim.keymap.set("n", "<leader>fk", function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
vim.keymap.set("n", "<leader>fc", function() Snacks.picker.colorschemes() end, { desc = "Colorschemes" })
vim.keymap.set("n", "<leader>fm", function() Snacks.picker.marks() end, { desc = "Marks" })
vim.keymap.set("n", "<leader>fd", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>fn", function() Snacks.picker.notifications() end, { desc = "Notifications" })
vim.keymap.set("n", "gd", function() Snacks.picker.lsp_definitions() end, { desc = "Goto Definition" })
vim.keymap.set("n", "gD", function() Snacks.picker.lsp_declarations() end, { desc = "Goto Declaration" })
vim.keymap.set("n", "gr", function() Snacks.picker.lsp_references() end, { nowait = true, desc = "References" })
vim.keymap.set("n", "gi", function() Snacks.picker.lsp_implementations() end, { desc = "Goto Implementation" })
vim.keymap.set("n", "gt", function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto [T]ype Definition" })
vim.keymap.set("n", "<leader>fs", function() Snacks.picker.lsp_symbols() end, { desc = "[F]ind [S]ymbols" })
vim.keymap.set("n", "<leader>fH", function() Snacks.picker.highlights() end, { desc = "[F]ind [H]ighlights" })

vim.keymap.set("n", "<leader>gx", function() Snacks.gitbrowse.open() end, { desc = "Open gitbrowse for current file" })

vim.keymap.set("n", "<leader>gi", function() Snacks.picker.gh_issue() end, { desc = "GitHub Issues (open)" })
vim.keymap.set(
  "n",
  "<leader>gI",
  function() Snacks.picker.gh_issue({ state = "all" }) end,
  { desc = "GitHub Issues (all)" }
)
vim.keymap.set("n", "<leader>gp", function() Snacks.picker.gh_pr() end, { desc = "GitHub Pull Requests (open)" })
vim.keymap.set(
  "n",
  "<leader>gP",
  function() Snacks.picker.gh_pr({ state = "all" }) end,
  { desc = "GitHub Pull Requests (all)" }
)

-- Live preview ---------------------------------------------------------------------
vim.keymap.set("n", "<leader>p", function()
  if require("livepreview").is_running() then
    vim.cmd("LivePreview close")
  else
    vim.cmd("LivePreview start")
  end
end, { desc = "Toggle live preview (browser)" })

-- CodeDiff ------------------------------------------------------------------------
vim.keymap.set("n", "<leader>gd", "<cmd>CodeDiff<CR>", { desc = "CodeDiff (working tree)" })
vim.keymap.set("n", "<leader>gh", "<cmd>CodeDiff history %<CR>", { desc = "CodeDiff file history" })
vim.keymap.set("x", "<leader>gh", ":CodeDiff history<CR>", { desc = "CodeDiff selection history" })

-- OpenCode ------------------------------------------------------------------------
local opencode_cmd = "opencode"
local opencode_terminal_opts = {
  win = {
    position = "right",
    enter = false,
    keys = {
      nav_left = { "<C-h>", function() smartsplits.move_cursor_left() end, mode = "t", desc = "Navigate left" },
      nav_down = { "<C-j>", function() smartsplits.move_cursor_down() end, mode = "t", desc = "Navigate down" },
      nav_up = { "<C-k>", function() smartsplits.move_cursor_up() end, mode = "t", desc = "Navigate up" },
      nav_right = { "<C-l>", function() smartsplits.move_cursor_right() end, mode = "t", desc = "Navigate right" },
    },
  },
}

vim.g.opencode_opts = {
  server = {
    start = function() require("snacks.terminal").open(opencode_cmd, opencode_terminal_opts) end,
  },
}

vim.keymap.set(
  { "n", "x" },
  "<leader>oa",
  function() require("opencode").ask("@this: ") end,
  { desc = "OpenCode: ask" }
)
vim.keymap.set({ "n", "x" }, "<leader>os", function() require("opencode").select() end, { desc = "OpenCode: select" })
vim.keymap.set(
  "n",
  "<leader>ot",
  function() require("snacks.terminal").toggle(opencode_cmd, opencode_terminal_opts) end,
  { desc = "OpenCode: toggle terminal" }
)
vim.keymap.set(
  { "n", "x" },
  "<leader>og",
  function() return require("opencode").operator("@this") end,
  { expr = true, desc = "OpenCode: send range" }
)
vim.keymap.set(
  "n",
  "<leader>ogg",
  function() return require("opencode").operator("@this") .. "_" end,
  { expr = true, desc = "OpenCode: send line" }
)

-- Grug-far ------------------------------------------------------------------------
vim.keymap.set("n", "<leader>sr", ":GrugFar <CR>", { desc = "Search and Replace" })

-- Neotest -------------------------------------------------------------------------
local neotest = require("neotest")

-- neotest parses in a `-u NONE` child nvim that lacks nvim-treesitter's filetype -> parser mappings
local neotest_subprocess = require("neotest.lib.subprocess")
local neotest_subprocess_init = neotest_subprocess.init
neotest_subprocess.init = function()
  neotest_subprocess_init()
  if neotest_subprocess.enabled() then
    neotest_subprocess.request(
      "nvim_exec_lua",
      "vim.treesitter.language.register('tsx', 'typescriptreact') "
        .. "vim.treesitter.language.register('javascript', 'javascriptreact')",
      {}
    )
  end
end

neotest.setup({
  adapters = {
    require("neotest-vitest"),
    require("neotest-vstest"),
  },
})

vim.keymap.set("n", "<leader>tt", function() neotest.run.run(vim.fn.expand("%")) end, { desc = "Run File" })
vim.keymap.set("n", "<leader>tr", function() neotest.run.run() end, { desc = "Run Nearest" })
vim.keymap.set("n", "<leader>ts", function() neotest.summary.toggle() end, { desc = "Toggle Summary" })
vim.keymap.set(
  "n",
  "<leader>to",
  function() neotest.output.open({ enter = true, auto_close = true }) end,
  { desc = "Show Output" }
)
vim.keymap.set("n", "<leader>tO", function() neotest.output_panel.toggle() end, { desc = "Toggle Output Panel" })
vim.keymap.set("n", "<leader>tS", function() neotest.run.stop() end, { desc = "Stop" })

vim.keymap.set(
  "n",
  "<leader>td",
  function() neotest.run.run({ strategy = "dap", suite = false }) end,
  { desc = "Debug Nearest" }
)

-- DAP --------------------------------------------------------------------------------

local dm = require("debugmaster")
-- no other <leader>d* keymaps allowed, they would delay this one
vim.keymap.set({ "n", "v" }, "<leader>d", dm.mode.toggle, { nowait = true, desc = "Debug mode" })
vim.keymap.set("t", "<C-\\>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

local dap = require("dap")

-- launch.json is JSONC (trailing commas, comments), which vim.json.decode can't parse
require("dap.ext.vscode").json_decode = function(str, opts)
  return vim.json.decode(require("plenary.json").json_strip_comments(str), opts)
end

-- Configure your debug adapters here
-- https://github.com/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation
dap.adapters["pwa-node"] = {
  type = "server",
  host = "localhost",
  port = "${port}",
  executable = {
    command = "js-debug-adapter",
    args = {
      "${port}",
    },
  },
}

for _, language in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact" }) do
  dap.configurations[language] = {
    {
      type = "pwa-node",
      request = "launch",
      name = "Launch file",
      program = "${file}",
      cwd = "${workspaceFolder}",
      skipFiles = { "<node_internals>/**", "**/node_modules/**" },
    },
    {
      type = "pwa-node",
      request = "attach",
      name = "Attach",
      processId = require("dap.utils").pick_process,
      cwd = "${workspaceFolder}",
      skipFiles = { "<node_internals>/**", "**/node_modules/**" },
    },
  }
end

dap.adapters.netcoredbg = {
  type = "executable",
  -- NOTE: on apple silicon you have to build it yourself, thus the path to the binary. Check their github for build instructions
  command = "/usr/local/netcoredbg",
  args = { "--interpreter=vscode" },
}

-- returns the build output binary and its project dir from a process command line, allowing spaces in the path
local function parse_dotnet_build_output(cmd)
  local segment = cmd:find("/bin/[%w_]*/?Debug/") or cmd:find("/bin/[%w_]*/?Release/")
  if not segment then return nil end
  -- the path starts at the last " /" before the build segment (or at the start for apphost executables)
  local start = 1
  for pos in cmd:sub(1, segment - 1):gmatch("() /") do
    start = pos + 1
  end
  local project_dir = cmd:sub(start, segment - 1)
  return project_dir .. cmd:match("^%S*", segment), project_dir
end

local function pick_dotnet_process()
  local cwd = vim.fn.getcwd()
  local candidates = {}

  for _, proc in ipairs(require("dap.utils").get_processes()) do
    local cmd = proc.name
    local binary, project_dir = parse_dotnet_build_output(cmd)
    if binary and not cmd:find("/dotnet/sdk/", 1, true) then
      table.insert(candidates, {
        pid = proc.pid,
        app = vim.fs.basename(binary):gsub("%.dll$", ""),
        build = binary:match("/(%a+/net[%w%.]+)/") or "",
        local_project = vim.startswith(binary, cwd .. "/"),
        project_dir = project_dir,
      })
    end
  end

  if #candidates == 0 then
    vim.notify("No running .NET app found, showing all processes", vim.log.levels.WARN)
    return require("dap.utils").pick_process()
  end
  if #candidates == 1 then return candidates[1].pid end

  table.sort(candidates, function(a, b)
    if a.local_project ~= b.local_project then return a.local_project end
    return a.app < b.app
  end)

  local label = function(c)
    local location = c.local_project and "" or "  " .. vim.fn.fnamemodify(c.project_dir, ":~")
    return string.format("%-7d %-35s %-18s%s", c.pid, c.app, c.build, location)
  end
  local co, is_main = coroutine.running()
  local pick = (co and not is_main) and require("dap.ui").pick_one or require("dap.ui").pick_one_sync
  local choice = pick(candidates, "Attach to .NET process: ", label)
  return choice and choice.pid or dap.ABORT
end

dap.configurations.cs = dap.configurations.cs or {}

table.insert(dap.configurations.cs, {
  type = "netcoredbg",
  name = "Attach",
  request = "attach",
  processId = pick_dotnet_process,
})

local set_exception_breakpoints = require("nvim-dap-exception-breakpoints")
require("debugmaster").keys.add({ key = "de", action = set_exception_breakpoints })
