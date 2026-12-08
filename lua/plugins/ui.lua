vim.pack.add({
  { src = "https://github.com/nvim-mini/mini.statusline" },
  { src = "https://github.com/nvim-mini/mini.statuscolumn" },
  { src = "https://github.com/folke/which-key.nvim" },
  { src = "https://github.com/MunifTanjim/nui.nvim" },
  { src = "https://github.com/folke/noice.nvim" },
  { src = "https://github.com/rcarriga/nvim-notify" },
  { src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" },
})

local statusline = require("mini.statusline")
local statuscolumn = require("mini.statuscolumn")
local notify = require("notify")

statusline.setup({
  use_icons = true,
  content = {
    active = function()
      local mode = statusline.section_mode({ trunc_width = 120 })
      local git = statusline.section_git({ trunc_width = 75 })
      local diff = statusline.section_diff({ trunc_width = 75 })
      local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
      local filename = statusline.section_filename({ trunc_width = 140 })
      local location = statusline.section_location({ trunc_width = 80 })

      return statusline.combine_groups({
        { hl = "MiniStatuslineModeNormal", strings = { mode } },
        { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
        "%<",
        { hl = "MiniStatuslineFilename", strings = { filename } },
        "%=",
        { hl = "MiniStatuslineFileinfo", strings = { location } },
      })
    end,
  },
})

statuscolumn.setup({
  content = statuscolumn.gen_content.main({
    { format = "=lfs", sep = "│" },
    { ltype = "virt", lnum = "•" },
    { ltype = "wrap", lnum = "↳" },
    { win = "inactive", sep = " " },
  }),
})

require("which-key").setup({
  preset = "modern",
  delay = 350,
  icons = {
    breadcrumb = "»",
    separator = "➜",
    group = "+",
  },
  win = {
    border = "rounded",
    padding = { 1, 2 },
  },
})

notify.setup({
  timeout = 2500,
  stages = "fade_in_slide_out",
  render = "wrapped-compact",
  max_width = 60,
  max_height = 10,
  background_colour = "#0b0f14",
})

vim.notify = notify

require("noice").setup({
  lsp = {
    progress = {
      enabled = true,
    },
    hover = {
      enabled = true,
    },
    signature = {
      enabled = true,
    },
    message = {
      enabled = true,
    },
    documentation = {
      view = "hover",
    },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    inc_rename = true,
    lsp_doc_border = true,
  },
  views = {
    cmdline_popup = {
      position = {
        row = "35%",
        col = "50%",
      },
      size = {
        width = 70,
      },
      border = {
        style = "rounded",
        padding = { 0, 1 },
      },
    },
  },
})

require("ibl").setup({
  indent = {
    char = "│",
    tab_char = "│",
  },
  scope = {
    enabled = true,
    show_start = false,
    show_end = false,
  },
  exclude = {
    filetypes = {
      "help",
      "alpha",
      "dashboard",
      "neo-tree",
      "Trouble",
      "lazy",
      "mason",
      "notify",
    },
  },
})

require("treesitter-context").setup({
  max_lines = 4,
  multiline_threshold = 1,
  trim_scope = "outer",
  mode = "cursor",
})

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.cursorlineopt = "number,screenline"
opt.signcolumn = "yes"
opt.foldcolumn = "1"
opt.laststatus = 3
opt.showmode = false
opt.cmdheight = 0
opt.pumheight = 12
opt.pumblend = 8
opt.winblend = 0
opt.termguicolors = true
opt.splitbelow = true
opt.splitright = true
opt.equalalways = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.linebreak = true
opt.breakindent = true
opt.showtabline = 2
opt.fillchars = {
  eob = " ",
  fold = " ",
  foldopen = "",
  foldclose = "",
  foldsep = " ",
  diff = "╱",
  vert = "│",
}
opt.pumblend = 10
opt.completeopt = { "menu", "menuone", "noselect" }
opt.shortmess:append("I")
opt.mouse = "a"
opt.updatetime = 250
opt.timeoutlen = 400
opt.splitkeep = "screen"
opt.smoothscroll = true

opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false


