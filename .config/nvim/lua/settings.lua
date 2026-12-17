vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.netrw_banner = 0
vim.g.netrw_browse_split = 0

vim.g.have_nerd_font = false
vim.opt.termguicolors = true
vim.opt.guicursor = ""

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"

vim.opt.wrap = false

vim.opt.scrolloff = 8
vim.opt.cursorline = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.breakindent = true
vim.opt.smartindent = true

vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.inccommand = "split"

vim.opt.updatetime = 250 -- default 4000
vim.opt.timeoutlen = 500 -- default 1000

vim.opt.undofile = true

vim.opt.confirm = true

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

vim.filetype.add({
  pattern = {
    ["compose%..*ya?ml"] = "yaml.docker-compose",
    ["docker%-compose%..*ya?ml"] = "yaml.docker-compose",
  },
  extension = {
    tf = "terraform",
  },
})

local grp = vim.api.nvim_create_augroup("highlight-text-post", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = grp,
  callback = function()
    vim.hl.hl_op({ higroup = "Search" })
  end,
})

vim.api.nvim_create_autocmd("TextPutPost", {
  group = grp,
  callback = function()
    vim.hl.hl_op({ higroup = "DiffAdd" })
  end,
})
