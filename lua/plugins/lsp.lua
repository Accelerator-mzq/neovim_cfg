require("mason").setup({
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗"
    }
  },
})

require("mason-lspconfig").setup({
  ensure_installed = {
    "pyright",
    "ts_ls",
  },
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- 共享的 on_attach 回调，所有 LSP server 公用同一套快捷键
local function on_attach(client, bufnr)
  local opts = { noremap = true, silent = true }

  -- 诊断
  vim.api.nvim_buf_set_keymap(bufnr, "n", "gl", "<cmd>lua vim.diagnostic.open_float({scope='line'})<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>l", "<cmd>lua vim.diagnostic.setloclist({open=true})<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "]d", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts)

  -- LSP 跳转
  vim.api.nvim_buf_set_keymap(bufnr, "n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "L", "<cmd>lua vim.lsp.buf.hover()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<C-k>", "<cmd>lua vim.lsp.buf.signature_help()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>wa", "<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>wr", "<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>wl", "<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>D", "<cmd>lua vim.lsp.buf.type_definition()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>", opts)
  vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>f", "<cmd>lua vim.lsp.buf.format()<CR>", opts)

  -- 恢复 K 为 man page
  vim.api.nvim_buf_set_keymap(bufnr, "n", "K", "K", opts)
end

-- 全局诊断显示样式
vim.diagnostic.config({
  virtual_text = {
    source = "always",
    prefix = "●",
  },
  float = {
    source = "always",
    border = "rounded",
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- 通过 configs 表注册，禁用默认 autostart 避免双重客户端
local configs = require("lspconfig.configs")
local lsp_util = require("lspconfig.util")

local function setup_server(name, user_config)
  local def = require("lspconfig.configs." .. name)
  configs[name] = def
  configs[name].setup(user_config or {})
  -- 清理 __newindex 隐式创建的多余客户端
  vim.defer_fn(function()
    local clients = vim.lsp.get_clients({ name = name })
    for i = 2, #clients do
      clients[i]:stop()
    end
  end, 500)
end

-- lua_ls
setup_server("lua_ls", {
  capabilities = capabilities,
  on_attach = on_attach,
  root_dir = function(fname)
    local nvim_config_dir = vim.fn.stdpath("config")
    local current_file_dir = vim.fn.fnamemodify(fname, ":h")
    if vim.startswith(current_file_dir, nvim_config_dir) then
      return nvim_config_dir
    end
    return nil
  end,
  settings = {
    Lua = {
      workspace = {
        checkThirdParty = false,
        library = {
          vim.fn.expand("$VIMRUNTIME/lua"),
          vim.fn.stdpath("config") .. "/lua",
        },
        maxPreload = 1000,
        preloadFileSize = 1000,
      },
      runtime = { version = "LuaJIT" },
      diagnostics = {
        globals = { "vim" }
      }
    }
  }
})

-- clangd (C/C++)
setup_server("clangd", {
  capabilities = capabilities,
  on_attach = on_attach,
  cmd = {
    "/usr/local/bin/clangd",
    "--query-driver=/usr/bin/gcc,/usr/bin/g++",
    "--background-index",
    "--completion-style=detailed",
    "--header-insertion=never",
    "--offset-encoding=utf-16",
    "--clang-tidy",
    "--all-scopes-completion",
    "--enable-config"
  },
  root_dir = lsp_util.root_pattern(
    ".clang_complete",
    "compile_commands.json",
    ".git",
    "CMakeLists.txt"
  ),
})

-- gopls (Go)
setup_server("gopls", {
  capabilities = capabilities,
  on_attach = on_attach,
})

-- pyright (Python)
setup_server("pyright", {
  capabilities = capabilities,
  on_attach = on_attach,
})

-- ts_ls (TypeScript / JavaScript)
setup_server("ts_ls", {
  capabilities = capabilities,
  on_attach = on_attach,
})

setup_server("gradle_ls", {})
setup_server("solang", {})
