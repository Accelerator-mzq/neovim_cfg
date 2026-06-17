local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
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

return require("lazy").setup({
  "folke/tokyonight.nvim", -- 主题

  {
    "nvim-lualine/lualine.nvim", -- 状态栏
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  {
    "nvim-tree/nvim-tree.lua", -- 文档树
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  "nvim-treesitter/nvim-treesitter", -- 语法高亮
  "HiPhish/rainbow-delimiters.nvim",

  "williamboman/mason.nvim",
  "williamboman/mason-lspconfig.nvim", -- mason.nvim 和 lspconfig 的桥梁
  "neovim/nvim-lspconfig",

  -- 自动补全
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path", -- 文件路径
  "L3MON4D3/LuaSnip", -- snippets 引擎
  "saadparwaiz1/cmp_luasnip",
  "rafamadriz/friendly-snippets",

  "numToStr/Comment.nvim", -- gcc 和 gc 注释
  "windwp/nvim-autopairs", -- 自动补全括号

  "akinsho/bufferline.nvim", -- buffer 分割线
  "lewis6991/gitsigns.nvim", -- 左侧 git 提示

  {
    "nvim-telescope/telescope.nvim",
    -- 文件检索
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  { "akinsho/toggleterm.nvim" },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl" },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    config = function()
      require("render-markdown").setup({
        heading = {
          icons = { "● ", "○ ", "◇ ", "◈ ", "◎ " },
        },
        code = {
          style = "full",
          left_pad = 2,
          right_pad = 2,
        },
        quote = {
          repeat_linebreak = true,
        },
        checkbox = {
          enabled = true,
          unchecked = { icon = " 󰄱 " },
          checked = { icon = " 󰱒 " },
        },
        pipe_table = {
          style = "full",
        },
      })
    end,
  },

  -- 光标词高亮
  {
    "RRethy/vim-illuminate",
    config = function()
      vim.g.Illuminate_delay = 200
      vim.g.Illuminate_do_mapping = 0
      require("illuminate").configure({
        providers = {
          "lsp",
          "treesitter",
          "regex",
        },
      })
    end,
  },

  -- 图片显示（仅在 Markdown 文件打开时加载）
  {
    "3rd/image.nvim",
    ft = { "markdown" },
    build = false,
    opts = {},
  },

}, {
  rocks = {
    enabled = false,
  },
})
