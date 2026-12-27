-- 全局快捷键，leader 键为空格
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- 保存 / 退出
map("n", "<leader>w", "<cmd>w<cr>", { desc = "保存" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "退出" })
map("n", "<leader>x", "<cmd>qa<cr>", { desc = "退出 Neovim" })

-- 窗口切换（Ctrl + hjkl）
map("n", "<C-h>", "<C-w>h", { desc = "切到左侧窗口" })
map("n", "<C-j>", "<C-w>j", { desc = "切到下方窗口" })
map("n", "<C-k>", "<C-w>k", { desc = "切到上方窗口" })
map("n", "<C-l>", "<C-w>l", { desc = "切到右侧窗口" })

-- 窗口大小调整（Alt + hjkl）
map("n", "<A-h>", "<cmd>vertical resize -2<cr>", { desc = "窗口宽度 -" })
map("n", "<A-l>", "<cmd>vertical resize +2<cr>", { desc = "窗口宽度 +" })
map("n", "<A-j>", "<cmd>resize +2<cr>", { desc = "窗口高度 +" })
map("n", "<A-k>", "<cmd>resize -2<cr>", { desc = "窗口高度 -" })

-- split
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "垂直分屏" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "水平分屏" })

-- buffer 切换
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "上一个 buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "下一个 buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "关闭当前 buffer" })

-- 取消搜索高亮
map("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- visual 模式下移动选中内容
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "选中内容下移" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "选中内容上移" })

-- 上下移动光标时保持居中
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- 行首行尾跳转（不在寄存器粘贴时覆盖内容）
map("n", ">", ">>")
map("n", "<", "<<")
