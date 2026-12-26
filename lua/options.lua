local opt = vim.opt

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Prepend mise shims to PATH
vim.env.PATH = vim.env.HOME .. '/.local/share/mise/shims:' .. vim.env.PATH

local indent = 2
opt.tabstop = indent
opt.shiftwidth = indent
opt.softtabstop = indent
opt.copyindent = true -- copy the previous indentation on autoindenting
opt.shiftround = true -- When shifting lines, round the indentation to the nearest multiple of "shiftwidth."
opt.expandtab = true

opt.showmode = false -- Dont show mode since we have a statusline
opt.mouse = 'a' -- Enable mouse mode

opt.showmatch = true -- Show pairs
opt.matchtime = 5

opt.formatoptions = 'jcroqlnt' -- tcqj
opt.grepformat = '%f:%l:%c:%m'
opt.grepprg = 'rg --vimgrep'
opt.inccommand = 'nosplit' -- preview incremental substitute
opt.pumblend = 10 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup
opt.spelllang = { 'en_gb' }
opt.spelloptions = 'camel'

opt.laststatus = 3 -- set global status line
-- Default splitting will cause your main splits to jump when opening an edgebar.
-- To prevent this, set `splitkeep` to either `screen` or `topline`.
opt.splitkeep = 'screen'

opt.undofile = true

opt.shortmess:append('aI') -- abbreviate messages, no startup msg
opt.cmdheight = 2

-- You will likely want to reduce updatetime which affects CursorHold
vim.o.updatetime = 250

opt.switchbuf = 'usetab,newtab' -- if buffer is in tab use that tab

opt.synmaxcol = 200 -- Limit syntax highlighting for long lines to improve performance
opt.redrawtime = 2000 -- Time in milliseconds for redrawing the display
opt.maxmempattern = 5000 -- Maximum amount of memory in Kbyte used for pattern matching

opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldlevelstart = 1 -- open most folds by default

opt.number = true
opt.relativenumber = true
opt.signcolumn = 'yes:1'

opt.winminheight = 1 -- 1 height windows
opt.winminwidth = 5

opt.splitright = true -- open vertical splits on the right
opt.splitbelow = true -- open the horizontal split below
opt.wrap = true -- wrap long lines
opt.linebreak = true -- break lines at word end
opt.sidescroll = 5
opt.scrolloff = 8
opt.sidescrolloff = 3

opt.confirm = true -- Confirm instead of failing on unsaved changes
opt.autowrite = true -- Writes on make/shell commands

-- NOTE: 0.10 defaults to OSC52 when unset
--   use "+ to accss system clipboard
opt.clipboard = 'unnamedplus' -- Yanks go on clipboard instead.

opt.visualbell = true -- don't beep

opt.ignorecase = true -- Selective case insensitivity
opt.infercase = true
opt.smartcase = true -- only ignores case when minus words
opt.showfulltag = true -- Show full tags when doing search completion

opt.wildmode = 'longest:full,full'
opt.wildignore:append('.svn,CVS,.git,*.o,*.a,*.class,*.mo,*.la,*.so,*.obj,*.swp,*.jpg,*.png,*.xpm,*.gif')
opt.whichwrap:append('<,>,[,]') -- Wrap on these

opt.guifont = 'JetBrains Mono Variable:h14'

vim.cmd('highlight link GitSignsCurrentLineBlame Comment')
opt.list = true
opt.listchars = 'precedes:<,tab:⭾ ,trail:␠,extends:…,nbsp:⎵,eol:⏎'
