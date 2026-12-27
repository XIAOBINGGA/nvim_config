-- 基础选项设置
local opt = vim.opt

-- 编码与文件
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

-- 行号与界面
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.termguicolors = true
opt.showmode = false -- lualine 显示，避免重复
opt.signcolumn = "yes"

-- 缩进
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true

-- 搜索
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- 光标与滚动
opt.scrolloff = 5
opt.sidescrolloff = 5
opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"

-- 系统剪贴板
opt.clipboard = "unnamedplus"

-- undo 持久化
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undo"

-- 其他
opt.updatetime = 200
opt.timeoutlen = 400
opt.splitright = true
opt.splitbelow = true
opt.wrap = false
opt.mouse = "a"
opt.swapfile = false
opt.backup = false

-- 补全菜单
opt.completeopt = { "menu", "menuone", "noselect" }

-- vim.fn.mkdir 不报错，保证 undo 目录存在
vim.fn.mkdir(vim.fn.stdpath("data") .. "/undo", "p")
