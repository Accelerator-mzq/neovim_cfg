# Neovim 配置说明

本文档记录当前本机 Neovim 配置的加载方式、插件结构、主要功能和快捷键。

配置目录：`~/.config/nvim`

当前插件管理器：`lazy.nvim`

当前不是 LazyVim 发行版，而是自己维护的一套 Lua 配置。

## 启动入口

Neovim 启动时读取 `init.lua`。

当前加载顺序如下：

```lua
require("plugins.plugins-setup")

require("core.options")
require("core.keymaps")

require("plugins.lualine")
require("plugins/nvim-tree")
require("plugins/treesitter")
require("plugins/lsp")
require("plugins/cmp")
require("plugins/comment")
require("plugins/autopairs")
require("plugins/bufferline")
require("plugins/gitsigns")
require("plugins/telescope")
require("plugins.toggleterm")
require("plugins/indent-blankline")
require("plugins.rainbow-delimiters")
```

含义如下：

| 文件 | 作用 |
| --- | --- |
| `init.lua` | 主入口，决定配置加载顺序 |
| `lua/plugins/plugins-setup.lua` | lazy.nvim 自举和插件声明 |
| `lua/core/options.lua` | 基础编辑器选项 |
| `lua/core/keymaps.lua` | 全局快捷键 |
| `lua/plugins/*.lua` | 各插件的独立配置 |

## 目录结构

```text
~/.config/nvim
├── init.lua
├── lazy-lock.json
├── lua
│   ├── core
│   │   ├── keymaps.lua
│   │   └── options.lua
│   └── plugins
│       ├── plugins-setup.lua
│       ├── lsp.lua
│       ├── cmp.lua
│       ├── treesitter.lua
│       ├── telescope.lua
│       ├── nvim-tree.lua
│       ├── toggleterm.lua
│       ├── lualine.lua
│       ├── bufferline.lua
│       ├── gitsigns.lua
│       ├── comment.lua
│       ├── autopairs.lua
│       ├── indent-blankline.lua
│       └── rainbow-delimiters.lua
└── plugin
```

说明：

| 路径 | 说明 |
| --- | --- |
| `lazy-lock.json` | lazy.nvim 锁定插件版本 |
| `plugin/` | 当前为空，旧的 `packer_compiled.lua` 已移除 |
| `~/.local/share/nvim/lazy/` | lazy.nvim 插件安装目录 |
| `~/.local/share/nvim/packer-backup-20260506` | 迁移 lazy.nvim 前的 packer 插件备份 |

## 插件管理

插件声明集中在 `lua/plugins/plugins-setup.lua`。

当前没有配置懒加载条件，因此大部分插件会在启动阶段加载。

常用命令：

| 命令 | 作用 |
| --- | --- |
| `:Lazy` | 打开 lazy.nvim 管理界面 |
| `:Lazy install` | 安装缺失插件 |
| `:Lazy sync` | 安装、更新、清理插件 |
| `:Lazy update` | 更新插件 |
| `:Lazy clean` | 清理不再声明的插件 |
| `:Lazy log` | 查看插件更新日志 |

新增插件流程：

1. 在 `lua/plugins/plugins-setup.lua` 添加插件声明。
2. 如果插件需要配置，在 `lua/plugins/` 下新建对应配置文件。
3. 在 `init.lua` 中 `require("plugins.xxx")` 加载配置文件。
4. 执行 `:Lazy sync`。

## 基础选项

基础选项位于 `lua/core/options.lua`。

| 选项 | 当前值 | 说明 |
| --- | --- | --- |
| `number` | `true` | 显示绝对行号 |
| `relativenumber` | 未开启 | 相对行号被注释 |
| `tabstop` | `4` | Tab 显示宽度 |
| `shiftwidth` | `4` | 自动缩进宽度 |
| `expandtab` | `true` | Tab 转空格 |
| `autoindent` | `true` | 自动缩进 |
| `wrap` | `false` | 不自动折行 |
| `cursorline` | `true` | 高亮当前行 |
| `mouse` | `a` | 启用鼠标 |
| `clipboard` | `unnamedplus` | 使用系统剪贴板 |
| `splitright` | `true` | 垂直分屏默认在右侧打开 |
| `splitbelow` | `true` | 水平分屏默认在下方打开 |
| `ignorecase` | `true` | 搜索忽略大小写 |
| `smartcase` | `true` | 搜索包含大写时区分大小写 |
| `termguicolors` | `true` | 启用真彩色 |
| `signcolumn` | `yes` | 始终显示符号列 |
| `colorscheme` | `tokyonight-moon` | 使用 TokyoNight Moon 主题 |
| `cindent` | `true` | 启用 C 风格缩进 |
| `keywordprg` | `man` | `K` 默认查 man page |

## 插件结构

| 插件 | 配置文件 | 功能 |
| --- | --- | --- |
| `folke/tokyonight.nvim` | `core/options.lua` | 主题 |
| `nvim-lualine/lualine.nvim` | `plugins/lualine.lua` | 状态栏 |
| `nvim-tree/nvim-tree.lua` | `plugins/nvim-tree.lua` | 文件树 |
| `nvim-tree/nvim-web-devicons` | 依赖插件 | 文件图标 |
| `nvim-treesitter/nvim-treesitter` | `plugins/treesitter.lua` | 语法高亮和缩进 |
| `HiPhish/rainbow-delimiters.nvim` | `plugins/rainbow-delimiters.lua` | 彩色括号 |
| `williamboman/mason.nvim` | `plugins/lsp.lua` | LSP/DAP/formatter 安装管理 |
| `williamboman/mason-lspconfig.nvim` | `plugins/lsp.lua` | Mason 和 lspconfig 桥接 |
| `neovim/nvim-lspconfig` | `plugins/lsp.lua` | LSP 客户端配置 |
| `hrsh7th/nvim-cmp` | `plugins/cmp.lua` | 自动补全引擎 |
| `hrsh7th/cmp-nvim-lsp` | `plugins/cmp.lua` | LSP 补全源 |
| `hrsh7th/cmp-buffer` | `plugins/cmp.lua` | 当前 buffer 文本补全源 |
| `hrsh7th/cmp-path` | `plugins/cmp.lua` | 文件路径补全源 |
| `L3MON4D3/LuaSnip` | `plugins/cmp.lua` | snippet 引擎 |
| `saadparwaiz1/cmp_luasnip` | `plugins/cmp.lua` | nvim-cmp 和 LuaSnip 桥接 |
| `rafamadriz/friendly-snippets` | `plugins/cmp.lua` | 常用 snippet 集合 |
| `numToStr/Comment.nvim` | `plugins/comment.lua` | 注释快捷键 |
| `windwp/nvim-autopairs` | `plugins/autopairs.lua` | 自动补全括号 |
| `akinsho/bufferline.nvim` | `plugins/bufferline.lua` | 顶部 buffer 标签栏 |
| `lewis6991/gitsigns.nvim` | `plugins/gitsigns.lua` | Git 变更标记 |
| `nvim-telescope/telescope.nvim` | `plugins/telescope.lua` | 文件和内容检索 |
| `nvim-lua/plenary.nvim` | 依赖插件 | Telescope 依赖库 |
| `akinsho/toggleterm.nvim` | `plugins/toggleterm.lua` | 浮动终端 |
| `lukas-reineke/indent-blankline.nvim` | `plugins/indent-blankline.lua` | 缩进线 |
| `MeanderingProgrammer/render-markdown.nvim` | `plugins/plugins-setup.lua` | Markdown 文件内直接渲染 |
| `RRethy/vim-illuminate` | `plugins/plugins-setup.lua` | 光标词自动高亮 |

## LSP 配置

LSP 配置位于 `lua/plugins/lsp.lua`。

当前配置的 server：

| Server | 用途 | 说明 |
| --- | --- | --- |
| `lua_ls` | Lua | 只在 Neovim 配置目录下启用，识别 `vim` 全局变量 |
| `clangd` | C/C++ | 使用 `/usr/local/bin/clangd`，带 clang-tidy 和后台索引参数 |
| `gopls` | Go | 由 Mason 安装，使用默认配置 |
| `pyright` | Python | 由 Mason 安装，使用默认配置 |
| `ts_ls` | TypeScript / JavaScript | 由 Mason 安装，使用默认配置 |
| `gradle_ls` | Gradle | 已声明，但需要系统存在 `gradle-language-server` |
| `solang` | Solidity | 已声明，但需要系统存在 `solang` |

`clangd` root 标记：

| 标记文件 | 说明 |
| --- | --- |
| `.clang_complete` | C/C++ 编译参数配置 |
| `compile_commands.json` | CMake/编译数据库 |
| `.git` | Git 仓库根目录 |
| `CMakeLists.txt` | CMake 项目标识 |

Mason 常用命令：

| 命令 | 作用 |
| --- | --- |
| `:Mason` | 打开 Mason 管理界面 |
| `:MasonInstall clangd` | 安装 clangd |
| `:MasonInstall gopls` | 安装 gopls（Go LSP） |
| `:MasonInstall pyright` | 安装 pyright（Python LSP） |
| `:MasonInstall typescript-language-server` | 安装 ts_ls（TS/JS LSP） |
| `:MasonInstall lua-language-server` | 安装 Lua LSP |
| `:MasonUpdate` | 更新 Mason registry |

## Tree-sitter 配置

Tree-sitter 配置位于 `lua/plugins/treesitter.lua`。

已声明安装的 parser：

```text
vim, vimdoc, bash, c, cpp, javascript, json, lua, python, typescript, tsx, css, rust, markdown, markdown_inline, go
```

启用功能：

| 功能 | 状态 |
| --- | --- |
| 语法高亮 | 开启 |
| Tree-sitter 缩进 | 开启 |

常用命令：

| 命令 | 作用 |
| --- | --- |
| `:TSInstall <lang>` | 安装某个 parser |
| `:TSInstallSync <lang>` | 同步安装某个 parser |
| `:TSUpdate` | 更新 parser |
| `:TSInstallInfo` | 查看 parser 安装状态 |

## 快捷键总览

`<leader>` 当前是空格键。

### 全局快捷键

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Visual | `J` | 将选中行整体下移一行 |
| Visual | `K` | 将选中行整体上移一行 |
| Visual | `Ctrl+c` | 复制选中内容到系统剪贴板 |
| Normal | `<leader>e` | 打开或关闭文件树 |
| Normal | `<C-l>` | 切换到下一个 buffer |
| Normal | `<C-h>` | 切换到上一个 buffer |
| Normal | `<leader>n` | 跳到下一个匹配词（vim-illuminate） |
| Normal | `<leader>p` | 跳到上一个匹配词（vim-illuminate） |
| Normal | `<leader>gg` | 打开 lazygit 浮动窗口 |
| Normal | `<leader>oo` | 打开 opencode 侧边栏终端 |
### 文件树 nvim-tree

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `<leader>e` | 打开或关闭文件树 |

进入 nvim-tree 窗口后常用默认键：

| 快捷键 | 功能 |
| --- | --- |
| `<CR>` | 打开文件或目录 |
| `o` | 打开文件或目录 |
| `a` | 新建文件或目录 |
| `d` | 删除文件或目录 |
| `r` | 重命名文件或目录 |
| `x` | 剪切 |
| `c` | 复制 |
| `p` | 粘贴 |
| `R` | 刷新文件树 |
| `H` | 显示或隐藏隐藏文件 |
| `g?` | 显示 nvim-tree 帮助 |

### Telescope 检索

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `<leader>ff` | 查找文件 |
| Normal | `<leader>fg` | 全局文本搜索，依赖 `ripgrep` |
| Normal | `<leader>fb` | 查找已打开 buffer |
| Normal | `<leader>fh` | 查找 help tags |

Telescope 窗口默认进入插入模式。

在 Telescope 中按 `<Esc>` 回到 Normal 模式后，可以用 `j` 和 `k` 上下移动。

### Buffer 标签栏

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `<C-l>` | 下一个 buffer |
| Normal | `<C-h>` | 上一个 buffer |

常用命令：

| 命令 | 作用 |
| --- | --- |
| `:bd` | 关闭当前 buffer |
| `:bnext` | 下一个 buffer |
| `:bprevious` | 上一个 buffer |

### 自动补全 nvim-cmp

补全只在 Insert 或 snippet 模式中生效。

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Insert | `<Tab>` | 选择下一个补全项，或展开/跳转 snippet |
| Insert | `<S-Tab>` | 选择上一个补全项，或跳回 snippet 上一个位置 |
| Insert | `<CR>` | 确认当前补全项 |
| Insert | `<C-e>` | 取消补全菜单 |
| Insert | `<C-a>` | 补全文档向上滚动 |
| Insert | `<C-s>` | 补全文档向下滚动 |

补全源：

| 补全源 | 说明 |
| --- | --- |
| `nvim_lsp` | LSP 补全 |
| `luasnip` | snippet 补全 |
| `path` | 文件路径补全 |
| `buffer` | 当前 buffer 文本补全 |

### LSP 快捷键

所有 LSP server（lua_ls、clangd、gopls、pyright）共用同一套快捷键，打开文件并 attach 后自动生效。

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `gl` | 显示当前行诊断浮窗 |
| Normal | `<space>l` | 将诊断信息放入 location list |
| Normal | `[d` | 跳到上一个诊断 |
| Normal | `]d` | 跳到下一个诊断 |
| Normal | `gD` | 跳到声明 |
| Normal | `gd` | 跳到定义 |
| Normal | `L` | 显示 hover 文档 |
| Normal | `gi` | 跳到实现 |
| Normal | `<C-k>` | 显示函数签名帮助 |
| Normal | `<space>wa` | 添加 workspace folder |
| Normal | `<space>wr` | 移除 workspace folder |
| Normal | `<space>wl` | 打印 workspace folder 列表 |
| Normal | `<space>D` | 跳到类型定义 |
| Normal | `<space>rn` | 重命名符号 |
| Normal | `<space>ca` | Code action |
| Normal | `gr` | 查找引用 |
| Normal | `<space>f` | 格式化当前 buffer |
| Normal | `K` | 保持原生 man page 行为 |

### 注释 Comment.nvim

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `gcc` | 注释或取消注释当前行 |
| Normal | `gc{motion}` | 按 motion 注释，例如 `gcap` 注释段落 |
| Visual | `gc` | 注释或取消注释选区 |

### 自动括号 nvim-autopairs

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Insert | 自动 | 自动补全括号、引号等 |
| Insert | `<M-e>` | fast wrap，将后续内容包进括号或引号 |

补全确认时，`nvim-autopairs` 会根据补全项自动补上函数括号。

### 浮动终端 toggleterm

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `<C-\>` | 打开或关闭浮动终端 |
| Insert | `<C-\>` | 打开或关闭浮动终端 |
| Terminal | `<C-\>` | 打开或关闭浮动终端 |
| Terminal | `<Esc>` | 退出 Terminal 模式，回到 Normal 模式 |
| Terminal | `jk` | 退出 Terminal 模式，回到 Normal 模式 |
| Terminal | `<C-h>` | 跳到左侧窗口 |
| Terminal | `<C-j>` | 跳到下方窗口 |
| Terminal | `<C-k>` | 跳到上方窗口 |
| Terminal | `<C-l>` | 跳到右侧窗口 |

已定义但未绑定快捷键的终端函数：

| 命令 | 功能 |
| --- | --- |
| `:lua _LAZYGIT_TOGGLE()` | 打开或关闭 lazygit 浮动终端 |
| `:lua _NODE_TOGGLE()` | 打开或关闭 node 浮动终端 |
| `:lua _NCDU_TOGGLE()` | 打开或关闭 ncdu 浮动终端 |
| `:lua _HTOP_TOGGLE()` | 打开或关闭 htop 浮动终端 |
| `:lua _PYTHON_TOGGLE()` | 打开或关闭 python 浮动终端 |
| `:lua _OPENCODE_TOGGLE()` | 打开或关闭 opencode 侧边栏终端 |

### Git 操作

#### lazygit（Neovim 内 Git 图形界面）

lazygit 是一个终端 Git TUI 工具。当前快捷键：

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | `<leader>gg` | 在浮动窗口中启动 lazygit |

**lazygit 内常用操作：**

| 键 | 功能 |
| --- | --- |
| `空格` | 暂存/取消暂存当前文件 |
| `a` | 暂存所有文件 |
| `d` | 查看文件 diff |
| `c` | 提交（弹出输入框） |
| `P` | push 到远程 |
| `p` | pull |
| `1` ~ `5` | 切换面板（Files / Branches / Commits / Stash / Status） |
| `x` | 打开菜单 |
| `?` | 显示所有快捷键 |
| `q` | 退出 lazygit |

前置条件：系统需安装 `lazygit`，home 目录下已有 `lazygit_0.44.0_Linux_x86_64.tar.gz`。


#### gitsigns（行号左侧 Git 标记）

当前只配置了左侧 sign column 标记，没有额外快捷键。

| 标记 | 含义 |
| --- | --- |
| `+` | 新增行 |
| `~` | 修改行 |
| `_` | 删除行 |
| `‾` | 顶部删除 |

### 缩进线和括号颜色

| 功能 | 插件 | 说明 |
| --- | --- | --- |
| 缩进线 | `indent-blankline.nvim` | 使用彩虹色高亮缩进层级 |
| 彩色括号 | `rainbow-delimiters.nvim` | 根据括号嵌套层级显示不同颜色 |

这两个功能没有额外快捷键，打开文件后自动生效。

### Markdown 渲染

| 功能 | 插件 | 说明 |
| --- | --- | --- |
| 文件内直接渲染 | `render-markdown.nvim` | 打开 `.md` 文件自动渲染标题、代码块、引用、表格、复选框等 |

配置内联在 `plugins-setup.lua` 中，仅 Markdown 文件打开时激活（`ft = "markdown"`），不影响其他文件启动速度。

### 光标词高亮

| 功能 | 插件 | 说明 |
| --- | --- | --- |
| 光标词高亮 | `vim-illuminate` | 光标移到单词上，文件中所有相同单词自动高亮 |

| 模式 | 快捷键 | 功能 |
| --- | --- | --- |
| Normal | 移动光标 | 自动高亮当前光标下的单词 |
| Normal | `<leader>n` | 跳到下一个匹配词 |
| Normal | `<leader>p` | 跳到上一个匹配词 |

在不支持 LSP 或 Tree-sitter 的文件中会回退到正则匹配。文件树和终端窗口中自动禁用。

### 图片显示

| 功能 | 插件 | 说明 |
| --- | --- | --- |
| 终端内显示图片 | `image.nvim` | 支持 Sixel 和 Kitty 图片协议，打开 Markdown 文件时自动渲染内嵌图片 |

前置条件：终端需支持图片协议，例如 Windows Terminal >= 1.22、Kitty、WezTerm 等。不支持图片协议的终端中图片以链接形式显示。

