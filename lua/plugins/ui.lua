return {

  {
    'echasnovski/mini.icons',
    lazy = true,
    opts = {},
    init = function()
      package.preload['nvim-web-devicons'] = function()
        require('mini.icons').mock_nvim_web_devicons()
        return package.loaded['nvim-web-devicons']
      end
    end,
  },

  -- Add colors to modes
  {
    'mvllow/modes.nvim',
    lazy = false,
    opts = {
      colors = {
        -- insert = "#718e3f",
        -- visual = "#ffffff"
      },
      line_opacity = 0.30,
    },
  },

  -- Colorschemes (only rose-pine loads at startup)
  {
    'rose-pine/neovim',
    lazy = false,
    priority = 1000,
    name = 'rose-pine',
    config = function()
      require('rose-pine').setup({
        styles = { transparency = true },
        variant = 'moon',
      })
    end,
  },
  { 'fenetikm/falcon' },
  { 'folke/tokyonight.nvim', opts = { transparent = true } },
  { 'wtfox/jellybeans.nvim', opts = { transparent = true } },

  -- bufferline / tabline
  {
    'akinsho/bufferline.nvim',
    event = 'VeryLazy',
    init = function()
      vim.keymap.set('n', '<s-h>', '<cmd>BufferLineCyclePrev<cr>', { desc = 'Prev Buffer' })
      vim.keymap.set('n', '<s-l>', '<cmd>BufferLineCycleNext<cr>', { desc = 'Next Buffer' })
    end,
    opts = {
      options = {
        indicator = {
          icon = '▎', -- this should be omitted if indicator style is not 'icon'
          style = 'underline', -- 'icon' | 'underline' | 'none',
        },
        show_buffer_icons = false,
        show_buffer_close_icon = false,
        show_close_icon = false,
        separator_style = { '¦', '¦' }, -- "slant" | "slope" | "thick" | "thin" | { 'any', 'any' },
        diagnostics = 'nvim_lsp',
        always_show_bufferline = false,
        hover = {
          enabled = true,
          delay = 200,
          reveal = { 'close' },
        },
      },
    },
  },

  -- statusline
  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    opts = function()
      return {
        options = {
          theme = 'auto',
          globalstatus = true,
          component_separators = '',
          section_separators = '',
          disabled_filetypes = { statusline = { 'dashboard', 'alpha' } },
        },
        sections = {
          lualine_a = {
            {
              'mode',
              fmt = function(str)
                return str:sub(1, 1)
              end,
            },
          },
          lualine_b = { 'branch' },
          lualine_c = {
            { 'filetype', icon_only = true, separator = '', padding = { left = 1, right = 0 } },
            { 'filename', path = 1, symbols = { modified = '  ', readonly = '', unnamed = '' } },
          },
          lualine_x = {
            { require('lazy.status').updates, cond = require('lazy.status').has_updates },
            { 'diff' },
          },
          lualine_y = {
            { 'diagnostics' },
          },
          lualine_z = {
            { 'progress', separator = ' ', padding = { left = 1, right = 0 } },
            { 'location', padding = { left = 0, right = 1 } },
          },
        },
        extensions = { 'quickfix', 'trouble', 'mason', 'man', 'lazy' },
      }
    end,
  },
}
