return {

  -- session management
  {
    'echasnovski/mini.sessions',
    version = false,
    lazy = false,
    opts = {
      autoread = true,
      autowrite = true,
    },
  },

  -- suto toggle relative line number
  { 'cpea2506/relative-toggle.nvim', event = 'VeryLazy' },

  -- makes some plugins dot-repeatable like leap
  { 'tpope/vim-repeat', event = 'VeryLazy' },

  'tpope/vim-sleuth', -- Try to detect correct indentation

  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = 'markdown',
    opts = {},
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' },
  },
  { 'amadeus/vim-mjml', ft = { 'mjml' } },
  { 'andrewstuart/vim-kubernetes', ft = { 'yaml' } },
  { 'towolf/vim-helm', ft = { 'yaml' } },

  { 'tpope/vim-ragtag', ft = { 'xml', 'html' } }, -- xml & friends tags helpers

  { 'kevinhwang91/nvim-bqf', ft = 'qf' }, -- Quickfix improvementss

  { 'Vonr/align.nvim' },

  {
    "mason-org/mason-lspconfig.nvim",
    -- must load at startup: it calls vim.lsp.enable() for installed servers,
    -- which has to happen before the first buffer's FileType event
    lazy = false,
    cmd = { 'LspInstall' },
    opts = {
      ensure_installed = { "lua_ls" },
    },
    dependencies = {
      {
        "mason-org/mason.nvim",
        cmd = { 'Mason' },
        opts = {
          ui = {
            border = 'rounded',
            icons = {
              package_installed = '✓',
              package_pending = '➜',
              package_uninstalled = '✗',
            },
          },
        },
      },
      "neovim/nvim-lspconfig",
    },
  }
}
