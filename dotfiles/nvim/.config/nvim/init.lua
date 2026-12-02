-- Bootstraps lazy.nvim plugin manager if not already installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Core settings
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.scrolloff = 5
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"

-- Load plugins
require("lazy").setup({
  spec = {
    -- Treesitter for syntax highlighting
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      config = function()
        require("nvim-treesitter.configs").setup({
          ensure_installed = { "c", "lua", "python", "rust", "toml", "yaml", "json" },
          highlight = { enable = true },
          indent = { enable = true },
          auto_install = false,
        })
      end,
    },

    -- LSP configuration (built into nvim-lspconfig)
    {
      "neovim/nvim-lspconfig",
      config = function()
        local lspconfig = require("lspconfig")
        -- Use mason for language server management
        local mason_lspconfig = require("mason-lspconfig")
        mason_lspconfig.setup({
          ensure_installed = { "lua_ls", "pyright" },
        })
        mason_lspconfig.setup_handlers({
          function(server)
            lspconfig[server].setup({})
          end,
        })
      end,
    },

    -- Mason package manager for LSPs, formatters, linters
    { "williamboman/mason.nvim", opts = {} },
    { "williamboman/mason-lspconfig.nvim", opts = {} },

    -- Snacks: file picker, git signs, notify, which-key, and more
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      opts = {
        bigfile = { enabled = true },
        dashboard = { enabled = true },
        picker = {
          enabled = true,
          find_command = function()
            return { "fd", "-H", "--type", "f" }
          end,
        },
        git = { enabled = true },
        notify = { enabled = true },
        whichkey = { enabled = true },
      },
    },

    -- Conform: auto-format on save
    {
      "stevearc/conform.nvim",
      event = { "BufWritePre" },
      opts = {
        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true,
        },
        formatters_by_ft = {
          lua = { "stylua" },
          python = { "ruff_format" },
          rust = { "rustfmt" },
          json = { "jq" },
          yaml = { "yamlfix" },
        },
      },
    },

    -- Matugen: dynamic colorschemes from wallpaper
    { import = "plugins.matugen" },
  },
})

local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end
