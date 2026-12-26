-- Minimal incremental selection, replacing the feature removed in the
-- nvim-treesitter `main` rewrite: <C-space> grows the selection node by
-- node, <bs> shrinks it back.
local ts_selection = {} ---@type table<integer, TSNode[]>

local function select_node(node)
  local sr, sc, er, ec = node:range()
  if ec == 0 then
    -- node ends at col 0 of `er`: real content ends on the previous line
    er = er - 1
    ec = math.max(#vim.fn.getline(er + 1), 1)
  end
  if vim.api.nvim_get_mode().mode:match('[vV\22]') then
    vim.cmd('normal! \27') -- leave visual mode, otherwise `v` below toggles it off
  end
  vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
  vim.cmd('normal! v')
  vim.api.nvim_win_set_cursor(0, { er + 1, math.max(ec - 1, 0) })
end

local function init_selection()
  local node = vim.treesitter.get_node()
  if not node then
    return
  end
  ts_selection[vim.api.nvim_get_current_buf()] = { node }
  select_node(node)
end

local function grow_selection()
  local nodes = ts_selection[vim.api.nvim_get_current_buf()]
  if not nodes or #nodes == 0 then
    return init_selection()
  end
  local cur = nodes[#nodes]
  local parent = cur:parent()
  -- skip parents with an identical range
  while parent and vim.deep_equal({ parent:range() }, { cur:range() }) do
    parent = parent:parent()
  end
  if not parent then
    return
  end
  nodes[#nodes + 1] = parent
  select_node(parent)
end

local function shrink_selection()
  local nodes = ts_selection[vim.api.nvim_get_current_buf()]
  if not nodes or #nodes <= 1 then
    return
  end
  nodes[#nodes] = nil
  select_node(nodes[#nodes])
end

local ensure_installed = {
  'bash',
  'html',
  'javascript',
  'json',
  'lua',
  'markdown',
  'markdown_inline',
  'query',
  'regex',
  'vim',
  'yaml',
  'elixir',
  'ruby',
  'heex',
  'eex',
  'css',
  'scss',
  'dockerfile',
  'vimdoc',
  'surface',
  'astro',
}

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    build = ':TSUpdate',
    lazy = false, -- registers the FileType autocmd that starts highlighting
    dependencies = {
      'windwp/nvim-ts-autotag',
      'nvim-treesitter/nvim-treesitter-context',
    },
    config = function()
      require('nvim-treesitter').install(ensure_installed)
      require('nvim-ts-autotag').setup()

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('bass_treesitter', { clear = true }),
        callback = function(ev)
          local lang = vim.treesitter.language.get_lang(ev.match)
          if not lang or not pcall(vim.treesitter.start, ev.buf, lang) then
            return
          end
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })

      vim.keymap.set('n', '<C-space>', init_selection, { desc = 'Init treesitter selection' })
      vim.keymap.set('x', '<C-space>', grow_selection, { desc = 'Increment selection' })
      vim.keymap.set('x', '<bs>', shrink_selection, { desc = 'Shrink selection' })
    end,
  },
}
