vim.g.mapleader = " "

local keymap = vim.keymap


-- ------------ 视觉模式 --------------
-- 单行或多行移动
keymap.set("v", "J", ":m '>+1<CR>gv=gv")
keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- ------------ 插件 ------------------
-- 视觉模式下 Ctrl+C 复制到系统剪贴板
keymap.set("v", "<C-c>", '"+y')

-- nvim-tree
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

-- 切换buffer
keymap.set("n", "<C-L>", ":bnext<CR>")
keymap.set("n", "<C-H>", ":bprevious<CR>")

-- 光标词高亮跳转（vim-illuminate）
keymap.set("n", "<leader>n", function()
  local word = vim.fn.expand("<cword>")
  local saved = vim.fn.getreg("/")
  vim.fn.search("\\V\\<" .. vim.pesc(word) .. "\\>", "W")
  vim.fn.setreg("/", saved)
end)
keymap.set("n", "<leader>p", function()
  local word = vim.fn.expand("<cword>")
  local saved = vim.fn.getreg("/")
  vim.fn.search("\\V\\<" .. vim.pesc(word) .. "\\>", "bW")
  vim.fn.setreg("/", saved)
end)

-- lazygit
keymap.set("n", "<leader>gg", "<cmd>lua _LAZYGIT_TOGGLE()<CR>")

-- opencode 侧边栏
keymap.set("n", "<leader>oo", "<cmd>lua _OPENCODE_TOGGLE()<CR>")
