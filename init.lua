vim.treesitter.start = function() end
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone", 
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)
local plugins = {
  {"catppuccin/nvim", name="catppuccin", priority = 1000},
  {
    "goolord/alpha-nvim", 
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
        "███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
        "████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
        "██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
        "██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        "██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
        "╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
      }
      dashboard.section.buttons.val = {
        dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
        dashboard.button("f", "󰈞  Find file", ":Telescope find_files <CR>"),
        dashboard.button("r", "󰄉  Recent files", ":Telescope oldfiles <CR>"),
        dashboard.button("q", "  Quit", ":qa <CR>"),
      }

      dashboard.section.footer.val = "⚡ Govind's Neovim"

      alpha.setup(dashboard.opts)
    end,

  },
  {
    "numToStr/Comment.nvim",
    config = true,
  },
  {
    "tpope/vim-fugitive",
  },
  {
    "NeogitOrg/neogit",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = true,
  },
  {
    'nvim-telescope/telescope.nvim', tag = 'v0.2.0',
     dependencies = { 'nvim-lua/plenary.nvim' }
    }, 
  {
    "nvim-neo-tree/neo-tree.nvim", 
    branch = "v3.x", 
    dependencies = {
      "nvim-lua/plenary.nvim", 
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
      -- "3rd/image.nvim", 
    }
  }
 }
local opts = {}

require("lazy").setup(plugins, opts)
local builtin = require("telescope.builtin")

require("catppuccin").setup()
vim.cmd.colorscheme "catppuccin"
vim.keymap.set('n', '<C-p>', builtin.find_files, {})
vim.keymap.set('n', '<C-n>', ':Neotree filesystem toggle left<CR>', {silent= true})
vim.keymap.set("n", "<C-_>", "gcc", { remap = true })
vim.keymap.set("v", "<C-_>", "gc", { remap = true })
